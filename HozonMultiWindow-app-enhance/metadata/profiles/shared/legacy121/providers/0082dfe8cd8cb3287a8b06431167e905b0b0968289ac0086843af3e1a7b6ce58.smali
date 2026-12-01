.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;
.super Ljava/lang/Object;
.source "SourceCard.java"


# static fields
.field private static final ACTIONS_KNOWN:I = 0x8000000

.field private static final DESCRIPTION_APPLIED:I = 0x8000

.field private static final DRAGGING:I = 0x100000

.field private static final DRAGGING_KNOWN:I = 0x80000

.field private static final DURATION_KNOWN:I = 0x4000000

.field private static final DURATION_TEXT_APPLIED:I = 0x40000000

.field private static final ICON_APPLIED:I = 0x4000

.field private static final ICON_KNOWN:I = 0x1000

.field private static final ICON_PRESENT:I = 0x2000

.field private static final NEXT_ENABLED:I = 0x800

.field private static final PLAYING:I = 0x80

.field private static final PLAYING_KNOWN:I = 0x40

.field private static final PLAY_APPLIED:I = 0x100

.field private static final PLAY_ENABLED:I = 0x200

.field private static final POSITION_KNOWN:I = 0x10000000

.field private static final PREVIOUS_ENABLED:I = 0x400

.field private static final PROGRESS_APPLIED:I = 0x40000

.field private static final PROGRESS_KNOWN:I = 0x10000

.field private static final PROGRESS_TEXT_APPLIED:I = 0x20000000

.field private static final PROGRESS_VISIBLE:I = 0x20000

.field private static final SEEK_ENABLED:I = 0x1000000

.field private static final SEEK_ENABLED_APPLIED:I = 0x2000000

.field private static final SEEK_ENABLED_KNOWN:I = 0x800000

.field private static final SEEK_MAX_APPLIED:I = 0x200000

.field private static final SEEK_PROGRESS_APPLIED:I = 0x400000

.field private static final STEP_MASK:I = 0x3f


# instance fields
.field private final diagnosticLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

.field private final holder:Ljava/lang/Object;

