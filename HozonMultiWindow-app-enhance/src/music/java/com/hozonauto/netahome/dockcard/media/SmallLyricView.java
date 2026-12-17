package com.hozonauto.netahome.dockcard.media;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.SystemClock;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.View;

/** Noninteractive overlay: three rows on the small card, measured odd row count on the big card. */
public final class SmallLyricView extends View implements Runnable {
    private static final java.util.concurrent.atomic.AtomicLong REVISIONS=new java.util.concurrent.atomic.AtomicLong();
    private static long nextRevision() {
        long before;
        do { before=REVISIONS.get();if(before==Long.MAX_VALUE) return 0; }
        while(!REVISIONS.compareAndSet(before,before+1));
        return before+1;
    }
    private final TextPaint current = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint normal = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private LyricDocument document;
    private LyricFrame identity, diagnosticIdentity, statusIdentity;
    private final int[] rows=new int[5], positions=new int[5], oldRows=new int[5];
    private final float[] oldPositions=new float[5], mergedPositions=new float[5];
    private int count,oldCount,visibleHalf;
    private int index = -1;
    private long epoch = -1, durationMs = 8000, anchorMs, elapsedMs;
    private String currentText = "";
    private String statusText = "";
    private String statusPreview = "";
    private boolean playing, big, rest, transition, normalTransition, geometryChanged;
    private long transitionAt,lastDrawRevision=-1;
    private OfflineMusicDiagnostics.Trace diagnosticTrace;
    private java.lang.ref.WeakReference<LyricHost> healthOwner;
    private long healthRevision;
    long healthRevision() { return healthRevision; }
    void setHealthOwner(LyricHost owner) {
        healthOwner=owner==null?null:new java.lang.ref.WeakReference<LyricHost>(owner);
    }
    void setDiagnosticTrace(OfflineMusicDiagnostics.Trace trace) { diagnosticTrace=trace; }
    void setFrameIdentity(LyricFrame frame) { diagnosticIdentity=frame; }
    boolean transitioning() { return transition; }

    boolean retainsRest(LyricFrame expected,int row) {
        // Read only the currently submitted rest. A cleared, hidden or replaced frame cannot qualify.
        return expected!=null && !expected.retired && identity==expected && document==expected.document
                && document!=null && document.timed() && rest && row==index && index>=0
                && index<document.lines().size() && document.lines().get(index).isEmpty()
                && drawableNow() && getWidth()>0 && getHeight()>0;
    }

