.class Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;
.super Ljava/lang/Object;
.source "DockCardMediaHolder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V
    .registers 2

    .line 307
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 9

    .line 311
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->handleClick(Ljava/lang/Object;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$500(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v0, v0, v2

    const-string v1, "DockCardMediaHolder"

    if-gez v0, :cond_22

    const-string p1, "mClickListener wait a moment"

    .line 312
    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 315
    :cond_22
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$502(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;J)J

    .line 317
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    .line 319
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 321
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$200(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->getRoot()Lcom/hozonauto/commonbase/widget/HzConstraintLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getId()I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-ne p1, v2, :cond_75

    .line 322
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick open audioSource="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eq v0, v4, :cond_6c

    if-ne v0, v5, :cond_63

    goto :goto_6c

    .line 326
    :cond_63
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->openMusicApp(II)V

    goto/16 :goto_247

    .line 324
    :cond_6c
    :goto_6c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->startMedia(I)V

    goto/16 :goto_247

    .line 329
    :cond_75
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$600(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v2}, Landroid/widget/Button;->getId()I

    move-result v2

    if-ne p1, v2, :cond_cb

    .line 330
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick playOrPause audioSource="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object p1

    if-eqz p1, :cond_b9

    .line 332
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_b9

    .line 333
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object p1

    const-string v1, "\u6682\u505c"

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 334
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->controlMediaPause(I)V

    goto/16 :goto_247

    .line 336
    :cond_b9
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object p1

    const-string v1, "\u64ad\u653e"

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 337
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->controlMediaPlay(I)V

    goto/16 :goto_247

    .line 340
    :cond_cb
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$600(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v2}, Landroid/widget/Button;->getId()I

    move-result v2

    if-ne p1, v2, :cond_f6

    .line 341
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick prev audioSource="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->controlMediaPrev(I)V

    goto/16 :goto_247

    .line 344
    :cond_f6
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$600(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v2}, Landroid/widget/Button;->getId()I

    move-result v2

    if-ne p1, v2, :cond_121

    .line 345
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick next audioSource="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->controlMediaNext(I)V

    goto/16 :goto_247

    .line 348
    :cond_121
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$600(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v2}, Landroid/widget/Button;->getId()I

    move-result v2

    const/16 v6, 0xa

    if-ne p1, v2, :cond_159

    .line 349
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick repeatMode audioSource="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-ne v0, v6, :cond_150

    .line 351
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->openMusicApp(II)V

    goto/16 :goto_247

    .line 353
    :cond_150
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->controlChangeRepeatMode(I)V

    goto/16 :goto_247

    .line 355
    :cond_159
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$600(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v2}, Landroid/widget/Button;->getId()I

    move-result v2

    if-ne p1, v2, :cond_198

    .line 356
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick favOrList audioSource="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-ne v0, v5, :cond_186

    .line 358
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;

    move-result-object p1

    invoke-virtual {p1, v5, v5}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->startPlayActivity(II)V

    goto/16 :goto_247

    :cond_186
    const/4 p1, 0x5

    if-eq v0, p1, :cond_18f

    const/16 p1, 0x8

    if-eq v0, p1, :cond_18f

    if-ne v0, v6, :cond_247

    .line 360
    :cond_18f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->controlChangeFavState(I)V

    goto/16 :goto_247

    .line 362
    :cond_198
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$200(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v2}, Landroid/widget/Button;->getId()I

    move-result v2

    if-ne p1, v2, :cond_1c6

    .line 363
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick lyric audioSource="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eq v0, v5, :cond_1bd

    return-void

    .line 367
    :cond_1bd
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;

    move-result-object p1

    invoke-virtual {p1, v5, v4}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->startPlayActivity(II)V

    goto/16 :goto_247

    .line 368
    :cond_1c6
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$000(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v2}, Landroid/widget/Button;->getId()I

    move-result v2

    if-ne p1, v2, :cond_1fb

    const-string p1, "onClick start connect bt"

    .line 369
    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object p1

    const-string v1, "\u8fde\u63a5\u84dd\u7259"

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 372
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.hozon.settings"

    const-string v1, "com.hozon.settings.system.bluetooth.BtService"

    .line 373
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "open_bluetooth_dialog"

    .line 374
    invoke-virtual {p1, v0, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 375
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Application;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_247

    .line 376
    :cond_1fb
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$200(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getId()I

    move-result v2

    if-eq p1, v2, :cond_217

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    .line 377
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$300(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getId()I

    move-result v2

    if-ne p1, v2, :cond_247

    .line 378
    :cond_217
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick cover audioSource="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-ne v0, v5, :cond_236

    .line 380
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v5, v0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->startPlayActivity(II)V

    goto :goto_247

    :cond_236
    if-ne v0, v4, :cond_240

    .line 382
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->startMedia(I)V

    goto :goto_247

    .line 384
    :cond_240
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->openMusicApp(II)V

    :cond_247
    :goto_247
    return-void
.end method
