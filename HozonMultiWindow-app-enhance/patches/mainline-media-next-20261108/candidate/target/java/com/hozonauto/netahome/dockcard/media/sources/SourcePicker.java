package com.hozonauto.netahome.dockcard.media.sources;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.view.ContextThemeWrapper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/** Attached, themed touch/focus dialog. A plus button is UI only and never a media-source Bean. */
public final class SourcePicker {
    private static SourcePicker active;
    private final Handler main=new Handler(Looper.getMainLooper());
    private final WeakReference<Object> helper;
    private final WeakReference<View> anchor;
    private final Context context;
    private final AlertDialog dialog;
    private final TextView status;
    private final ListView list;
    private final Rows adapter=new Rows();
    private final ArrayList<SourceDiscovery.Found> items=new ArrayList<SourceDiscovery.Found>();
    private int generation;
    private boolean disposed;
    private Thread scan;
    private SourcePicker(Object owner,View root) {
        helper=new WeakReference<Object>(owner);anchor=new WeakReference<View>(root);
        boolean dark=(root.getResources().getConfiguration().uiMode&Configuration.UI_MODE_NIGHT_MASK)==Configuration.UI_MODE_NIGHT_YES;
        context=new ContextThemeWrapper(root.getContext(),dark?android.R.style.Theme_DeviceDefault_Dialog_Alert:android.R.style.Theme_DeviceDefault_Light_Dialog_Alert);
        LinearLayout content=new LinearLayout(context);content.setOrientation(LinearLayout.VERTICAL);content.setPadding(dp(20),dp(8),dp(20),dp(8));
        status=new TextView(context);status.setTextSize(16);status.setPadding(0,0,0,dp(12));content.addView(status);
        list=new ListView(context);list.setAdapter(adapter);list.setItemsCanFocus(true);list.setDividerHeight(dp(1));
        content.addView(list,new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,dp(360)));
        dialog=new AlertDialog.Builder(context).setTitle("音源管理").setView(content).setNegativeButton("完成",null).create();
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener(){@Override public void onDismiss(DialogInterface value){dispose();}});
        Window window=dialog.getWindow();
        if(window!=null){window.setType(WindowManager.LayoutParams.TYPE_APPLICATION_ATTACHED_DIALOG);WindowManager.LayoutParams attrs=window.getAttributes();attrs.token=root.getApplicationWindowToken();window.setAttributes(attrs);}
    }
    public static void show(Object owner,View root) {
        SelectionGuard.main();if(!root.isAttachedToWindow()||root.getApplicationWindowToken()==null)return;
        if(active!=null){active.dialog.dismiss();}
        final SourcePicker next=new SourcePicker(owner,root);active=next;
        try{
            next.dialog.show();Window w=next.dialog.getWindow();
            if(w!=null){int width=Math.min(next.dp(900),(int)(root.getResources().getDisplayMetrics().widthPixels*0.85f));
                w.setLayout(width,ViewGroup.LayoutParams.WRAP_CONTENT);
                ViewGroup.LayoutParams params=next.list.getLayoutParams();params.height=Math.min(next.dp(480),(int)(root.getResources().getDisplayMetrics().heightPixels*0.60f));next.list.setLayoutParams(params);}
            next.load();
        }catch(WindowManager.BadTokenException|IllegalStateException unavailable){next.dispose();Toast.makeText(root.getContext(),"音源管理窗口暂不可用",Toast.LENGTH_SHORT).show();}
    }
    public static void dismissFor(View root){if(active!=null&&active.anchor.get()==root)active.dialog.dismiss();}
    static void packagesChanged(){if(active!=null)active.load();}
    static void refreshStatus(){if(active!=null&&!active.disposed)active.adapter.notifyDataSetChanged();}
    private void load(){
        if(disposed)return;
        final int request=++generation;status.setText("正在发现当前用户的音源应用…");
        if(scan!=null&&scan.isAlive())return; // Existing result observes generation and starts one fresh scan.
        scan=new Thread(new Runnable(){@Override public void run(){
            SourceDiscovery.Result outcome;
            try { outcome=SourceDiscovery.scan(context.getApplicationContext()); }
            catch(RuntimeException denied) { outcome=new SourceDiscovery.Result(new ArrayList<SourceDiscovery.Found>(),"当前用户的音源信息暂不可访问，请稍后重新打开"); }
            final SourceDiscovery.Result found=outcome;
            main.post(new Runnable(){@Override public void run(){
                scan=null;if(disposed)return;if(request!=generation){load();return;}
                items.clear();items.addAll(found.items);status.setText(found.reason);adapter.notifyDataSetChanged();
            }});
        }},"music-source-discovery");scan.start();
    }
    private void dispose(){
        disposed=true;generation++;main.removeCallbacksAndMessages(null);items.clear();
        list.setAdapter(null);dialog.setOnDismissListener(null);if(active==this)active=null;
        Object owner=helper.get();if(owner!=null)SourceDirectory.refreshView(owner);
    }
    private int dp(int value){return Math.round(value*context.getResources().getDisplayMetrics().density);}
    private final class Rows extends BaseAdapter {
        @Override public int getCount(){return items.size();}
        @Override public Object getItem(int position){return items.get(position);}
        @Override public long getItemId(int position){return position;}
        @Override public View getView(int position,View recycled,ViewGroup parent){
            final SourceDiscovery.Found found=items.get(position);final SourceCatalog.Entry entry=found.register();
            final boolean joined=SourceDirectory.joined(context,entry);
            LinearLayout row=new LinearLayout(context);row.setGravity(Gravity.CENTER_VERTICAL);row.setPadding(0,dp(10),0,dp(10));row.setMinimumHeight(dp(76));
            ImageView icon=new ImageView(context);try{icon.setImageDrawable(context.getPackageManager().getApplicationIcon(found.packageName));}catch(Exception absent){icon.setImageResource(android.R.drawable.sym_def_app_icon);}
            icon.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);row.addView(icon,new LinearLayout.LayoutParams(dp(48),dp(48)));
            LinearLayout text=new LinearLayout(context);text.setOrientation(LinearLayout.VERTICAL);text.setPadding(dp(12),0,dp(8),0);
            TextView name=new TextView(context);name.setText(found.label);name.setTextSize(19);name.setTypeface(null,Typeface.BOLD);text.addView(name);
            TextView detail=new TextView(context);detail.setTextSize(13);
            SourceCatalog.Entry inspection=entry.external()?entry:new SourceCatalog.Entry("inspect",found.label,-1,0,found.packageName,found.browser,found.signer);
            SourceAvailability available=SourceAvailability.inspect(context,inspection);
            String capability=SourceRuntime.capabilitySummary(entry);
            detail.setText(found.packageName+"\n"+capability);text.addView(detail);
            row.addView(text,new LinearLayout.LayoutParams(0,ViewGroup.LayoutParams.WRAP_CONTENT,1));
            final Button toggle=new Button(context);toggle.setText(joined?(entry.external()?"已加入\n移除":"已加入") :"未加入\n添加");toggle.setTextSize(16);toggle.setMinWidth(dp(100));toggle.setMinHeight(dp(56));
            toggle.setContentDescription(found.label+(joined?"，已加入，点击移除":"，未加入，点击添加"));
            toggle.setEnabled(entry.external());
            if(!entry.external())toggle.setContentDescription(found.label+"，原厂已加入，保留");
            toggle.setOnClickListener(new View.OnClickListener(){@Override public void onClick(View view){
                Object owner=helper.get();if(owner==null||disposed)return;
                SourceDirectory.membership(owner,entry,!SourceDirectory.joined(context,entry));notifyDataSetChanged();
            }});
            row.addView(toggle,new LinearLayout.LayoutParams(dp(112),ViewGroup.LayoutParams.WRAP_CONTENT));return row;
        }
    }
}
