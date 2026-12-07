package com.hozonauto.multiwindow.fresh;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import static com.hozonauto.multiwindow.fresh.Diagnostic.*;
import static com.hozonauto.multiwindow.fresh.MusicDiscovery.*;

/** Member intent only. No selected source, controller, launch, transport or OEM call. */
public final class MusicDirectory {
    private static final int MAX_MEMBERS = 32;
    private static final int MAX_DIRECTORY_CHARS = 65536;
    private static final String STORAGE = "fresh_music_directory_v1", KEY = "members";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final AtomicLong OPERATIONS = new AtomicLong();
    private static final ThreadPoolExecutor WORKER = new ThreadPoolExecutor(1, 1, 30,
            TimeUnit.SECONDS, new ArrayBlockingQueue<Runnable>(1));
    private static WeakReference<ManageButton> active = new WeakReference<>(null);
    // Worker-owned: a failed commit may change preference memory without durable success.
    private static boolean storageUncertain;
    static { WORKER.allowCoreThreadTimeOut(true); }
    private MusicDirectory() {}
    private enum Action { scan, add, remove, retry }
    private static final class Lease {
        final long generation;
        volatile boolean valid = true;
        Lease(long generation) { this.generation = generation; }
    }
    private static final class Member {
        final String packageName, service, signers;
        final Origin origin;
        Member(String pkg, String service, String signers, Origin origin) {
            this.packageName = pkg; this.service = service; this.signers = signers; this.origin = origin;
        }
        Member(Candidate c) { this(c.packageName, c.service, c.signers, c.origin); }
        String key() { return packageName + "/" + service; }
    }
    private static final class Row {
        final Member member;
        final Candidate current;
        Row(Member member, Candidate current) { this.member = member; this.current = current; }
    }
    private static final class Model {
        final List<Row> members = new ArrayList<>();
        Scan scan;
        String message = "";
        boolean writable = true, uncertain;
    }
    private static LinkedHashMap<String, Member> read(SharedPreferences storage) throws JSONException {
        String raw = storage.getString(KEY, "{\"version\":1,\"members\":[]}");
        if (raw == null || raw.length() > MAX_DIRECTORY_CHARS) throw new JSONException("capacity");
        JSONObject root = new JSONObject(raw);
        if (root.getInt("version") != 1) throw new JSONException("version");
        JSONArray entries = root.getJSONArray("members");
        if (entries.length() > MAX_MEMBERS) throw new JSONException("capacity");
        LinkedHashMap<String, Member> members = new LinkedHashMap<>();
        for (int i = 0; i < entries.length(); i++) {
            JSONObject item = entries.getJSONObject(i);
            String pkg = item.getString("package"), service = item.getString("service"), signers = item.getString("signers");
            if (!validName(pkg, 255) || !validName(service, 512) || !validSigners(signers)
                    || !"local_snapshot".equals(item.getString("identity"))) throw new JSONException("identity");
            Origin origin;
            try { origin = Origin.valueOf(item.getString("origin")); }
            catch (IllegalArgumentException invalid) { throw new JSONException("origin"); }
            Member member = new Member(pkg, service, signers, origin);
            if (members.put(member.key(), member) != null) throw new JSONException("duplicate");
        }
        return members;
    }
    private static String encode(LinkedHashMap<String, Member> members) throws JSONException {
        JSONArray entries = new JSONArray();
        for (Member member : members.values()) entries.put(new JSONObject()
                .put("package", member.packageName).put("service", member.service)
                .put("signers", member.signers).put("origin", member.origin.name()).put("identity", "local_snapshot"));
        String raw = new JSONObject().put("version", 1).put("members", entries).toString();
        if (raw.length() > MAX_DIRECTORY_CHARS) throw new JSONException("capacity");
        return raw;
    }
    private static Model run(Context context, Action action, Candidate choice, Lease lease, long operation) {
        Model model = new Model();
        LinkedHashMap<String, Member> members;
        SharedPreferences storage;
        try {
            storage = context.getSharedPreferences(STORAGE, 0); members = read(storage);
            directory(Event.directory_read, Result.observed, Reason.none, members.size(), lease.generation, operation);
        } catch (JSONException invalid) { return readFailure(lease, operation, Reason.malformed_directory); }
        catch (RuntimeException failed) { return readFailure(lease, operation, Reason.storage_failure); }
        if (!lease.valid) return model;
        if (action != Action.scan) {
            Event event = action == Action.add ? Event.member_add
                    : action == Action.remove ? Event.member_remove : Event.directory_write;
            boolean changed = false;
            if (action == Action.retry) {
                // Explicitly retry the current in-memory intent after a failed disk commit.
            } else if (action == Action.remove) {
                changed = members.remove(choice.key()) != null;
                if (!changed) directory(event, Result.skipped, Reason.not_member, members.size(), lease.generation, operation);
            } else if (members.containsKey(choice.key())) {
                directory(event, Result.skipped, Reason.already_member, members.size(), lease.generation, operation);
            } else if (members.size() >= MAX_MEMBERS) {
                model.message = "成员已达32个，请先移除不需要的成员。";
                directory(event, Result.skipped, Reason.capacity_limit, members.size(), lease.generation, operation);
            } else {
                Candidate current = inspect(context, choice.packageName, choice.service, choice.origin);
                if (!validSigners(current.signers) || !current.signers.equals(choice.signers)
                        || current.availability == Availability.unavailable) {
                    model.message = "候选已变化或身份不可核对，请刷新后再添加。";
                    directory(event, Result.skipped, Reason.identity_changed, members.size(), lease.generation, operation);
                } else { members.put(current.key(), new Member(current)); changed = true; }
            }
            if ((changed || storageUncertain) && lease.valid) {
                directory(Event.directory_write, Result.requested, Reason.none, members.size(), lease.generation, operation);
                boolean saved = false;
                try {
                    String raw = encode(members);
                    saved = storage.edit().putString(KEY, raw).commit();
                    saved = saved && raw.equals(storage.getString(KEY, ""));
                } catch (JSONException | RuntimeException failed) { /* Never log raw directory or exception. */ }
                storageUncertain = !saved;
                directory(Event.directory_write, saved ? Result.saved : Result.failed,
                        saved ? Reason.none : Reason.storage_failure, members.size(), lease.generation, operation);
                if (event != Event.directory_write) directory(event, saved ? Result.saved : Result.failed,
                        saved ? Reason.none : Reason.storage_failure, members.size(), lease.generation, operation);
                model.message = saved ? (action == Action.add ? "已添加成员意图。"
                        : action == Action.remove ? "已移除成员意图。" : "目录意图已重新保存。")
                        : "保存失败，当前记录可能只在内存中，请重试；不保证重启保留。";
            }
        }
        if (!lease.valid) return model;
        directory(Event.discovery_start, Result.requested, Reason.none, 0, lease.generation, operation);
        model.scan = scan(context);
        Reason outcome = model.scan.truncated ? Reason.capacity_limit
                : model.scan.channelsDenied != 0 || model.scan.channelsFailed != 0 ? Reason.partial_result
                : model.scan.candidates.isEmpty() ? Reason.no_candidates : Reason.none;
        directory(Event.discovery_end, model.scan.channelsSucceeded == 0 ? Result.failed : Result.observed,
                outcome, model.scan.candidates.size(), lease.generation, operation);
        for (Candidate candidate : model.scan.candidates)
            directory(Event.candidate, candidate.availability == Availability.visible ? Result.observed : Result.unknown,
                    candidate.signers.isEmpty() ? Reason.identity_unknown : Reason.none, 1, lease.generation, operation);
        for (Member member : members.values()) {
            if (!lease.valid) return model;
            Candidate current = inspect(context, member.packageName, member.service, member.origin);
            boolean same = !current.signers.isEmpty() && current.signers.equals(member.signers);
            directory(Event.identity_check, same ? Result.observed : current.signers.isEmpty() ? Result.unknown : Result.failed,
                    same ? Reason.none : current.signers.isEmpty() ? Reason.identity_unknown : Reason.identity_changed,
                    1, lease.generation, operation);
            model.members.add(new Row(member, current));
        }
        model.uncertain = storageUncertain;
        return model;
    }
    private static Model readFailure(Lease lease, long operation, Reason reason) {
        Model model = new Model(); model.writable = false;
        model.message = "目录读取失败，保留原记录；本次禁止增删，请稍后重试。";
        directory(Event.directory_read, Result.failed, reason, 0, lease.generation, operation); return model;
    }
    private static final class Work implements Runnable {
        final WeakReference<ManageButton> owner;
        final Context context;
        final Action action;
        final Candidate choice;
        final Lease lease;
        final long operation;
        Work(ManageButton button, Context context, Action action, Candidate choice, Lease lease, long operation) {
            owner = new WeakReference<>(button); this.context = context; this.action = action;
            this.choice = choice; this.lease = lease; this.operation = operation;
        }
        public void run() {
            Model result = null;
            if (lease.valid) try { result = MusicDirectory.run(context, action, choice, lease, operation); }
            catch (RuntimeException failure) {
                result = new Model(); result.writable = false; result.message = "本次读取失败，请刷新重试。";
                directory(Event.discovery_end, Result.failed, Reason.component_unavailable, 0, lease.generation, operation);
            }
            MAIN.post(new Delivery(owner, lease, operation, result));
        }
    }
    private static final class Delivery implements Runnable {
        final WeakReference<ManageButton> owner;
        final Lease lease;
        final long operation;
        final Model model;
        Delivery(WeakReference<ManageButton> owner, Lease lease, long operation, Model model) {
            this.owner = owner; this.lease = lease; this.operation = operation; this.model = model;
        }
        public void run() {
            ManageButton button = owner.get();
            if (button == null || !lease.valid || button.lease != lease || button.dialog == null || !button.visible()) {
                directory(Event.stale_result, Result.skipped, Reason.stale_card, 0, lease.generation, operation); return;
            }
            button.busy = false; button.lastModel = model; button.render(model);
        }
    }