    public SmallLyricView(Context context) {
        super(context);
        setClickable(false); setFocusable(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        current.setFakeBoldText(true);
    }

    void setFrame(LyricDocument doc,int row,long duration,long elapsed,
                  boolean active,long generation,boolean large,boolean resting,LyricFrame frame) {
        if (doc.plain()) { setPlainFrame(doc, generation, large, frame); return; }
        long now = SystemClock.uptimeMillis();
        String line=doc.lines().get(row);
        boolean same=identity==frame && document==doc && frame!=null && !frame.retired
                && com.hozonauto.netahome.dockcard.media.sources.SelectionGuard.accepts(frame.selection);
        boolean layoutChanged=large!=big || geometryChanged;
        boolean changed=!statusText.isEmpty() || !same || generation!=epoch || row!=index
                || resting!=rest || !line.equals(currentText);
        long effectiveElapsed = elapsedMs + (playing ? Math.max(0, now - anchorMs) : 0);
        boolean corrected = Math.abs(effectiveElapsed - elapsed) > 250;
        boolean animate=changed && same && active && playing && frame.continuous && doc.timed()
                && !layoutChanged && generation==epoch && row==index+1 && doc.timeAt(row)>doc.timeAt(index);
        if(animate) {
            float fraction=transition?Math.min(1f,Math.max(0,now-transitionAt)/180f):1f;
            boolean carryNormal=transition && fraction<1f && normalTransition;
            for(int i=0;i<count;i++) {
                int before=find(oldRows,oldCount,rows[i]);
                float from=before>=0?oldPositions[before]:positions[i]+1;
                mergedPositions[i]=transition?from+(positions[i]-from)*fraction:positions[i];
            }
            oldCount=count;
            System.arraycopy(rows,0,oldRows,0,count);System.arraycopy(mergedPositions,0,oldPositions,0,count);
            transition=true;transitionAt=now;normalTransition=carryNormal || rest || resting;
        } else if(changed || layoutChanged || !active || frame==null || !frame.continuous) cancelTransition();
        if(!active) removeCallbacks(this);
        boolean revision=changed || active!=playing || layoutChanged;
        if(revision) healthRevision=nextRevision();
        if (changed || corrected || active != playing) {
            elapsedMs = Math.max(0, elapsed); anchorMs = now;
        }
        boolean redraw = revision || corrected
                || duration != durationMs;
        document=doc;identity=frame;diagnosticIdentity=frame;
        index=row;epoch=generation;big=large;rest=resting;geometryChanged=false;
        durationMs = Math.max(2500L, Math.min(30000L, duration)); playing = active;
        currentText = line; statusText = ""; statusPreview = "";statusIdentity=null;
        if(changed || layoutChanged || visibleHalf!=half()) buildWindow();
        if(revision && frame!=null) frame.event(LyricFrame.SUBMIT,LyricFrame.SUBMITTED,
                rest?LyricFrame.REST:LyricFrame.LYRIC,healthRevision,index,transition);
        if (redraw) invalidate();
    }

    /** A fixed text excerpt has no current row, playback animation or synchronized draw receipt. */
    private void setPlainFrame(LyricDocument doc,long generation,boolean large,LyricFrame frame) {
        boolean same=identity==frame && document==doc && frame!=null && !frame.retired
                && com.hozonauto.netahome.dockcard.media.sources.SelectionGuard.accepts(frame.selection);
        boolean changed=!same || generation!=epoch || !statusText.isEmpty() || playing || rest;
        boolean layoutChanged=large!=big || geometryChanged;
        removeCallbacks(this);cancelTransition();
        if(frame!=null) frame.stopMotion();
        document=doc;identity=frame;diagnosticIdentity=frame;statusIdentity=null;
        index=0;epoch=generation;big=large;rest=false;playing=false;geometryChanged=false;
        currentText="";statusText="";statusPreview="";elapsedMs=0;anchorMs=0;count=0;
        if(changed || layoutChanged) {
            healthRevision=nextRevision();
            if(frame!=null) frame.event(LyricFrame.SUBMIT,LyricFrame.SUBMITTED,
                    LyricFrame.STATUS,healthRevision,-1,false);
            invalidate();
        }
    }

    private int half() {
        float height=Math.min(48f,getHeight()/3f);
        return big && height>0 ? Math.max(1,(Math.min(5,(int)(getHeight()/height))-1)/2):1;
    }
    private void buildWindow() {
        count=0;visibleHalf=half();
        if(document==null || index<0 || index>=document.lines().size()) return;
        if(!rest) {
            for(int delta=-visibleHalf;delta<=visibleHalf;delta++) {
                int row=index+delta;
                if(row>=0 && row<document.lines().size()) { rows[count]=row;positions[count++]=delta; }
            }
        } else {
            int before=index,after=index;
            for(int distance=1;distance<=visibleHalf;distance++) {
                before=before<0?-1:document.neighbor(before,-1);
                after=after<0?-1:document.neighbor(after,1);
                if(before>=0) { rows[count]=before;positions[count++]=-distance; }
                if(after>=0) { rows[count]=after;positions[count++]=distance; }
            }
        }
    }
    private void cancelTransition() { transition=false;normalTransition=false;oldCount=0; }
    void cancelMotion() { cancelTransition();geometryChanged=true;removeCallbacks(this);invalidate(); }
    void clear() { clear(LyricFrame.CLEAR); }
    void clear(int cause) {
        boolean hadText = index >= 0 || !statusText.isEmpty();
        removeCallbacks(this);
        LyricFrame previous=identity!=null?identity:statusIdentity!=null?statusIdentity:diagnosticIdentity;
        cancelTransition();rest=false;document=null;identity=null;count=0;index=-1;epoch=-1;
        diagnosticIdentity=null;statusIdentity=null;
        currentText = ""; statusText = ""; statusPreview = ""; playing = false; elapsedMs = 0;
        if(hadText) healthRevision=nextRevision();
        if(previous!=null) {
            previous.stopMotion();
            if(hadText) previous.event(LyricFrame.SUBMIT,cause,LyricFrame.NONE,healthRevision,-1,false);
        }
        if (hadText) invalidate();
    }

    /** UI status has no lyric epoch and never acknowledges a lyric frame. */
    void setStatus(String text) {
        setStatus(text, "");
    }

    /** A future first row is a normal-color preview, never a current lyric frame. */
    void setStatus(String text, String preview) {
        setStatus(text,preview,LyricFrame.CLEAR);
    }
    void setStatus(String text,String preview,int cause) {
        if(text.equals(statusText) && preview.equals(statusPreview) && index<0 && statusIdentity==diagnosticIdentity) return;
        LyricFrame incoming=diagnosticIdentity;
        clear(cause);statusText=text;statusPreview=preview;diagnosticIdentity=incoming;statusIdentity=incoming;
        healthRevision=nextRevision();
        if(diagnosticIdentity!=null) diagnosticIdentity.event(LyricFrame.SUBMIT,LyricFrame.SUBMITTED,
                preview.isEmpty()?LyricFrame.STATUS:LyricFrame.PRELUDE,healthRevision,-1,false);
        invalidate();
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        removeCallbacks(this);
        if(!drawableNow()) { clear(LyricFrame.HIDDEN);return; }
        LyricFrame displayed=identity!=null?identity:diagnosticIdentity;
        if((document!=null || !statusPreview.isEmpty()) && displayed!=null
                && (displayed.retired || !com.hozonauto.netahome.dockcard.media.sources.SelectionGuard.accepts(displayed.selection))) {
            clear(LyricFrame.INVALID_IDENTITY);return;
        }
        if (!statusText.isEmpty()) {
            float previewLineHeight = Math.min(48f, getHeight() / 3f);
            normal.setTextSize(statusPreview.isEmpty() ? 28f : Math.min(28f, previewLineHeight * 0.60f));
            String text = TextUtils.ellipsize(statusText, normal, Math.max(0, getWidth() - 24f),
                    TextUtils.TruncateAt.END).toString();
            float baseline = getHeight() / 2f - (normal.ascent() + normal.descent()) / 2f;
            canvas.drawText(text, (getWidth() - normal.measureText(text)) / 2f, baseline, normal);
            if (!statusPreview.isEmpty()) {
                String preview = TextUtils.ellipsize(statusPreview, normal, Math.max(0, getWidth() - 24f),
                        TextUtils.TruncateAt.END).toString();
                canvas.drawText(preview, (getWidth() - normal.measureText(preview)) / 2f,
                        baseline + previewLineHeight, normal);
            }
            drawn(statusPreview.isEmpty()?LyricFrame.STATUS:LyricFrame.PRELUDE);
            return;
        }
        if(document==null || index<0 || index>=document.lines().size()) return;
        if(document.plain()) { drawPlain(canvas); return; }
        float lineHeight = Math.min(48f, getHeight() / 3f);
        current.setTextSize(Math.min(34f, lineHeight * 0.72f));
        normal.setTextSize(Math.min(28f, lineHeight * 0.60f));
        float baseline = getHeight() / 2f - (current.ascent() + current.descent()) / 2f;
        float edge = 12f, width = Math.max(0, getWidth() - edge * 2);
        float fraction=transition?Math.min(1f,Math.max(0,SystemClock.uptimeMillis()-transitionAt)/180f):1f;
        if(fraction>=1f) cancelTransition();
        int save=canvas.save();canvas.clipRect(0,0,getWidth(),getHeight());
        for(int i=0;i<count;i++) {
            int old=find(oldRows,oldCount,rows[i]);
            float from=old>=0?oldPositions[old]:positions[i]+1;
            float position=transition?from+(positions[i]-from)*fraction:positions[i];
            drawRow(canvas,rows[i],baseline+position*lineHeight,width,edge,
                    !rest && rows[i]==index && !(transition && normalTransition));
        }
        if(transition) for(int i=0;i<oldCount;i++) if(find(rows,count,oldRows[i])<0)
            drawRow(canvas,oldRows[i],baseline+(oldPositions[i]-fraction)*lineHeight,width,edge,false);
        if(rest) {
            String placeholder="间奏";
            canvas.drawText(placeholder,(getWidth()-normal.measureText(placeholder))/2f,baseline,normal);
        }
        canvas.restoreToCount(save);
        LyricDiagnostics.record(LyricDiagnostics.VIEW_DRAW, diagnosticTrace);
        if(!rest && !currentText.isEmpty() && !(transition && normalTransition)) ExternalLyrics.frameDrawn(epoch,identity);
        drawn(rest?LyricFrame.REST:LyricFrame.LYRIC);
        try { LyricHost owner=healthOwner==null?null:healthOwner.get();
            if(owner!=null) owner.health.drawn(healthRevision);
        } catch(Throwable ignored) { }
        long elapsed=elapsedMs+(playing?Math.max(0,SystemClock.uptimeMillis()-anchorMs):0);
        if(playing && (transition || !rest && !currentText.isEmpty() && current.measureText(currentText)>width
                && elapsed<durationMs)) postDelayed(this,32L);
    }

    private void drawPlain(Canvas canvas) {
        final float edge=12f,width=Math.max(0,getWidth()-edge*2);
        final float headingHeight=Math.min(32f,getHeight()/3f);
        final float bodyHeight=getHeight()-headingHeight;
        final float lineHeight=Math.min(38f,Math.max(24f,bodyHeight/3f));
        int first=0;
        while(first<document.lines().size() && document.lines().get(first).isEmpty()) first++;
        int visible=Math.min(16,Math.max(0,(int)(bodyHeight/lineHeight)));
        boolean overflow=document.lines().size()-first>visible;
        float footerHeight=overflow?Math.min(22f,bodyHeight/3f):0f;
        if(overflow) visible=Math.min(16,Math.max(0,(int)((bodyHeight-footerHeight)/lineHeight)));
        int save=canvas.save();canvas.clipRect(0,0,getWidth(),getHeight());
        normal.setTextSize(Math.min(22f,headingHeight*0.72f));
        drawPlainRow(canvas,"文字歌词·暂无法同步",headingHeight/2f,width);
        normal.setTextSize(Math.min(26f,lineHeight*0.68f));
        for(int i=0;i<visible && first+i<document.lines().size();i++)
            drawPlainRow(canvas,document.lines().get(first+i),headingHeight+(i+0.5f)*lineHeight,width);
        if(overflow) {
            normal.setTextSize(Math.min(18f,footerHeight*0.72f));
            drawPlainRow(canvas,"…… 后续歌词未展示",getHeight()-footerHeight/2f,width);
        }
        canvas.restoreToCount(save);
        LyricDiagnostics.record(LyricDiagnostics.VIEW_DRAW,diagnosticTrace);
        drawn(LyricFrame.STATUS);
        try { LyricHost owner=healthOwner==null?null:healthOwner.get();
            if(owner!=null) owner.health.drawn(healthRevision);
        } catch(Throwable ignored) { }
    }
    private void drawPlainRow(Canvas canvas,String value,float center,float width) {
        String text=TextUtils.ellipsize(value,normal,width,TextUtils.TruncateAt.END).toString();
        canvas.drawText(text,(getWidth()-normal.measureText(text))/2f,
                center-(normal.ascent()+normal.descent())/2f,normal);
    }

    private static int find(int[] values,int size,int value) {
        for(int i=0;i<size;i++) if(values[i]==value) return i;return -1;
    }
    private void drawRow(Canvas canvas,int row,float y,float width,float edge,boolean highlighted) {
        String text=document.lines().get(row);
        if(highlighted) {
            float measured=current.measureText(text);
            if(measured<=width) canvas.drawText(text,(getWidth()-measured)/2f,y,current);
            else {
                long elapsed=elapsedMs+(playing?Math.max(0,SystemClock.uptimeMillis()-anchorMs):0);
                float fraction=Math.min(1f,elapsed/(float)durationMs);
                int save=canvas.save();canvas.clipRect(edge,y+current.ascent(),getWidth()-edge,y+current.descent()+2);
                canvas.drawText(text,edge-(measured-width)*fraction,y,current);canvas.restoreToCount(save);
            }
        } else {
            String clipped=TextUtils.ellipsize(text,normal,width,TextUtils.TruncateAt.END).toString();
            canvas.drawText(clipped,(getWidth()-normal.measureText(clipped))/2f,y,normal);
        }
    }
    private void drawn(int kind) {
        if(lastDrawRevision==healthRevision) return;lastDrawRevision=healthRevision;
        LyricFrame frame=identity!=null?identity:diagnosticIdentity;
        if (kind == LyricFrame.LYRIC && !currentText.isEmpty() && count > 0 && getWidth() > 24)
            McLyricEngine.bluetoothDrawn(frame, healthRevision);
        if(frame!=null) frame.event(LyricFrame.DRAW,LyricFrame.DRAWN,kind,healthRevision,
                document!=null && document.plain()?-1:index,transition);
    }

    // OverlayViewGroup has no normal parent chain, so isShown() is false here.
    // LyricHost checks the real host and its bounds before supplying a frame;
    // Android dispatches overlay drawing with that host. Keep local/window gates.
    private boolean drawableNow() {
        return isAttachedToWindow() && getVisibility() == VISIBLE
                && getWindowVisibility() == VISIBLE;
    }

    // Use the same resolved theme/state colors as the visible OEM metadata.
    void setTextColors(int currentColor, int normalColor) {
        if (current.getColor() == currentColor && normal.getColor() == normalColor) return;
        current.setColor(currentColor);
        normal.setColor(normalColor);
        invalidate();
    }
    @Override protected void onAttachedToWindow() { super.onAttachedToWindow(); invalidate(); }
    @Override protected void onDetachedFromWindow() {
        clear(LyricFrame.DETACHED);super.onDetachedFromWindow();
    }
    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        try { LyricHost owner=healthOwner==null?null:healthOwner.get();
            if(owner!=null) owner.health.window(owner,visibility);
        } catch(Throwable ignored) { }
        if(visibility!=VISIBLE) clear(LyricFrame.WINDOW);else invalidate();
    }
    @Override protected void onSizeChanged(int w,int h,int oldw,int oldh) {
        super.onSizeChanged(w,h,oldw,oldh);
        if(w<=0 || h<=0) clear(LyricFrame.GEOMETRY);else { cancelMotion();buildWindow(); }
    }
    @Override public void run() { if(drawableNow()) invalidate();else clear(LyricFrame.HIDDEN); }
}
