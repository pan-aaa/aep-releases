.class Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;
.super Ljava/lang/Object;
.source "SoundIconViewHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundIconView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final selectedLease:Ljava/lang/Object;

.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)V
    .locals 1

    .line 156
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;->selectedLease:Ljava/lang/Object;
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 159
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;->selectedLease:Ljava/lang/Object;
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :selected_callback_current
    return-void
    :selected_callback_current
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :selected_view_current
    return-void
    :selected_view_current

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$200(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardIvArrowClose:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "close"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 160
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-static {p1, v1, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$300(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;ZZZ)V

    .line 161
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$400(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 162
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$400(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$500(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 163
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$400(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$500(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 166
    :cond_0
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-static {p1, v1, v0, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$300(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;ZZZ)V

    :cond_1
    :goto_0
    return-void
.end method
