package com.hozonauto.multiwindow.fresh;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.graphics.Canvas;
import android.view.Window;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.WeakHashMap;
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

/** Persisted membership is separate from the explicitly selected live controller. */
public final class MusicDirectory {
    private static final int MAX_MEMBERS = 32;
    private static final int MAX_DIRECTORY_CHARS = 65536;
    private static final String STORAGE = "fresh_music_directory_v1", KEY = "members";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final AtomicLong OPERATIONS = new AtomicLong();
    private static final ThreadPoolExecutor WORKER = new ThreadPoolExecutor(1, 1, 30,
            TimeUnit.SECONDS, new ArrayBlockingQueue<Runnable>(4));
    private static WeakReference<ManageButton> active = new WeakReference<>(null);
    private static final WeakHashMap<Runnable, Boolean> grids = new WeakHashMap<>();
    private static final WeakHashMap<View, Candidate> bindings = new WeakHashMap<>();
    private static final LinkedHashMap<String, Candidate> saved = new LinkedHashMap<>();
    private static final Runnable redraw = new Runnable() {
        public void run() {
            for (Runnable grid : new ArrayList<>(grids.keySet())) if (grid != null) grid.run();
        }
    };
    // Worker-owned: a failed commit may change preference memory without durable success.
    private static boolean storageUncertain;
    static { WORKER.allowCoreThreadTimeOut(true); }
    private MusicDirectory() {}
    private enum Action { scan, add, remove, retry, restore }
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
        boolean writable = true, uncertain, added;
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
            String savedOrigin = item.getString("origin");
            try { origin = "browser".equals(savedOrigin) || "research".equals(savedOrigin)
                    ? Origin.legacy : Origin.valueOf(savedOrigin); }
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
        if (action == Action.restore) {
            resolve(context, members, model, lease, operation);
            return model;
        }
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
                model.added = saved && changed && action == Action.add;
                model.message = saved ? (action == Action.add ? "已添加到音源列表。"
                        : action == Action.remove ? "已移除音源。" : "已重新保存。")
                        : "保存失败，当前记录可能只在内存中，请重试；不保证重启保留。";
            }
        }
        if (!lease.valid) return model;
        directory(Event.discovery_start, Result.requested, Reason.none, 0, lease.generation, operation);
        model.scan = scan(context);
        int oemCandidates = 0, legacyCandidates = 0, systemCandidates = 0, otherCandidates = 0;
        for (Candidate candidate : model.scan.candidates) {
            if (candidate.origin == Origin.oem) oemCandidates++;
            else if (candidate.origin == Origin.legacy) legacyCandidates++;
            else if (candidate.origin == Origin.system) systemCandidates++;
            else otherCandidates++;
        }
        Reason outcome = model.scan.truncated ? Reason.capacity_limit
                : model.scan.channelsDenied != 0 || model.scan.channelsFailed != 0 ? Reason.partial_result
                : model.scan.candidates.isEmpty() ? Reason.no_candidates : Reason.none;
        directoryScan(model.scan.channelsSucceeded == 0 ? Result.failed : Result.observed,
                outcome, model.scan.candidates.size(), lease.generation, operation,
                new int[] { model.scan.channelsSucceeded, model.scan.channelsDenied,
                        model.scan.channelsFailed, model.scan.truncated ? 1 : 0,
                        oemCandidates, legacyCandidates, systemCandidates, otherCandidates });
        for (Candidate candidate : model.scan.candidates)
            directory(Event.candidate, candidate.availability == Availability.visible ? Result.observed : Result.unknown,
                    candidate.signers.isEmpty() ? Reason.identity_unknown : Reason.none, 1, lease.generation, operation);
        resolve(context, members, model, lease, operation);
        return model;
    }
    private static void resolve(Context context, LinkedHashMap<String, Member> members, Model model,
            Lease lease, long operation) {
        for (Member member : members.values()) {
            if (!lease.valid) return;
            Candidate current = inspect(context, member.packageName, member.service, member.origin);
            boolean same = !current.signers.isEmpty() && current.signers.equals(member.signers);
            directory(Event.identity_check, same ? Result.observed : current.signers.isEmpty() ? Result.unknown : Result.failed,
                    same ? Reason.none : current.signers.isEmpty() ? Reason.identity_unknown : Reason.identity_changed,
                    1, lease.generation, operation);
            model.members.add(new Row(member, current));
        }
        model.uncertain = storageUncertain;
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
            if (!MAIN.post(new Delivery(owner, lease, operation, result)))
                directory(Event.operation_end, Result.failed, Reason.output_failure, 0, lease.generation, operation);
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
            if (button != null && lease.valid && button.restore == lease && button.isAttachedToWindow()) {
                button.restore = null;
                button.publishGrid(model, operation);
                return;
            }
            if (button == null || !lease.valid || button.lease != lease || button.dialog == null || !button.visible()) {
                directory(Event.stale_result, Result.skipped, Reason.stale_card, 0, lease.generation, operation);
                directory(Event.operation_end, Result.skipped, Reason.stale_card, 0, lease.generation, operation); return;
            }
            button.busy = false;
            button.publishGrid(model, operation);
            if (model != null && model.added) {
                directory(Event.operation_end, Result.saved, Reason.none, saved.size(), lease.generation, operation);
                button.close();
                button.post(new Runnable() {
                    public void run() { button.showSources(); }
                });
                return;
            }
            button.lastModel = model; button.render(model);
            button.rows.operation = operation; button.rows.invalidate();
            directory(Event.ui_submit, Result.observed, Reason.none, model == null ? 0 : model.members.size(), lease.generation, operation);
            directory(Event.operation_end, model == null || !model.writable || model.uncertain ? Result.failed : Result.observed,
                    model == null ? Reason.component_unavailable : !model.writable || model.uncertain ? Reason.storage_failure : Reason.none,
                    model == null ? 0 : model.members.size(), lease.generation, operation);
        }
    }

    public static void registerGrid(Runnable listener) { grids.put(listener, true); }
    public static int savedCount() { return saved.size(); }
    static Candidate savedSource(String packageName) { return saved.get(packageName); }
    static void refreshGrid() {
        MAIN.removeCallbacks(redraw);
        MAIN.post(redraw);
    }
    public static boolean bindExtra(View item, ImageView icon, TextView label, int index) {
        if (index >= 0 && index < saved.size()) {
            Candidate candidate = new ArrayList<>(saved.values()).get(index);
            bindings.put(item, candidate);
            label.setText(candidate.label);
            try {
                icon.setImageDrawable(icon.getContext().getPackageManager().getApplicationIcon(candidate.packageName));
            } catch (android.content.pm.PackageManager.NameNotFoundException | RuntimeException unavailable) {
                icon.setImageResource(android.R.drawable.ic_media_play);
            }
            directory(Event.grid_bind, Result.observed, Reason.none, saved.size(), 0, index);
            return MusicCardPanel.isSelected(candidate.key());
        }
        bindings.put(item, null);
        label.setText("添加音源");
        icon.setImageDrawable(new AddIcon(label));
        directory(Event.ui_submit, Result.requested, Reason.submitted_unobserved, 1, 0, 0);
        return false;
    }

    private static final class AddIcon extends Drawable {
        private final TextView label;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private boolean recorded;

        AddIcon(TextView label) {
            this.label = label;
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeCap(Paint.Cap.ROUND);
        }
        @Override public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            float size = Math.min(bounds.width(), bounds.height());
            if (size <= 0) return;
            float centerX = bounds.exactCenterX(), centerY = bounds.exactCenterY();
            float arm = size * 0.21f;
            paint.setColor(label.getCurrentTextColor());
            paint.setStrokeWidth(size / 24f);
            canvas.drawCircle(centerX, centerY, size * 0.45f, paint);
            canvas.drawLine(centerX - arm, centerY, centerX + arm, centerY, paint);
            canvas.drawLine(centerX, centerY - arm, centerX, centerY + arm, paint);
            if (!recorded) {
                recorded = true;
                Diagnostic.buttonDraw(label, true, -1, -1, 0);
            }
        }
        @Override public void setAlpha(int alpha) { paint.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter filter) { paint.setColorFilter(filter); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    public static void gridVisibility(View card, boolean showing) {
        View anchor = card.findViewById(ManageButton.VIEW_ID);
        if (!(anchor instanceof ManageButton)) return;
        ManageButton button = (ManageButton) anchor;
        button.gridOpen = showing;
        if (button.panel != null) button.panel.gridVisibility(showing);
        if (showing) {
            refreshGrid();
            button.reload();
        } else button.follow.resume();
    }

    public static void openFromSources(View card, View item) {
        View anchor = card == null ? null : card.findViewById(ManageButton.VIEW_ID);
        if (anchor instanceof ManageButton && bindings.containsKey(item)) {
            ManageButton button = (ManageButton) anchor;
            Candidate choice = bindings.get(item);
            if (choice == null) button.open();
            else {
                Candidate current = saved.get(choice.packageName);
                if (current == null || !current.key().equals(choice.key()) || !current.signers.equals(choice.signers)) {
                    directory(Event.grid_select, Result.skipped, Reason.stale_card, 0, 0, 0);
                    refreshGrid();
                    return;
                }
                directory(Event.grid_select, Result.requested, Reason.none, saved.size(), 0, OPERATIONS.incrementAndGet());
                button.follow.manual();
                button.select(current);
            }
        } else {
            directory(Event.manager_open, Result.failed, card == null ? Reason.stale_card : Reason.missing_id, 0, 0, 0);
        }
    }

    public static final class ManageButton extends View {
        // Pinned public resource ID, shared by XML and programmatic construction.
        public static final int VIEW_ID = 0x7f090357;
        private AlertDialog dialog;
        private Rows rows;
        private TextView status;
        private Lease lease;
        private long generation;
        private boolean busy;
        private Model lastModel;
        private View listenedRoot;
        private MusicCardPanel panel;
        private Lease restore;
        private boolean gridOpen;
        private final MusicFollow follow = new MusicFollow(this);

        private void reload() {
            if (restore != null || !isAttachedToWindow() || dialog != null) return;
            long operation = OPERATIONS.incrementAndGet();
            restore = new Lease(operation);
            try {
                WORKER.execute(new Work(this, getContext().getApplicationContext(), Action.restore, null, restore, operation));
            } catch (RejectedExecutionException full) {
                restore = null;
                directory(Event.grid_refresh, Result.skipped, Reason.worker_busy, 0, generation, operation);
            }
        }
        private void publishGrid(Model model, long operation) {
            if (model == null || !model.writable || model.uncertain) {
                directory(Event.grid_refresh, Result.failed, Reason.storage_failure, 0, generation, operation);
                return;
            }
            saved.clear();
            for (Row row : model.members) {
                Candidate candidate = row.current;
                if (row.member.origin == Origin.oem || !MusicFollow.external(candidate.packageName)
                        || !candidate.exported || candidate.availability != Availability.visible
                        || !candidate.signers.equals(row.member.signers)) continue;
                if (!saved.containsKey(candidate.packageName) || candidate.origin == Origin.legacy)
                    saved.put(candidate.packageName, candidate);
            }
            if (panel != null && !panel.disposed()) {
                boolean kept = false;
                for (Candidate candidate : saved.values()) if (panel.selected(candidate.key())) kept = true;
                if (!kept) panel.dispose();
            }
            directory(Event.grid_refresh, Result.observed, Reason.none, saved.size(), generation, operation);
            refreshGrid();
            syncFollow();
        }
        private void showSources() {
            if (!visible() || gridOpen || dialog != null) return;
            int header = getResources().getIdentifier("dock_card_media_type_expand", "id", getContext().getPackageName());
            View original = ((View) getParent()).findViewById(header);
            if (original != null) original.performClick();
        }
        private final class Rows extends LinearLayout {
            long operation = -1;
            Rows(Context context) { super(context); }
            @Override protected void dispatchDraw(Canvas canvas) {
                super.dispatchDraw(canvas);
                if (operation >= 0 && lease != null && lease.valid && visible()) {
                    long drawn = operation; operation = -1;
                    directory(Event.ui_draw, Result.observed, Reason.none, getChildCount(), lease.generation, drawn);
                }
            }
        }
        private final View.OnLayoutChangeListener rootLayout = new View.OnLayoutChangeListener() {
            public void onLayoutChange(View v, int l, int t, int r, int b, int ol, int ot, int or, int ob) {
                if (dialog != null && (r - l != or - ol || b - t != ob - ot)) close();
                fitPanel();
                syncFollow();
            }
        };
        public ManageButton(Context context, android.util.AttributeSet attrs) {
            super(context, attrs);
            if (getId() == View.NO_ID) setId(VIEW_ID);
            Diagnostic.initialize(context);
            directory(Event.button_create, getId() == VIEW_ID ? Result.observed : Result.failed,
                    getId() == VIEW_ID ? Reason.none : Reason.missing_id, 1, 0, 0);
        }
        private boolean visible() {
            return isAttachedToWindow() && getParent() instanceof View && ((View) getParent()).isShown()
                    && getWindowVisibility() == View.VISIBLE;
        }
        private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }
        private void open() {
            directory(Event.click, Result.requested, Reason.none, 0, generation, 0);
            if (!visible()) { directory(Event.manager_open, Result.skipped, Reason.stale_card, 0, generation, 0); return; }
            if (dialog != null) { directory(Event.manager_open, Result.skipped, Reason.unchanged, 0, generation, 0); return; }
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
            explanation.setText("添加后，点音源列表中的应用图标即可切换。找不到应用时，请先在应用里播放一首歌，再点刷新。");
            content.addView(explanation);
            Button export = new Button(getContext()); export.setText("导出诊断"); content.addView(export);
            export.setOnClickListener(new View.OnClickListener() {
                public void onClick(View value) { Diagnostic.export(getContext()); }
            });
            ScrollView scroll = new ScrollView(getContext());
            rows = new Rows(getContext()); rows.setOrientation(LinearLayout.VERTICAL); scroll.addView(rows);
            content.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
            dialog = new AlertDialog.Builder(activity).setTitle("添加和管理音源").setView(content)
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
            if (busy || dialog == null || lease == null || !lease.valid || !visible()) {
                directory(Event.operation_end, Result.skipped, busy ? Reason.worker_busy : Reason.stale_card, 0, generation, 0);
                return;
            }
            final Lease current = lease; final long operation = OPERATIONS.incrementAndGet();
            final Context context = getContext().getApplicationContext(); busy = true;
            status.setText(action == Action.scan ? "正在查找音源…" : "正在保存…");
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
                directory(Event.operation_end, Result.skipped, Reason.worker_busy, 0, current.generation, operation);
            }
        }
        private void render(Model model) {
            rows.removeAllViews(); dialog.getButton(DialogInterface.BUTTON_NEUTRAL).setEnabled(true);
            if (model == null) { status.setText("请刷新读取目录。"); return; }
            String summary = model.message;
            if (model.scan != null && model.scan.channelsDenied != 0) summary += " 部分音源暂时无法读取。";
            if (model.uncertain) summary += " 上次保存未确认持久成功。";
            status.setText(summary);
            if (model.uncertain) button("重试保存当前目录", model.writable).setOnClickListener(new View.OnClickListener() {
                public void onClick(View value) { submit(Action.retry, null); }
            });
            text("已添加");
            if (model.members.isEmpty()) text("暂无已添加的音源");
            LinkedHashMap<String, Member> members = new LinkedHashMap<>();
            for (final Row row : model.members) {
                members.put(row.member.packageName, row.member);
                String state = row.member.origin == Origin.oem ? "（已在原厂列表中）"
                        : row.current.availability != Availability.visible ? "（" + availability(row.current) + "）"
                        : row.current.signers.equals(row.member.signers) ? "" : "（身份已变化，请移除后再添加）";
                text(row.current.label + state);
                button("移除", model.writable).setOnClickListener(new View.OnClickListener() {
                    public void onClick(View value) { submit(Action.remove, row.current); }
                });
            }
            text("可添加的音源");
            LinkedHashMap<String, Candidate> choices = new LinkedHashMap<>();
            if (model.scan != null) for (final Candidate candidate : model.scan.candidates) {
                if (candidate.origin == Origin.oem || members.containsKey(candidate.packageName)
                        || !MusicFollow.external(candidate.packageName) || !validSigners(candidate.signers)
                        || candidate.availability != Availability.visible || !candidate.exported) continue;
                if (!choices.containsKey(candidate.packageName)) choices.put(candidate.packageName, candidate);
            }
            if (choices.isEmpty()) text("暂无其他可添加的应用");
            for (final Candidate candidate : choices.values()) {
                button("添加  " + candidate.label, model.writable && !model.uncertain).setOnClickListener(new View.OnClickListener() {
                    public void onClick(View value) { submit(Action.add, candidate); }
                });
            }
        }
        boolean ready() {
            return visible() && !gridOpen && dialog == null && ((View) getParent()).getHeight() > 0;
        }
        private void syncFollow() {
            if (visible() && !saved.isEmpty()) follow.start();
            else follow.stop();
        }
        void select(Candidate candidate) {
            if (!(getParent() instanceof ViewGroup) || !visible()) return;
            ViewGroup parent = (ViewGroup) getParent();
            close();
            if (panel == null || panel.disposed()) {
                panel = new MusicCardPanel(getContext());
                parent.addView(panel, new ViewGroup.LayoutParams(-1, -1));
            }
            fitPanel();
            if (!panel.disposed()) { panel.bringToFront(); panel.select(candidate); }
        }
        private void fitPanel() {
            if (panel == null || panel.disposed() || !(getParent() instanceof ViewGroup)) return;
            ViewGroup parent = (ViewGroup) getParent();
            if (parent.getHeight() <= 0) {
                panel.dispose(); return;
            }
            ViewGroup.LayoutParams params = panel.getLayoutParams();
            int height = parent.getHeight();
            if (params.height != height) { params.height = height; panel.setLayoutParams(params); }
            panel.setTranslationY(0);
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
                if (queued instanceof Work && ((Work) queued).lease == expected && WORKER.remove(queued))
                    directory(Event.operation_end, Result.skipped, Reason.stale_card, 0, expected.generation, ((Work) queued).operation);
            lease.valid = false; lease = null; generation++; busy = false; lastModel = null;
            dialog = null; rows = null; status = null; if (active.get() == this) active.clear();
            reload();
            follow.resume();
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
            // Observe the exact OEM clone precondition without changing forceId/clone/apply.
            try {
                int missing = 0, duplicate = 0;
                java.util.HashSet<Integer> ids = new java.util.HashSet<>();
                if (getParent() instanceof ViewGroup) {
                    ViewGroup parent = (ViewGroup) getParent();
                    for (int i = 0; i < parent.getChildCount(); i++) {
                        int id = parent.getChildAt(i).getId();
                        if (id == View.NO_ID) missing++;
                        else if (!ids.add(id)) duplicate++;
                    }
                    directory(Event.identity_check, missing + duplicate == 0 ? Result.observed : Result.failed,
                            missing != 0 ? Reason.missing_id : duplicate != 0 ? Reason.duplicate_id : Reason.none,
                            parent.getChildCount(), generation, 0);
                }
            } catch (Throwable ignored) { /* Only diagnostic observation is isolated. */ }
            directory(Event.card_attach, Result.observed, Reason.none, 0, generation, 0);
            reload();
        }
        @Override protected void onDetachedFromWindow() {
            follow.stop();
            if (restore != null) { restore.valid = false; restore = null; }
            gridOpen = false;
            if (panel != null) { panel.dispose(); panel = null; }
            close(); if (listenedRoot != null) listenedRoot.removeOnLayoutChangeListener(rootLayout); listenedRoot = null;
            directory(Event.card_detach, Result.observed, Reason.none, 0, generation, 0); super.onDetachedFromWindow();
        }
        @Override protected void onVisibilityChanged(View view, int value) {
            super.onVisibilityChanged(view, value); if (dialog != null && !visible()) close();
            if (follow != null && view != this) syncFollow();
        }
        @Override protected void onWindowVisibilityChanged(int value) {
            if (value != View.VISIBLE && panel != null) { panel.dispose(); panel = null; }
            super.onWindowVisibilityChanged(value); if (dialog != null && !visible()) close();
            if (follow != null) syncFollow();
        }
        @Override protected void onSizeChanged(int w, int h, int oldw, int oldh) {
            super.onSizeChanged(w, h, oldw, oldh);
            if (dialog != null) close();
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