.field final root:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->lane()Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->diagnosticLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    .line 30
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->holder:Ljava/lang/Object;

    .line 31
    const-string v0, "mDockCardItemMediaBinding"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 32
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "getRoot"

    invoke-static {p1, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    .line 33
    const-string v11, "rl_music_progress"

    const-string v12, "seek_bar"

    const-string v1, "rl_small_content"

    const-string v2, "tv_music_title"

    const-string v3, "tv_music_subtitle"

    const-string v4, "iv_small_cover"

    const-string v5, "dock_card_cl_play_panel"

    const-string v6, "dock_card_btn_play_pause"

    const-string v7, "dock_card_btn_previous"

    const-string v8, "dock_card_btn_next"

    const-string v9, "dock_card_media_empty"

    const-string v10, "lyric_view"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object p1

    :goto_3c
    const/16 v1, 0xc

    if-ge v0, v1, :cond_48

    aget-object v1, p1, v0

    .line 35
    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    .line 33
    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    .line 36
    :cond_48
    return-void
.end method

.method private static bounded(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 3

    .line 197
    const/16 v0, 0x800

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static clock(J)Ljava/lang/String;
    .registers 7

    .line 198
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v1, 0x3c

    div-long v3, p0, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rem-long/2addr p0, v1

    const-wide/16 v1, 0xa

    cmp-long v1, p0, v1

    if-gez v1, :cond_26

    const-string v1, "0"

    goto :goto_28

    :cond_26
    const-string v1, ""

    :goto_28
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private enabled(Ljava/lang/String;Z)V
    .registers 3

    .line 45
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method private netaButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 8

    .line 174
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 175
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/MusicHostAccess;->drawableName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p2, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 176
    if-eqz p4, :cond_24

    if-eqz p2, :cond_24

    const/4 v0, 0x1

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    :goto_25
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p4, :cond_2f

    if-eqz p2, :cond_2f

    const/high16 p4, 0x3f800000    # 1.0f

    goto :goto_32

    :cond_2f
    const p4, 0x3ecccccd    # 0.4f

    :goto_32
    invoke-virtual {p1, p4}, Landroid/view/View;->setAlpha(F)V

    .line 177
    if-eqz p2, :cond_3a

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 178
    :cond_3a
    invoke-virtual {p1, p3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 179
    return-void
.end method

.method private required(Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 38
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 39
    if-nez v0, :cond_1a

    const/4 v0, 0x0

    goto :goto_20

    :cond_1a
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 40
    :goto_20
    if-eqz v0, :cond_23

    .line 41
    return-object v0

    .line 40
    :cond_23
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing source-card anchor: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private text(Ljava/lang/String;Ljava/lang/CharSequence;)V
    .registers 3

    .line 44
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-nez p2, :cond_a

    const-string p2, ""

    :cond_a
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private visible(Ljava/lang/String;Z)V
    .registers 3

    .line 43
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    if-eqz p2, :cond_8

    const/4 p2, 0x0

    goto :goto_a

    :cond_8
    const/16 p2, 0x8

    :goto_a
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method clear()V
    .registers 8

    .line 48
    const-string v0, "lyric_view"

    :try_start_2
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->holder:Ljava/lang/Object;

    const-string v2, "loadingAnim"

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 49
    instance-of v2, v1, Landroid/animation/Animator;

    if-eqz v2, :cond_13

    check-cast v1, Landroid/animation/Animator;

    invoke-virtual {v1}, Landroid/animation/Animator;->cancel()V

    .line 50
    :cond_13
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 51
    const-string v2, "setTextList"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/util/List;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v6

    filled-new-array {v4, v6}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_36
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_36} :catch_a5

    .line 52
    nop

    .line 53
    const-string v1, "tv_music_title"

    const-string v2, ""

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "tv_music_subtitle"

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "tv_progress"

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "tv_duration"

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 54
    const-string v1, "iv_small_cover"

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 55
    const-string v1, "seek_bar"

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setProgress(I)V

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 56
    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v0, "lyric_progress_bar"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v0, "dock_card_media_cover"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 57
    const-string v0, "rl_music_progress"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v0, "rl_small_content"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 58
    const-string v0, "dock_card_btn_play_pause"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    const-string v1, "dock_card_btn_previous"

    invoke-direct {p0, v1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    const-string v1, "dock_card_btn_next"

    invoke-direct {p0, v1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 59
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setRotation(F)V

    .line 60
    const-string v0, "dock_card_btn_loop"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v0, "dock_card_btn_list"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v0, "dock_card_btn_lyric"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 61
    return-void

    .line 52
    :catch_a5
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot clear host lyric UI"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method external(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJI)V
    .registers 44

    .line 74
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    const-string v3, "dock_card_btn_next"

    const-string v4, "dock_card_btn_previous"

    const-string v5, "tv_music_subtitle"

    const-string v6, "tv_music_title"

    const-string v7, "dock_card_btn_play_pause"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v12

    .line 75
    nop

    .line 76
    nop

    .line 77
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->diagnosticLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/4 v10, 0x6

    const-wide/16 v15, -0x1

    const-wide/16 v17, -0x1

    const-wide/16 v19, 0x0

    move-object/from16 v14, p3

    move-object/from16 v11, p5

    move-object/from16 v9, p6

    move-wide/from16 v23, p7

    move-wide/from16 v25, p9

    move-wide/from16 v27, p11

    move/from16 v29, p13

    invoke-static/range {v8 .. v29}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJI)V

    .line 80
    const/4 v10, 0x0

    :try_start_35
    const-string v11, "dock_card_media_empty"

    invoke-direct {v1, v11, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V
    :try_end_3a
    .catchall {:try_start_35 .. :try_end_3a} :catchall_329

    .line 81
    const/4 v11, 0x1

    :try_start_3b
    const-string v14, "dock_card_media_cover"

    invoke-direct {v1, v14, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_323

    .line 82
    const/4 v14, 0x2

    :try_start_41
    const-string v15, "lyric_view"

    invoke-direct {v1, v15, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 83
    const/4 v14, 0x3

    const-string v15, "lyric_progress_bar"

    invoke-direct {v1, v15, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V
    :try_end_4c
    .catchall {:try_start_41 .. :try_end_4c} :catchall_31f

    .line 84
    const/4 v15, 0x4

    :try_start_4d
    const-string v8, "dock_card_btn_lyric"

    invoke-direct {v1, v8, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V
    :try_end_52
    .catchall {:try_start_4d .. :try_end_52} :catchall_31b

    .line 85
    const/4 v8, 0x5

    :try_start_53
    const-string v9, "rl_small_content"

    invoke-direct {v1, v9, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 86
    const/4 v8, 0x6

    const-string v9, "dock_card_cl_play_panel"

    invoke-direct {v1, v9, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 87
    const/4 v8, 0x7

    invoke-direct {v1, v6, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 88
    const/16 v8, 0x8

    invoke-direct {v1, v5, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 89
    const/16 v8, 0x9

    const-string v9, "dock_card_btn_loop"

    invoke-direct {v1, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 90
    const/16 v8, 0xa

    const-string v9, "dock_card_btn_list"

    invoke-direct {v1, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 91
    const/16 v8, 0xb

    invoke-direct {v1, v7, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 92
    const/16 v8, 0xc

    invoke-direct {v1, v4, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 93
    const/16 v8, 0xd

    invoke-direct {v1, v3, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V
    :try_end_84
    .catchall {:try_start_53 .. :try_end_84} :catchall_317

    .line 94
    if-nez v2, :cond_88

    const/4 v9, 0x0

    goto :goto_90

    :cond_88
    const/16 v9, 0xe

    :try_start_8a
    const-string v15, "android.media.metadata.TITLE"

    invoke-virtual {v2, v15}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v9
    :try_end_90
    .catchall {:try_start_8a .. :try_end_90} :catchall_313

    .line 95
    :goto_90
    nop

    .line 96
    if-nez v2, :cond_95

    const/4 v8, 0x0

    goto :goto_9d

    :cond_95
    const/16 v15, 0xf

    :try_start_97
    const-string v8, "android.media.metadata.ARTIST"

    invoke-virtual {v2, v8}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v8

    .line 97
    :goto_9d
    nop

    .line 98
    const/16 v15, 0x10

    if-eqz v9, :cond_ae

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v18

    if-nez v18, :cond_a9

    goto :goto_ae

    :cond_a9
    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->bounded(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    goto :goto_b0

    :cond_ae
    :goto_ae
    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    :goto_b0
    invoke-direct {v1, v6, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V
    :try_end_b3
    .catchall {:try_start_97 .. :try_end_b3} :catchall_31b

    .line 99
    nop

    .line 100
    const/16 v6, 0x11

    const-string v9, ""

    if-nez v8, :cond_bc

    move-object v8, v9

    goto :goto_c0

    :cond_bc
    :try_start_bc
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->bounded(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    :goto_c0
    invoke-direct {v1, v5, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V
    :try_end_c3
    .catchall {:try_start_bc .. :try_end_c3} :catchall_30f

    .line 101
    nop

    .line 102
    const/16 v5, 0x12

    :try_start_c6
    const-string v6, "iv_small_cover"

    invoke-direct {v1, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;
    :try_end_ce
    .catchall {:try_start_c6 .. :try_end_ce} :catchall_30b

    .line 103
    :try_start_ce
    invoke-virtual {v6, v10}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_d1
    .catchall {:try_start_ce .. :try_end_d1} :catchall_305

    .line 104
    if-nez v2, :cond_d5

    const/4 v8, 0x0

    goto :goto_dd

    :cond_d5
    const/16 v5, 0x14

    :try_start_d7
    const-string v8, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {v2, v8}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 105
    :goto_dd
    nop

    .line 106
    const/16 v5, 0x15

    if-nez v8, :cond_ec

    if-eqz v2, :cond_ec

    .line 107
    const-string v8, "android.media.metadata.ALBUM_ART"

    invoke-virtual {v2, v8}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 108
    const/16 v5, 0x16

    .line 110
    :cond_ec
    if-nez v8, :cond_f8

    if-eqz v2, :cond_f8

    .line 111
    const-string v8, "android.media.metadata.ART"

    invoke-virtual {v2, v8}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 112
    const/16 v5, 0x17

    .line 114
    :cond_f8
    const/high16 v15, 0x400000

    if-eqz v8, :cond_106

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getAllocationByteCount()I

    move-result v10

    if-gt v10, v15, :cond_106

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_10b

    .line 115
    :cond_106
    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->bindIcon(Landroid/widget/ImageView;I)Z
    :try_end_10b
    .catchall {:try_start_d7 .. :try_end_10b} :catchall_30b

    .line 116
    :goto_10b
    nop

    .line 117
    const-wide/16 v5, 0x0

    if-nez p3, :cond_113

    move-wide/from16 v18, v5

    goto :goto_117

    :cond_113
    :try_start_113
    invoke-virtual/range {p3 .. p3}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v18
    :try_end_117
    .catchall {:try_start_113 .. :try_end_117} :catchall_301

    .line 118
    :goto_117
    nop

    .line 119
    if-eqz p3, :cond_128

    :try_start_11a
    invoke-virtual/range {p3 .. p3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0
    :try_end_11e
    .catchall {:try_start_11a .. :try_end_11e} :catchall_122

    if-ne v0, v14, :cond_128

    move v0, v11

    goto :goto_129

    .line 164
    :catchall_122
    move-exception v0

    const v10, 0x8000019

    goto/16 :goto_308

    .line 119
    :cond_128
    const/4 v0, 0x0

    .line 120
    :goto_129
    if-eqz v0, :cond_12e

    const/16 v8, 0x80

    goto :goto_12f

    :cond_12e
    const/4 v8, 0x0

    :goto_12f
    const v10, 0x800005a

    or-int/2addr v8, v10

    .line 121
    const-wide/16 v20, 0x2

    const-wide/16 v22, 0x4

    if-eqz v0, :cond_13c

    move-wide/from16 v24, v20

    goto :goto_13e

    :cond_13c
    move-wide/from16 v24, v22

    :goto_13e
    and-long v24, v18, v24

    cmp-long v10, v24, v5

    if-eqz v10, :cond_146

    move v10, v11

    goto :goto_147

    :cond_146
    const/4 v10, 0x0

    :goto_147
    :try_start_147
    invoke-direct {v1, v7, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 122
    and-int/lit8 v8, v8, -0x40

    or-int/lit8 v8, v8, 0x1b

    or-int/lit16 v8, v8, 0x100

    .line 123
    if-eqz v0, :cond_153

    goto :goto_155

    :cond_153
    move-wide/from16 v20, v22

    :goto_155
    and-long v20, v18, v20

    cmp-long v10, v20, v5

    if-eqz v10, :cond_15e

    const/16 v10, 0x200

    goto :goto_15f

    :cond_15e
    const/4 v10, 0x0

    :goto_15f
    or-int/2addr v8, v10

    .line 124
    const-wide/16 v20, 0x10

    and-long v20, v18, v20

    cmp-long v10, v20, v5

    if-eqz v10, :cond_16a

    move v14, v11

    goto :goto_16b

    :cond_16a
    const/4 v14, 0x0

    :goto_16b
    invoke-direct {v1, v4, v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V
    :try_end_16e
    .catchall {:try_start_147 .. :try_end_16e} :catchall_317

    .line 125
    and-int/lit8 v4, v8, -0x40

    or-int/lit8 v4, v4, 0x1c

    if-eqz v10, :cond_177

    const/16 v8, 0x400

    goto :goto_178

    :cond_177
    const/4 v8, 0x0

    :goto_178
    or-int/2addr v4, v8

    .line 126
    const-wide/16 v20, 0x20

    and-long v20, v18, v20

    cmp-long v8, v20, v5

    if-eqz v8, :cond_183

    move v10, v11

    goto :goto_184

    :cond_183
    const/4 v10, 0x0

    :goto_184
    :try_start_184
    invoke-direct {v1, v3, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V
    :try_end_187
    .catchall {:try_start_184 .. :try_end_187} :catchall_2fd

    .line 127
    and-int/lit8 v3, v4, -0x40

    or-int/lit8 v3, v3, 0x1d

    if-eqz v8, :cond_190

    const/16 v4, 0x800

    goto :goto_191

    :cond_190
    const/4 v4, 0x0

    :goto_191
    or-int/2addr v3, v4

    .line 128
    :try_start_192
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    if-eqz v0, :cond_19d

    const-string v8, "dock_card_button_pause_selector"

    goto :goto_19f

    :cond_19d
    const-string v8, "dock_card_button_play_selector"

    :goto_19f
    const-string v10, "drawable"

    iget-object v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    .line 129
    invoke-virtual {v14}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    .line 128
    invoke-virtual {v4, v8, v10, v14}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 130
    and-int/lit8 v3, v3, -0x40

    or-int/lit8 v3, v3, 0x1e

    or-int/lit16 v3, v3, 0x1000

    if-eqz v4, :cond_1ba

    const/16 v8, 0x2000

    goto :goto_1bb

    :cond_1ba
    const/4 v8, 0x0

    :goto_1bb
    or-int/2addr v3, v8

    .line 131
    if-eqz v4, :cond_1cb

    .line 132
    invoke-direct {v1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8, v4}, Landroid/view/View;->setBackgroundResource(I)V

    .line 133
    and-int/lit8 v3, v3, -0x40

    or-int/lit8 v3, v3, 0x1f

    or-int/lit16 v3, v3, 0x4000

    .line 135
    :cond_1cb
    invoke-direct {v1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    if-eqz v0, :cond_1d4

    const-string v0, "\u6682\u505c"

    goto :goto_1d6

    :cond_1d4
    const-string v0, "\u64ad\u653e"

    :goto_1d6
    invoke-virtual {v4, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 136
    and-int/lit8 v0, v3, -0x40

    or-int/lit8 v0, v0, 0x20

    const v3, 0x8000

    or-int/2addr v3, v0

    .line 137
    if-nez v2, :cond_1e5

    move-wide v7, v5

    goto :goto_1eb

    :cond_1e5
    const-string v0, "android.media.metadata.DURATION"

    invoke-virtual {v2, v0}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v7
    :try_end_1eb
    .catchall {:try_start_192 .. :try_end_1eb} :catchall_2f9

    .line 138
    :goto_1eb
    and-int/lit8 v0, v3, -0x40

    or-int/lit8 v0, v0, 0x21

    const/high16 v2, 0x4000000

    or-int/2addr v2, v0

    .line 139
    if-nez p3, :cond_1f6

    move-wide v3, v5

    goto :goto_1fa

    :cond_1f6
    :try_start_1f6
    invoke-virtual/range {p3 .. p3}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v3
    :try_end_1fa
    .catchall {:try_start_1f6 .. :try_end_1fa} :catchall_2f3

    .line 140
    :goto_1fa
    and-int/lit8 v0, v2, -0x40

    or-int/lit8 v0, v0, 0x22

    const/high16 v2, 0x10000000

    or-int/2addr v0, v2

    .line 141
    if-eqz p3, :cond_214

    cmp-long v2, v7, v5

    if-lez v2, :cond_214

    const-wide/32 v16, 0x7fffffff

    cmp-long v2, v7, v16

    if-gtz v2, :cond_214

    cmp-long v2, v3, v5

    if-ltz v2, :cond_214

    move v2, v11

    goto :goto_215

    :cond_214
    const/4 v2, 0x0

    .line 142
    :goto_215
    and-int/lit8 v0, v0, -0x40

    or-int/lit8 v0, v0, 0x23

    const/high16 v10, 0x10000

    or-int/2addr v0, v10

    if-eqz v2, :cond_221

    const/high16 v10, 0x20000

    goto :goto_222

    :cond_221
    const/4 v10, 0x0

    :goto_222
    or-int/2addr v10, v0

    .line 143
    :try_start_223
    const-string v0, "rl_music_progress"

    invoke-direct {v1, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 144
    and-int/lit8 v0, v10, -0x40

    or-int/lit8 v0, v0, 0x24

    const/high16 v10, 0x40000

    or-int/2addr v10, v0

    .line 145
    const-string v0, "seek_bar"

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    and-int/lit8 v10, v10, -0x40

    or-int/lit8 v10, v10, 0x25

    .line 146
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->dragging()Z

    move-result v14

    .line 147
    and-int/lit8 v10, v10, -0x40

    or-int/lit8 v10, v10, 0x26

    const/high16 v16, 0x80000

    or-int v10, v10, v16

    if-eqz v14, :cond_24c

    const/high16 v16, 0x100000

    goto :goto_24e

    :cond_24c
    const/16 v16, 0x0

    :goto_24e
    or-int v10, v10, v16

    .line 148
    if-nez v14, :cond_297

    .line 149
    if-eqz v2, :cond_256

    long-to-int v14, v7

    goto :goto_257

    :cond_256
    move v14, v11

    :goto_257
    invoke-virtual {v0, v14}, Landroid/widget/SeekBar;->setMax(I)V

    and-int/lit8 v10, v10, -0x40

    or-int/lit8 v10, v10, 0x27

    const/high16 v14, 0x200000

    or-int/2addr v10, v14

    .line 150
    if-eqz v2, :cond_26b

    move-wide/from16 v20, v5

    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v5, v5

    goto :goto_26e

    :cond_26b
    move-wide/from16 v20, v5

    const/4 v5, 0x0

    :goto_26e
    invoke-virtual {v0, v5}, Landroid/widget/SeekBar;->setProgress(I)V
    :try_end_271
    .catchall {:try_start_223 .. :try_end_271} :catchall_2ed

    .line 151
    and-int/lit8 v5, v10, -0x40

    or-int/lit8 v5, v5, 0x28

    or-int/2addr v5, v15

    .line 152
    :try_start_276
    const-string v6, "tv_progress"

    if-eqz v2, :cond_283

    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clock(J)Ljava/lang/String;

    move-result-object v3

    goto :goto_284

    :cond_283
    move-object v3, v9

    :goto_284
    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V
    :try_end_287
    .catchall {:try_start_276 .. :try_end_287} :catchall_290

    .line 153
    and-int/lit8 v3, v5, -0x40

    or-int/lit8 v3, v3, 0x29

    const/high16 v4, 0x20000000

    or-int v10, v3, v4

    goto :goto_299

    .line 164
    :catchall_290
    move-exception v0

    move/from16 v22, v5

    move-wide/from16 v17, v7

    goto/16 :goto_32e

    .line 148
    :cond_297
    move-wide/from16 v20, v5

    .line 155
    :goto_299
    if-eqz v2, :cond_2a4

    const-wide/16 v3, 0x100

    and-long v3, v18, v3

    cmp-long v3, v3, v20

    if-eqz v3, :cond_2a4

    goto :goto_2a5

    :cond_2a4
    const/4 v11, 0x0

    .line 156
    :goto_2a5
    if-eqz v11, :cond_2aa

    const/high16 v3, 0x1000000

    goto :goto_2ab

    :cond_2aa
    const/4 v3, 0x0

    :goto_2ab
    const/high16 v4, 0x800000

    or-int/2addr v3, v4

    or-int/2addr v10, v3

    .line 157
    :try_start_2af
    invoke-virtual {v0, v11}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 158
    and-int/lit8 v0, v10, -0x40

    or-int/lit8 v0, v0, 0x2a

    const/high16 v3, 0x2000000

    or-int v10, v0, v3

    .line 159
    const-string v0, "tv_duration"

    if-eqz v2, :cond_2c2

    invoke-static {v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clock(J)Ljava/lang/String;

    move-result-object v9

    :cond_2c2
    invoke-direct {v1, v0, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V
    :try_end_2c5
    .catchall {:try_start_2af .. :try_end_2c5} :catchall_2ed

    .line 160
    and-int/lit8 v0, v10, -0x40

    or-int/lit8 v0, v0, 0x2b

    const/high16 v2, 0x40000000    # 2.0f

    or-int v22, v0, v2

    .line 162
    nop

    .line 164
    move-wide/from16 v17, v7

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->diagnosticLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    .line 165
    nop

    .line 164
    const/16 v21, 0x0

    const/4 v10, 0x7

    const-wide/16 v15, -0x1

    const-wide/16 v19, 0x0

    move-object/from16 v14, p3

    move-object/from16 v11, p5

    move-object/from16 v9, p6

    move-wide/from16 v23, p7

    move-wide/from16 v25, p9

    move-wide/from16 v27, p11

    move/from16 v29, p13

    invoke-static/range {v8 .. v29}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJI)V

    .line 166
    nop

    .line 167
    return-void

    .line 164
    :catchall_2ed
    move-exception v0

    move-wide/from16 v17, v7

    move/from16 v22, v10

    goto :goto_32e

    :catchall_2f3
    move-exception v0

    move-wide/from16 v17, v7

    move/from16 v22, v2

    goto :goto_32e

    :catchall_2f9
    move-exception v0

    move/from16 v22, v3

    goto :goto_326

    :catchall_2fd
    move-exception v0

    move/from16 v22, v4

    goto :goto_326

    :catchall_301
    move-exception v0

    const/16 v10, 0x18

    goto :goto_308

    :catchall_305
    move-exception v0

    const/16 v10, 0x13

    :goto_308
    move/from16 v22, v10

    goto :goto_326

    :catchall_30b
    move-exception v0

    move/from16 v22, v5

    goto :goto_326

    :catchall_30f
    move-exception v0

    move/from16 v22, v6

    goto :goto_326

    :catchall_313
    move-exception v0

    move/from16 v22, v9

    goto :goto_326

    :catchall_317
    move-exception v0

    move/from16 v22, v8

    goto :goto_326

    :catchall_31b
    move-exception v0

    move/from16 v22, v15

    goto :goto_326

    :catchall_31f
    move-exception v0

    move/from16 v22, v14

    goto :goto_326

    :catchall_323
    move-exception v0

    move/from16 v22, v11

    :goto_326
    const-wide/16 v17, -0x1

    goto :goto_32e

    :catchall_329
    move-exception v0

    const-wide/16 v17, -0x1

    const/16 v22, 0x0

    :goto_32e
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->diagnosticLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    .line 165
    nop

    .line 164
    const/16 v21, 0x1

    const/4 v10, 0x7

    const-wide/16 v15, -0x1

    const-wide/16 v19, 0x0

    move-object/from16 v14, p3

    move-object/from16 v11, p5

    move-object/from16 v9, p6

    move-wide/from16 v23, p7

    move-wide/from16 v25, p9

    move-wide/from16 v27, p11

    move/from16 v29, p13

    invoke-static/range {v8 .. v29}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJI)V

    .line 166
    throw v0
.end method

.method is(Landroid/view/View;Ljava/lang/String;)Z
    .registers 3

    .line 196
    invoke-direct {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    if-ne p1, p2, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method isRootOrCover(Landroid/view/View;)Z
    .registers 3

    .line 169
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    if-eq p1, v0, :cond_1f

    const-string v0, "iv_small_cover"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eq p1, v0, :cond_1f

    const-string v0, "media_cover_view"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eq p1, v0, :cond_1f

    .line 170
    const-string v0, "rl_small_content"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p1, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 p1, 0x1

    .line 169
    :goto_20
    return p1
.end method

.method netaControls(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)V
    .registers 12

    .line 182
    const-string v0, "io.neta.music"

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    return-void

    .line 184
    :cond_b
    iget-boolean p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    .line 185
    const-string v0, "dock_card_btn_loop"

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v1, "dock_card_btn_list"

    invoke-direct {p0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 186
    if-nez p1, :cond_1a

    return-void

    .line 187
    :cond_1a
    iget-object p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    .line 188
    const-string v2, "one"

    const-string v3, "all"

    const/4 v4, 0x1

    if-nez p1, :cond_26

    const-string v5, "\u64ad\u653e\u6a21\u5f0f\u672a\u77e5"

    goto :goto_64

    :cond_26
    const-string v5, "off"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_31

    const-string v5, "\u987a\u5e8f\u64ad\u653e"

    goto :goto_64

    :cond_31
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "\u5217\u8868\u5faa\u73af"

    if-eqz v5, :cond_3b

    move-object v5, v6

    goto :goto_64

    .line 189
    :cond_3b
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "\u5355\u66f2\u5faa\u73af"

    if-eqz v5, :cond_45

    move-object v5, v7

    goto :goto_64

    :cond_45
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u968f\u673a\u64ad\u653e \u00b7 "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v8, p2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->repeat:I

    if-nez v8, :cond_57

    const-string v6, "\u4e0d\u5faa\u73af"

    goto :goto_5c

    :cond_57
    iget v8, p2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->repeat:I

    if-ne v8, v4, :cond_5c

    move-object v6, v7

    :cond_5c
    :goto_5c
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 190
    :goto_64
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6d

    const-string p1, "dock_card_button_single_loop"

    goto :goto_83

    :cond_6d
    const-string v2, "shuffle"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_78

    .line 191
    const-string p1, "dock_card_button_random_loop"

    goto :goto_83

    :cond_78
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_81

    const-string p1, "dock_card_button_cycle_loop"

    goto :goto_83

    :cond_81
    const-string p1, "dock_card_button_list"

    .line 192
    :goto_83
    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->canMode()Z

    move-result v2

    invoke-direct {p0, v0, p1, v5, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->netaButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 193
    iget p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    if-ne p1, v4, :cond_91

    const-string p1, "dock_card_button_collect"

    goto :goto_93

    :cond_91
    const-string p1, "dock_card_button_uncollect"

    .line 194
    :goto_93
    iget v0, p2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    if-gez v0, :cond_9a

    const-string v0, "\u6536\u85cf\u72b6\u6001\u672a\u77e5"

    goto :goto_a3

    :cond_9a
    iget v0, p2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    if-ne v0, v4, :cond_a1

    const-string v0, "\u5df2\u6536\u85cf\uff0c\u70b9\u51fb\u53d6\u6d88\u6536\u85cf"

    goto :goto_a3

    :cond_a1
    const-string v0, "\u672a\u6536\u85cf\uff0c\u70b9\u51fb\u6536\u85cf"

    :goto_a3
    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->canFavorite()Z

    move-result p2

    .line 193
    invoke-direct {p0, v1, p1, v0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->netaButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 195
    return-void
.end method

.method prepareOem()V
    .registers 6

    .line 64
    const-string v0, "dock_card_btn_play_pause"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    const-string v0, "dock_card_btn_previous"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    const-string v0, "dock_card_btn_next"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 65
    const-string v0, "dock_card_btn_loop"

    const-string v2, "dock_card_btn_list"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    :goto_19
    const/4 v3, 0x2

    if-ge v2, v3, :cond_34

    aget-object v3, v0, v2

    .line 66
    invoke-direct {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/View;->setEnabled(Z)V

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    .line 67
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 65
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    .line 69
    :cond_34
    const-string v0, "seek_bar"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 70
    return-void
.end method
