.class Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;
.super Ljava/lang/Object;
.source "DockCardMediaHolder.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V
    .locals 0

    .line 280
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :selected_seek_holder_current
    return-void
    :selected_seek_holder_current
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :selected_seek_view_current
    return-void
    :selected_seek_view_current
    if-eqz p3, :cond_0

    # Preserve framework progress/fromUser before the existing formatting overwrites p1/p2/p3.
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;
    invoke-static {v0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->noteSeekFromUser(Ljava/lang/Object;Landroid/widget/SeekBar;IZ)V

    .line 284
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$200(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvProgress:Lcom/hozonauto/commonbase/widget/HzTextView;

    div-int/lit16 p2, p2, 0x3e8

    int-to-long p2, p2

    invoke-static {p2, p3}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :selected_seek_holder_current
    return-void
    :selected_seek_holder_current
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;
    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beginSeekFor(Ljava/lang/Object;Landroid/widget/SeekBar;)Z
    move-result v0
    if-nez v0, :selected_seek_started
    return-void
    :selected_seek_started
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$402(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Z)Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3

    .line 295
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :selected_seek_holder_current
    return-void
    :selected_seek_holder_current
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;
    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->finishSeekFor(Ljava/lang/Object;Landroid/widget/SeekBar;)Z
    move-result v0
    if-eqz v0, :sources_oem_seek
    return-void
    :sources_oem_seek
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$402(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Z)Z

    .line 296
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    .line 297
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    .line 298
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onStopTrackingTouch progress="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardMediaHolder"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v1

    const-string v2, "\u62d6\u52a8\u8fdb\u5ea6\u6761"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 300
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->controlMediaPosition(II)V

    return-void
.end method