    /** XML entry beside OEM sources. Its listener never enters OEM source selection. */
    public static final class ManageButton extends Button implements View.OnClickListener {
        private AlertDialog dialog;
        private LinearLayout rows;
        private TextView status;
        private Lease lease;
        private long generation;
        private boolean busy;
        private Model lastModel;
        private View listenedRoot;
        private final View.OnLayoutChangeListener rootLayout = new View.OnLayoutChangeListener() {
            public void onLayoutChange(View v, int l, int t, int r, int b, int ol, int ot, int or, int ob) {
                if (dialog != null && (r - l != or - ol || b - t != ob - ot)) close();
            }
        };
        public ManageButton(Context context, android.util.AttributeSet attrs) {
            super(context, attrs); setText("＋ 管理");
            setContentDescription("管理第三方音乐音源"); setOnClickListener(this);
        }
        private boolean visible() { return isAttachedToWindow() && isShown() && getWindowVisibility() == View.VISIBLE; }
        private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }
        @Override public void onClick(View view) {
            if (!visible()) { directory(Event.manager_open, Result.skipped, Reason.stale_card, 0, generation, 0); return; }
            if (dialog != null) return;
            Activity activity = activity(getContext());
            if (activity == null || activity.isFinishing() || activity.isDestroyed()) {
                directory(Event.manager_open, Result.failed, Reason.no_activity, 0, generation, 0); return;
            }
            ManageButton previous = active.get();
            if (previous != null && previous != this) previous.close();
            active = new WeakReference<>(this); lease = new Lease(++generation);
            LinearLayout content = new LinearLayout(getContext()); content.setOrientation(LinearLayout.VERTICAL);
            content.setPadding(dp(16), dp(8), dp(16), dp(8));
            status = new TextView(getContext()); content.addView(status);
            TextView explanation = new TextView(getContext());
            explanation.setText("添加只保存成员意图；不会启动、连接或播放。证书仅作本机连续性核对，未认证发布者。选择与控制暂不可用，原厂音源照常使用。");
            content.addView(explanation);
            ScrollView scroll = new ScrollView(getContext());
            rows = new LinearLayout(getContext()); rows.setOrientation(LinearLayout.VERTICAL); scroll.addView(rows);
            content.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
            dialog = new AlertDialog.Builder(activity).setTitle("第三方音源管理").setView(content)
                    .setNegativeButton("关闭", null).setNeutralButton("刷新", null).create();
            final Lease opened = lease;
            dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
                public void onDismiss(DialogInterface value) { invalidateLease(opened, value); }
            });
            try {
                dialog.show(); Window window = dialog.getWindow();
                if (window != null) {
                    int width = Math.min(getRootView().getWidth() * 9 / 10, dp(720));
                    int height = Math.min(getRootView().getHeight() * 4 / 5, dp(900));
                    if (width > 0 && height > 0) window.setLayout(width, height);
                }
                dialog.getButton(DialogInterface.BUTTON_NEUTRAL).setOnClickListener(new View.OnClickListener() {
                    public void onClick(View value) { submit(Action.scan, null); }
                });
                directory(Event.manager_open, Result.observed, Reason.none, 0, lease.generation, 0);
                submit(Action.scan, null);
            } catch (RuntimeException unavailable) {
                directory(Event.manager_open, Result.failed, Reason.component_unavailable, 0, generation, 0); close();
            }
        }
        private void submit(final Action action, final Candidate choice) {
            if (busy || dialog == null || lease == null || !lease.valid || !visible()) return;
            final Lease current = lease; final long operation = OPERATIONS.incrementAndGet();
            final Context context = getContext().getApplicationContext(); busy = true;
            status.setText(action == Action.scan ? "正在读取可见候选与已保存成员…" : "正在核对并保存成员意图…");
            for (int i = 0; i < rows.getChildCount(); i++)
                if (rows.getChildAt(i) instanceof Button) rows.getChildAt(i).setEnabled(false);
            dialog.getButton(DialogInterface.BUTTON_NEUTRAL).setEnabled(false);
            directory(action == Action.scan ? Event.discovery_start : action == Action.add ? Event.member_add
                            : action == Action.remove ? Event.member_remove : Event.directory_write,
                    Result.queued, Reason.none, 0, current.generation, operation);
            try {
                WORKER.execute(new Work(this, context, action, choice, current, operation));
            } catch (RejectedExecutionException full) {
                busy = false; render(lastModel); status.setText("后台仍在处理上一操作，请稍后刷新。");
                directory(Event.discovery_end, Result.skipped, Reason.worker_busy, 0, current.generation, operation);
            }
        }
        private void render(Model model) {
            rows.removeAllViews(); dialog.getButton(DialogInterface.BUTTON_NEUTRAL).setEnabled(true);
            if (model == null) { status.setText("请刷新读取目录。"); return; }
            String summary = model.message;
            if (model.scan != null) summary += " 可见候选 " + model.scan.candidates.size()
                    + "；成员 " + model.members.size() + "；渠道成功/拒绝/失败 " + model.scan.channelsSucceeded
                    + "/" + model.scan.channelsDenied + "/" + model.scan.channelsFailed
                    + (model.scan.truncated ? "（达到扫描上限，结果不完整）" : "") + "。未发现不代表未安装。";
            if (model.uncertain) summary += " 上次保存未确认持久成功。";
            status.setText(summary);
            if (model.uncertain) button("重试保存当前目录", model.writable).setOnClickListener(new View.OnClickListener() {
                public void onClick(View value) { submit(Action.retry, null); }
            });
            text("已添加成员");
            if (model.members.isEmpty()) text("暂无可显示的成员记录。");
            LinkedHashMap<String, Member> members = new LinkedHashMap<>();
            for (final Row row : model.members) {
                members.put(row.member.key(), row.member);
                String identity = row.current.signers.isEmpty() ? "身份暂无法核对，保留意图"
                        : row.current.signers.equals(row.member.signers) ? "本机证书快照一致，未认证发布者"
                        : "身份已变化，禁止沿用；需移除后明确重加";
                text(row.current.label + "\n" + row.member.packageName + "\n" + availability(row.current) + "；" + identity);
                button("移除", model.writable).setOnClickListener(new View.OnClickListener() {
                    public void onClick(View value) { submit(Action.remove, row.current); }
                });
            }
            text("发现的候选");
            if (model.scan != null) for (final Candidate candidate : model.scan.candidates) {
                text(candidate.label + "\n" + candidate.packageName + "\n" + availability(candidate)
                        + "；来源 " + candidate.origin.name() + "；未连接/未验证控制能力");
                boolean member = members.containsKey(candidate.key());
                button(member ? "已添加" : "添加", !member && model.writable && validSigners(candidate.signers)
                        && candidate.availability != Availability.unavailable).setOnClickListener(new View.OnClickListener() {
                    public void onClick(View value) { submit(Action.add, candidate); }
                });
            }
        }
        private void text(String value) {
            TextView text = new TextView(getContext()); text.setText(value);
            text.setPadding(0, dp(8), 0, dp(4)); rows.addView(text);
        }
        private Button button(String title, boolean enabled) {
            Button button = new Button(getContext()); button.setText(title); button.setEnabled(enabled);
            rows.addView(button, new LinearLayout.LayoutParams(-1, -2)); return button;
        }
        private void invalidateLease(Lease expected, DialogInterface expectedDialog) {
            if (lease == null || lease != expected || dialog != expectedDialog) return;
            for (Runnable queued : WORKER.getQueue())
                if (queued instanceof Work && ((Work) queued).lease == expected) WORKER.remove(queued);
            lease.valid = false; lease = null; generation++; busy = false; lastModel = null;
            dialog = null; rows = null; status = null; if (active.get() == this) active.clear();
            directory(Event.manager_close, Result.observed, Reason.none, 0, generation, 0);
        }
        private void close() {
            Lease current = lease;
            if (current == null) return;
            current.valid = false;
            AlertDialog old = dialog;
            try { if (old != null) old.dismiss(); }
            finally { invalidateLease(current, old); }
        }
        @Override protected void onAttachedToWindow() {
            super.onAttachedToWindow(); listenedRoot = getRootView(); listenedRoot.addOnLayoutChangeListener(rootLayout);
            directory(Event.card_attach, Result.observed, Reason.none, 0, generation, 0);
        }
        @Override protected void onDetachedFromWindow() {
            close(); if (listenedRoot != null) listenedRoot.removeOnLayoutChangeListener(rootLayout); listenedRoot = null;
            directory(Event.card_detach, Result.observed, Reason.none, 0, generation, 0); super.onDetachedFromWindow();
        }
        @Override protected void onVisibilityChanged(View view, int value) {
            super.onVisibilityChanged(view, value); if (dialog != null && !visible()) close();
        }
        @Override protected void onWindowVisibilityChanged(int value) {
            super.onWindowVisibilityChanged(value); if (dialog != null && !visible()) close();
        }
        @Override protected void onSizeChanged(int w, int h, int oldw, int oldh) {
            super.onSizeChanged(w, h, oldw, oldh); if (dialog != null) close();
        }
    }
    private static Activity activity(Context context) {
        for (int i = 0; i < 12; i++) {
            if (context instanceof Activity) return (Activity) context;
            if (!(context instanceof ContextWrapper)) return null;
            Context base = ((ContextWrapper) context).getBaseContext(); if (base == context) return null; context = base;
        }
        return null;
    }
    private static String availability(Candidate candidate) {
        switch (candidate.availability) {
            case visible: return "组件可见" + (candidate.exported ? "，已导出" : "，未导出")
                    + (candidate.permissionRequired ? "，声明权限要求" : "");
            case disabled: return "应用或服务已停用";
            case unavailable: return "目标服务未声明";
            case absent_or_hidden: return "暂不可见或未安装";
            case denied: return "查询权限被拒绝";
            default: return "本次查询失败";
        }
    }
}
