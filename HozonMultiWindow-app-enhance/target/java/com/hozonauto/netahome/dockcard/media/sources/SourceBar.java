package com.hozonauto.netahome.dockcard.media.sources;

import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import java.lang.ref.WeakReference;
import java.util.List;

/** Fixed trailing plus is outside the scrolling source row and never receives any source handle. */
public final class SourceBar implements View.OnLayoutChangeListener,View.OnAttachStateChangeListener {
    private static WeakReference<SourceBar> active=new WeakReference<SourceBar>(null);
    private final WeakReference<Object> helper;
    private final View root,bar,row,arrow,lyric;
    private final Button plus;
    private int lastUiMode;
    private SourceBar(Object owner)throws ReflectiveOperationException{
        helper=new WeakReference<Object>(owner);Object binding=SourceDirectory.field(owner,"mDockCardItemMediaBinding");
        root=(View)SourceDirectory.invoke(binding,"getRoot",new Class<?>[0]);
        lastUiMode=root.getResources().getConfiguration().uiMode;
        bar=required("dock_card_cl_type_expand");row=required("dock_card_type_rv");arrow=required("dock_card_iv_arrow_close");lyric=required("dock_card_btn_lyric");
        if(!(bar instanceof LinearLayout))throw new IllegalStateException("Source bar must retain horizontal LinearLayout contract");
        plus=new Button(root.getContext());plus.setText("＋");plus.setTextSize(26);plus.setContentDescription("添加或管理音源");plus.setFocusable(true);
        plus.setMinWidth(0);plus.setMinimumWidth(0);plus.setMinHeight(0);plus.setMinimumHeight(0);plus.setPadding(0,0,0,0);
        plus.setOnClickListener(new View.OnClickListener(){@Override public void onClick(View view){Object live=helper.get();if(live!=null)SourcePicker.show(live,root);}});
        LinearLayout layout=(LinearLayout)bar;layout.addView(plus,Math.max(0,layout.indexOfChild(arrow)),new LinearLayout.LayoutParams(dimension("px_14"),ViewGroup.LayoutParams.MATCH_PARENT));
        root.addOnAttachStateChangeListener(this);
    }
    private View required(String name){int id=root.getResources().getIdentifier(name,"id",root.getContext().getPackageName());View view=id==0?null:root.findViewById(id);if(view==null)throw new IllegalStateException("Missing source-bar anchor: "+name);return view;}
    private int dimension(String name){int id=root.getResources().getIdentifier(name,"dimen",root.getContext().getPackageName());if(id==0)throw new IllegalStateException("Missing source-bar dimension: "+name);return root.getResources().getDimensionPixelSize(id);}
    public static void bind(Object owner){
        SelectionGuard.main();SourceBar old=active.get();if(old!=null)old.dispose();
        try{SourceBar next=new SourceBar(owner);active=new WeakReference<SourceBar>(next);next.listen();next.measure();}
        catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
    }
    private void listen(){root.removeOnLayoutChangeListener(this);lyric.removeOnLayoutChangeListener(this);root.addOnLayoutChangeListener(this);lyric.addOnLayoutChangeListener(this);}
    private void dispose(){SourcePicker.dismissFor(root);root.removeOnLayoutChangeListener(this);lyric.removeOnLayoutChangeListener(this);root.removeOnAttachStateChangeListener(this);((ViewGroup)bar).removeView(plus);}
    public static void refresh(Object owner){SourceBar value=active.get();if(value!=null&&value.helper.get()==owner)value.measure();}
    public static void refreshOwner(){SourceBar value=active.get();if(value!=null)value.measure();}
    private void measure(){
        Object owner=helper.get();if(owner==null)return;
        int uiMode=root.getResources().getConfiguration().uiMode;
        if(uiMode!=lastUiMode){lastUiMode=uiMode;SourcePicker.dismissFor(root);}
        try{
            boolean expanded=(Boolean)SourceDirectory.field(owner,"isIconExp") || ((List<?>)SourceDirectory.field(owner,"iconList")).isEmpty();plus.setVisibility(expanded?View.VISIBLE:View.GONE);
            if(root.getWidth()<=0)return;int count=((List<?>)SourceDirectory.field(owner,"iconList")).size();if(!expanded)count=Math.min(2,count);
            int end=root.getWidth()-root.getPaddingRight();if(lyric.getVisibility()==View.VISIBLE&&lyric.getLeft()>bar.getLeft())end=Math.min(end,lyric.getLeft()-dimension("px_1"));
            int arrowWidth=arrow.getLayoutParams().width>0?arrow.getLayoutParams().width:dimension("px_14"), plusWidth=expanded?dimension("px_14"):0;
            int padding=bar.getPaddingLeft()+bar.getPaddingRight(), budget=Math.max(0,end-Math.max(root.getPaddingLeft(),bar.getLeft())-arrowWidth-plusWidth-padding);
            int rowWidth=(int)Math.min((long)budget,(long)count*(dimension("px_14")+dimension("px_4")));
            width(row,rowWidth);width(bar,rowWidth+arrowWidth+plusWidth+padding);
        }catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
    }
    private static void width(View view,int value){ViewGroup.LayoutParams params=view.getLayoutParams();if(params.width!=value){params.width=value;view.setLayoutParams(params);}}
    @Override public void onLayoutChange(View view,int l,int t,int r,int b,int ol,int ot,int or,int ob){measure();}
    @Override public void onViewAttachedToWindow(View view){listen();measure();}
    @Override public void onViewDetachedFromWindow(View view){SourcePicker.dismissFor(root);root.removeOnLayoutChangeListener(this);lyric.removeOnLayoutChangeListener(this);}
}
