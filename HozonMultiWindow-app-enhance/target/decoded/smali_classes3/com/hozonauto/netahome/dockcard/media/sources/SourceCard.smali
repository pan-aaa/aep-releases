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

    .line 101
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

    .line 102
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

    .line 57
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "dock_card_media_empty"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v3, "dock_card_media_cover"

    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 58
    const-string v3, "lyric_view"

    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v3, "lyric_progress_bar"

    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v3, "dock_card_btn_lyric"

    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 59
    const-string v3, "rl_small_content"

    const/4 v5, 0x1

    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v3, "dock_card_cl_play_panel"

    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 60
    const-string v3, "tv_music_title"

    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v6, "tv_music_subtitle"

    invoke-direct {v0, v6, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 61
    const-string v7, "dock_card_btn_loop"

    invoke-direct {v0, v7, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v7, "dock_card_btn_list"

    invoke-direct {v0, v7, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 62
    const-string v7, "dock_card_btn_play_pause"

    invoke-direct {v0, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v8, "dock_card_btn_previous"

    invoke-direct {v0, v8, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    const-string v9, "dock_card_btn_next"

    invoke-direct {v0, v9, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 63
    const/4 v10, 0x0

    if-nez v2, :cond_53

    move-object v11, v10

    goto :goto_59

    :cond_53
    const-string v11, "android.media.metadata.TITLE"

    invoke-virtual {v2, v11}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v11

    .line 64
    :goto_59
    if-nez v2, :cond_5d

    move-object v12, v10

    goto :goto_63

    :cond_5d
    const-string v12, "android.media.metadata.ARTIST"

    invoke-virtual {v2, v12}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v12

    .line 65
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

    .line 66
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v12, :cond_89

    invoke-interface {v12}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-nez v11, :cond_84

    goto :goto_89

    :cond_84
    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->bounded(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    goto :goto_8b

    :cond_89
    :goto_89
    move-object/from16 v11, p4

    :goto_8b
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v11, " \u00b7 "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 67
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->cardHint(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 66
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->bounded(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-direct {v0, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 68
    const-string v3, "iv_small_cover"

    invoke-direct {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 69
    if-nez v2, :cond_b6

    goto :goto_bc

    :cond_b6
    const-string v6, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {v2, v6}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 70
    :goto_bc
    if-nez v10, :cond_c6

    if-eqz v2, :cond_c6

    const-string v6, "android.media.metadata.ALBUM_ART"

    invoke-virtual {v2, v6}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 71
    :cond_c6
    if-nez v10, :cond_d0

    if-eqz v2, :cond_d0

    const-string v6, "android.media.metadata.ART"

    invoke-virtual {v2, v6}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 72
    :cond_d0
    if-eqz v10, :cond_de

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getAllocationByteCount()I

    move-result v6

    const/high16 v11, 0x400000

    if-gt v6, v11, :cond_de

    invoke-virtual {v3, v10}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_e3

    .line 73
    :cond_de
    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->bindIcon(Landroid/widget/ImageView;I)Z

    .line 74
    :goto_e3
    const-wide/16 v10, 0x0

    if-nez p3, :cond_e9

    move-wide v12, v10

    goto :goto_ed

    :cond_e9
    invoke-virtual/range {p3 .. p3}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v12

    .line 75
    :goto_ed
    if-eqz p3, :cond_f8

    invoke-virtual/range {p3 .. p3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    const/4 v3, 0x3

    if-ne v1, v3, :cond_f8

    move v1, v5

    goto :goto_f9

    :cond_f8
    move v1, v4

    .line 76
    :goto_f9
    if-eqz v1, :cond_fe

    const-wide/16 v14, 0x2

    goto :goto_100

    :cond_fe
    const-wide/16 v14, 0x4

    :goto_100
    and-long/2addr v14, v12

    cmp-long v3, v14, v10

    if-eqz v3, :cond_107

    move v3, v5

    goto :goto_108

    :cond_107
    move v3, v4

    :goto_108
    invoke-direct {v0, v7, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 77
    const-wide/16 v14, 0x10

    and-long/2addr v14, v12

    cmp-long v3, v14, v10

    if-eqz v3, :cond_114

    move v3, v5

    goto :goto_115

    :cond_114
    move v3, v4

    :goto_115
    invoke-direct {v0, v8, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 78
    const-wide/16 v14, 0x20

    and-long/2addr v14, v12

    cmp-long v3, v14, v10

    if-eqz v3, :cond_121

    move v3, v5

    goto :goto_122

    :cond_121
    move v3, v4

    :goto_122
    invoke-direct {v0, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 79
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    if-eqz v1, :cond_130

    const-string v6, "dock_card_button_pause_selector"

    goto :goto_132

    :cond_130
    const-string v6, "dock_card_button_play_selector"

    :goto_132
    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    .line 80
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 79
    const-string v9, "drawable"

    invoke-virtual {v3, v6, v9, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 81
    if-eqz v3, :cond_14b

    invoke-direct {v0, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 82
    :cond_14b
    invoke-direct {v0, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    if-eqz v1, :cond_154

    const-string v1, "\u6682\u505c"

    goto :goto_156

    :cond_154
    const-string v1, "\u64ad\u653e"

    :goto_156
    invoke-virtual {v3, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 83
    if-nez v2, :cond_15d

    move-wide v1, v10

    goto :goto_163

    :cond_15d
    const-string v1, "android.media.metadata.DURATION"

    invoke-virtual {v2, v1}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 84
    :goto_163
    if-nez p3, :cond_167

    move-wide v6, v10

    goto :goto_16b

    :cond_167
    invoke-virtual/range {p3 .. p3}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v6

    .line 85
    :goto_16b
    if-eqz p3, :cond_17e

    cmp-long v3, v1, v10

    if-lez v3, :cond_17e

    const-wide/32 v8, 0x7fffffff

    cmp-long v3, v1, v8

    if-gtz v3, :cond_17e

    cmp-long v3, v6, v10

    if-ltz v3, :cond_17e

    move v3, v5

    goto :goto_17f

    :cond_17e
    move v3, v4

    .line 86
    :goto_17f
    const-string v8, "rl_music_progress"

    invoke-direct {v0, v8, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->visible(Ljava/lang/String;Z)V

    .line 87
    const-string v8, "seek_bar"

    invoke-direct {v0, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/SeekBar;

    .line 88
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->dragging()Z

    move-result v9

    const-string v14, ""

    if-nez v9, :cond_1b9

    .line 89
    if-eqz v3, :cond_198

    long-to-int v9, v1

    goto :goto_199

    :cond_198
    move v9, v5

    :goto_199
    invoke-virtual {v8, v9}, Landroid/widget/SeekBar;->setMax(I)V

    if-eqz v3, :cond_1a4

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    goto :goto_1a5

    :cond_1a4
    const/4 v4, 0x0

    :goto_1a5
    invoke-virtual {v8, v4}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 90
    if-eqz v3, :cond_1b3

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clock(J)Ljava/lang/String;

    move-result-object v4

    goto :goto_1b4

    :cond_1b3
    move-object v4, v14

    :goto_1b4
    const-string v5, "tv_progress"

    invoke-direct {v0, v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 92
    :cond_1b9
    if-eqz v3, :cond_1c4

    const-wide/16 v4, 0x100

    and-long/2addr v4, v12

    cmp-long v4, v4, v10

    if-eqz v4, :cond_1c4

    const/4 v4, 0x1

    goto :goto_1c5

    :cond_1c4
    const/4 v4, 0x0

    :goto_1c5
    invoke-virtual {v8, v4}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 93
    if-eqz v3, :cond_1ce

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clock(J)Ljava/lang/String;

    move-result-object v14

    :cond_1ce
    const-string v1, "tv_duration"

    invoke-direct {v0, v1, v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->text(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 95
    return-void
.end method

.method is(Landroid/view/View;Ljava/lang/String;)Z
    .registers 3

    .line 100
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

    .line 97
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

    .line 98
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

    .line 97
    :goto_20
    return p1
.end method

.method prepareOem()V
    .registers 3

    .line 53
    const-string v0, "dock_card_btn_play_pause"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    const-string v0, "dock_card_btn_previous"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    const-string v0, "dock_card_btn_next"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 54
    const-string v0, "seek_bar"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->enabled(Ljava/lang/String;Z)V

    .line 55
    return-void
.end method
