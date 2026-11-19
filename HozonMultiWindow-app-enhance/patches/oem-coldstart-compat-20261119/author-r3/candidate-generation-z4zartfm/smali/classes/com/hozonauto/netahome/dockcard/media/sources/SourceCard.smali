.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;
.super Ljava/lang/Object;
.source "SourceCard.java"


# instance fields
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

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->holder:Ljava/lang/Object;

    .line 20
    const-string v0, "mDockCardItemMediaBinding"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 21
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "getRoot"

    invoke-static {p1, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    .line 22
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

    :goto_36
    const/16 v1, 0xc

    if-ge v0, v1, :cond_42

    aget-object v1, p1, v0

    .line 24
    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    .line 22
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 25
    :cond_42
    return-void
.end method

.method private static bounded(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 3

    .line 128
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

    .line 129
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

    .line 34
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method private netaButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 8

    .line 105
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 106
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p2, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 107
    if-eqz p4, :cond_20

    if-eqz p2, :cond_20

    const/4 v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p4, :cond_2b

    if-eqz p2, :cond_2b

    const/high16 p4, 0x3f800000    # 1.0f

    goto :goto_2e

    :cond_2b
    const p4, 0x3ecccccd    # 0.4f

    :goto_2e
    invoke-virtual {p1, p4}, Landroid/view/View;->setAlpha(F)V

    .line 108
    if-eqz p2, :cond_36

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 109
    :cond_36
    invoke-virtual {p1, p3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 110
    return-void
.end method

.method private required(Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 27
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

    .line 28
    if-nez v0, :cond_1a

    const/4 v0, 0x0

    goto :goto_20

    :cond_1a
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 29
    :goto_20
    if-eqz v0, :cond_23

    .line 30
    return-object v0

    .line 29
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

    .line 33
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

    .line 32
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

    .line 37
    const-string v0, "lyric_view"

    :try_start_2
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->holder:Ljava/lang/Object;

    const-string v2, "loadingAnim"

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 38
    instance-of v2, v1, Landroid/animation/Animator;

    if-eqz v2, :cond_13

    check-cast v1, Landroid/animation/Animator;

    invoke-virtual {v1}, Landroid/animation/Animator;->cancel()V

    .line 39
    :cond_13
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 40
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

    .line 41
    nop

    .line 42
    const-string v1, "tv_music_title"

    const-string v2, ""

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "tv_music_subtitle"

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "tv_progress"

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "tv_duration"

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 43
    const-string v1, "iv_small_cover"

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 44
    const-string v1, "seek_bar"

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setProgress(I)V

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 45
    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v0, "lyric_progress_bar"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v0, "dock_card_media_cover"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 46
    const-string v0, "rl_music_progress"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v0, "rl_small_content"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 47
    const-string v0, "dock_card_btn_play_pause"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    const-string v1, "dock_card_btn_previous"

    invoke-direct {p0, v1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    const-string v1, "dock_card_btn_next"

    invoke-direct {p0, v1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 48
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setRotation(F)V

    .line 49
    const-string v0, "dock_card_btn_loop"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v0, "dock_card_btn_list"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v0, "dock_card_btn_lyric"

    invoke-direct {p0, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 50
    return-void

    .line 41
    :catch_a5
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot clear host lyric UI"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method external(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;)V
    .registers 21

    .line 61
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "dock_card_media_empty"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v3, "dock_card_media_cover"

    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 62
    const-string v3, "lyric_view"

    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v3, "lyric_progress_bar"

    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v3, "dock_card_btn_lyric"

    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 63
    const-string v3, "rl_small_content"

    const/4 v5, 0x1

    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v3, "dock_card_cl_play_panel"

    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 64
    const-string v3, "tv_music_title"

    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v6, "tv_music_subtitle"

    invoke-direct {v0, v6, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 65
    const-string v7, "dock_card_btn_loop"

    invoke-direct {v0, v7, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v7, "dock_card_btn_list"

    invoke-direct {v0, v7, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 66
    const-string v7, "dock_card_btn_play_pause"

    invoke-direct {v0, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v8, "dock_card_btn_previous"

    invoke-direct {v0, v8, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v9, "dock_card_btn_next"

    invoke-direct {v0, v9, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 67
    const/4 v10, 0x0

    if-nez v2, :cond_53

    move-object v11, v10

    goto :goto_59

    :cond_53
    const-string v11, "android.media.metadata.TITLE"

    invoke-virtual {v2, v11}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v11

    .line 68
    :goto_59
    if-nez v2, :cond_5d

    move-object v12, v10

    goto :goto_63

    :cond_5d
    const-string v12, "android.media.metadata.ARTIST"

    invoke-virtual {v2, v12}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v12

    .line 69
    :goto_63
    if-eqz v11, :cond_71

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v13

    if-nez v13, :cond_6c

    goto :goto_71

    :cond_6c
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->bounded(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    goto :goto_73

    :cond_71
    :goto_71
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    :goto_73
    invoke-direct {v0, v3, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 70
    const-string v3, ""

    if-nez v12, :cond_7c

    move-object v11, v3

    goto :goto_80

    :cond_7c
    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->bounded(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    :goto_80
    invoke-direct {v0, v6, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 71
    const-string v6, "iv_small_cover"

    invoke-direct {v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    invoke-virtual {v6, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 72
    if-nez v2, :cond_91

    goto :goto_97

    :cond_91
    const-string v10, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {v2, v10}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 73
    :goto_97
    if-nez v10, :cond_a1

    if-eqz v2, :cond_a1

    const-string v10, "android.media.metadata.ALBUM_ART"

    invoke-virtual {v2, v10}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 74
    :cond_a1
    if-nez v10, :cond_ab

    if-eqz v2, :cond_ab

    const-string v10, "android.media.metadata.ART"

    invoke-virtual {v2, v10}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 75
    :cond_ab
    if-eqz v10, :cond_b9

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getAllocationByteCount()I

    move-result v11

    const/high16 v12, 0x400000

    if-gt v11, v12, :cond_b9

    invoke-virtual {v6, v10}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_be

    .line 76
    :cond_b9
    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v6, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->bindIcon(Landroid/widget/ImageView;I)Z

    .line 77
    :goto_be
    const-wide/16 v10, 0x0

    if-nez p3, :cond_c4

    move-wide v12, v10

    goto :goto_c8

    :cond_c4
    invoke-virtual/range {p3 .. p3}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v12

    .line 78
    :goto_c8
    if-eqz p3, :cond_d3

    invoke-virtual/range {p3 .. p3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    const/4 v6, 0x3

    if-ne v1, v6, :cond_d3

    move v1, v5

    goto :goto_d4

    :cond_d3
    move v1, v4

    .line 79
    :goto_d4
    if-eqz v1, :cond_d9

    const-wide/16 v14, 0x2

    goto :goto_db

    :cond_d9
    const-wide/16 v14, 0x4

    :goto_db
    and-long/2addr v14, v12

    cmp-long v6, v14, v10

    if-eqz v6, :cond_e2

    move v6, v5

    goto :goto_e3

    :cond_e2
    move v6, v4

    :goto_e3
    invoke-direct {v0, v7, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 80
    const-wide/16 v14, 0x10

    and-long/2addr v14, v12

    cmp-long v6, v14, v10

    if-eqz v6, :cond_ef

    move v6, v5

    goto :goto_f0

    :cond_ef
    move v6, v4

    :goto_f0
    invoke-direct {v0, v8, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 81
    const-wide/16 v14, 0x20

    and-long/2addr v14, v12

    cmp-long v6, v14, v10

    if-eqz v6, :cond_fc

    move v6, v5

    goto :goto_fd

    :cond_fc
    move v6, v4

    :goto_fd
    invoke-direct {v0, v9, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 82
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    if-eqz v1, :cond_10b

    const-string v8, "dock_card_button_pause_selector"

    goto :goto_10d

    :cond_10b
    const-string v8, "dock_card_button_play_selector"

    :goto_10d
    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    .line 83
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    .line 82
    const-string v14, "drawable"

    invoke-virtual {v6, v8, v14, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 84
    if-eqz v6, :cond_126

    invoke-direct {v0, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8, v6}, Landroid/view/View;->setBackgroundResource(I)V

    .line 85
    :cond_126
    invoke-direct {v0, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    if-eqz v1, :cond_12f

    const-string v1, "\u6682\u505c"

    goto :goto_131

    :cond_12f
    const-string v1, "\u64ad\u653e"

    :goto_131
    invoke-virtual {v6, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 86
    if-nez v2, :cond_138

    move-wide v1, v10

    goto :goto_13e

    :cond_138
    const-string v1, "android.media.metadata.DURATION"

    invoke-virtual {v2, v1}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 87
    :goto_13e
    if-nez p3, :cond_142

    move-wide v6, v10

    goto :goto_146

    :cond_142
    invoke-virtual/range {p3 .. p3}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v6

    .line 88
    :goto_146
    if-eqz p3, :cond_159

    cmp-long v8, v1, v10

    if-lez v8, :cond_159

    const-wide/32 v8, 0x7fffffff

    cmp-long v8, v1, v8

    if-gtz v8, :cond_159

    cmp-long v8, v6, v10

    if-ltz v8, :cond_159

    move v8, v5

    goto :goto_15a

    :cond_159
    move v8, v4

    .line 89
    :goto_15a
    const-string v9, "rl_music_progress"

    invoke-direct {v0, v9, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 90
    const-string v9, "seek_bar"

    invoke-direct {v0, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/SeekBar;

    .line 91
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->dragging()Z

    move-result v14

    if-nez v14, :cond_192

    .line 92
    if-eqz v8, :cond_171

    long-to-int v14, v1

    goto :goto_172

    :cond_171
    move v14, v5

    :goto_172
    invoke-virtual {v9, v14}, Landroid/widget/SeekBar;->setMax(I)V

    if-eqz v8, :cond_17d

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v14

    long-to-int v14, v14

    goto :goto_17e

    :cond_17d
    move v14, v4

    :goto_17e
    invoke-virtual {v9, v14}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 93
    if-eqz v8, :cond_18c

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clock(J)Ljava/lang/String;

    move-result-object v6

    goto :goto_18d

    :cond_18c
    move-object v6, v3

    :goto_18d
    const-string v7, "tv_progress"

    invoke-direct {v0, v7, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 95
    :cond_192
    if-eqz v8, :cond_19c

    const-wide/16 v6, 0x100

    and-long/2addr v6, v12

    cmp-long v6, v6, v10

    if-eqz v6, :cond_19c

    move v4, v5

    :cond_19c
    invoke-virtual {v9, v4}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 96
    if-eqz v8, :cond_1a5

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clock(J)Ljava/lang/String;

    move-result-object v3

    :cond_1a5
    const-string v1, "tv_duration"

    invoke-direct {v0, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 98
    return-void
.end method

.method is(Landroid/view/View;Ljava/lang/String;)Z
    .registers 3

    .line 127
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

    .line 100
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

    .line 101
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

    .line 100
    :goto_20
    return p1
.end method

.method netaControls(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)V
    .registers 12

    .line 113
    const-string v0, "io.neta.music"

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    return-void

    .line 115
    :cond_b
    iget-boolean p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    .line 116
    const-string v0, "dock_card_btn_loop"

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v1, "dock_card_btn_list"

    invoke-direct {p0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 117
    if-nez p1, :cond_1a

    return-void

    .line 118
    :cond_1a
    iget-object p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    .line 119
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

    .line 120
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

    .line 121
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

    .line 122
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

    .line 123
    :goto_83
    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->canMode()Z

    move-result v2

    invoke-direct {p0, v0, p1, v5, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->netaButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 124
    iget p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    if-ne p1, v4, :cond_91

    const-string p1, "dock_card_button_collect"

    goto :goto_93

    :cond_91
    const-string p1, "dock_card_button_uncollect"

    .line 125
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

    .line 124
    invoke-direct {p0, v1, p1, v0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->netaButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 126
    return-void
.end method

.method prepareOem()V
    .registers 6

    .line 53
    const-string v0, "dock_card_btn_play_pause"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    const-string v0, "dock_card_btn_previous"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    const-string v0, "dock_card_btn_next"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 54
    const-string v0, "dock_card_btn_loop"

    const-string v2, "dock_card_btn_list"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    :goto_19
    const/4 v3, 0x2

    if-ge v2, v3, :cond_34

    aget-object v3, v0, v2

    .line 55
    invoke-direct {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/View;->setEnabled(Z)V

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    .line 56
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 54
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    .line 58
    :cond_34
    const-string v0, "seek_bar"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 59
    return-void
.end method
