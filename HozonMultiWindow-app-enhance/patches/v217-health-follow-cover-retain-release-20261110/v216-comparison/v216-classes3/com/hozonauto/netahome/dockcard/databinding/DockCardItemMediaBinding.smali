.class public final Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
.super Ljava/lang/Object;
.source "DockCardItemMediaBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final dockCardClPlayPanel:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final dockCardClTypeExpand:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final dockCardMediaCover:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final dockCardMediaEmpty:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final guideLineSmallContent:Landroidx/constraintlayout/widget/Guideline;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final rlMusicProgress:Landroid/widget/RelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final rlSmallContent:Landroid/widget/RelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Lcom/hozonauto/commonbase/widget/HzConstraintLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seekBar:Lcom/hozonauto/commonbase/widget/HzSeekBar;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tvDuration:Lcom/hozonauto/commonbase/widget/HzTextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tvProgress:Lcom/hozonauto/commonbase/widget/HzTextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/hozonauto/commonbase/widget/HzConstraintLayout;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;Landroidx/constraintlayout/widget/Guideline;Lcom/hozonauto/commonbase/widget/HzCircleImageView;Landroid/widget/RelativeLayout;Landroid/widget/RelativeLayout;Lcom/hozonauto/commonbase/widget/HzSeekBar;Lcom/hozonauto/commonbase/widget/HzTextView;Lcom/hozonauto/commonbase/widget/HzTextView;Lcom/hozonauto/commonbase/widget/HzTextView;Lcom/hozonauto/commonbase/widget/HzTextView;)V
    .registers 16
    .param p1    # Lcom/hozonauto/commonbase/widget/HzConstraintLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/hozonauto/commonbase/widget/HzButton;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p7    # Landroidx/constraintlayout/widget/Guideline;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p8    # Lcom/hozonauto/commonbase/widget/HzCircleImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p9    # Landroid/widget/RelativeLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p10    # Landroid/widget/RelativeLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p11    # Lcom/hozonauto/commonbase/widget/HzSeekBar;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p12    # Lcom/hozonauto/commonbase/widget/HzTextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p13    # Lcom/hozonauto/commonbase/widget/HzTextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p14    # Lcom/hozonauto/commonbase/widget/HzTextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p15    # Lcom/hozonauto/commonbase/widget/HzTextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rootView:Lcom/hozonauto/commonbase/widget/HzConstraintLayout;

    .line 80
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    .line 81
    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardClPlayPanel:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    .line 82
    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardClTypeExpand:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    .line 83
    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardMediaCover:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    .line 84
    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardMediaEmpty:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    .line 85
    iput-object p7, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->guideLineSmallContent:Landroidx/constraintlayout/widget/Guideline;

    .line 86
    iput-object p8, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    .line 87
    iput-object p9, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlMusicProgress:Landroid/widget/RelativeLayout;

    .line 88
    iput-object p10, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlSmallContent:Landroid/widget/RelativeLayout;

    .line 89
    iput-object p11, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->seekBar:Lcom/hozonauto/commonbase/widget/HzSeekBar;

    .line 90
    iput-object p12, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvDuration:Lcom/hozonauto/commonbase/widget/HzTextView;

    .line 91
    iput-object p13, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    .line 92
    iput-object p14, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    .line 93
    iput-object p15, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvProgress:Lcom/hozonauto/commonbase/widget/HzTextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
    .registers 19
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    move-object/from16 v0, p0

    .line 123
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_btn_lyric:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/hozonauto/commonbase/widget/HzButton;

    if-eqz v4, :cond_d3

    .line 128
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_cl_play_panel:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_d0

    .line 133
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    move-result-object v5

    .line 134
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_cl_type_expand:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_cd

    .line 139
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    move-result-object v6

    .line 140
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_media_cover:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_ca

    .line 145
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    move-result-object v7

    .line 146
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_media_empty:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_c7

    .line 151
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    move-result-object v8

    .line 152
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->guide_line_small_content:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroidx/constraintlayout/widget/Guideline;

    if-eqz v9, :cond_c4

    .line 157
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->iv_small_cover:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    if-eqz v10, :cond_c1

    .line 162
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->rl_music_progress:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Landroid/widget/RelativeLayout;

    if-eqz v11, :cond_be

    .line 167
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->rl_small_content:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Landroid/widget/RelativeLayout;

    if-eqz v12, :cond_bb

    .line 172
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->seek_bar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Lcom/hozonauto/commonbase/widget/HzSeekBar;

    if-eqz v13, :cond_b8

    .line 177
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->tv_duration:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/hozonauto/commonbase/widget/HzTextView;

    if-eqz v14, :cond_b5

    .line 182
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->tv_music_subtitle:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Lcom/hozonauto/commonbase/widget/HzTextView;

    if-eqz v15, :cond_b2

    .line 187
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->tv_music_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Lcom/hozonauto/commonbase/widget/HzTextView;

    if-eqz v16, :cond_af

    .line 192
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->tv_progress:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Lcom/hozonauto/commonbase/widget/HzTextView;

    if-eqz v17, :cond_ac

    .line 197
    new-instance v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    move-object v3, v0

    check-cast v3, Lcom/hozonauto/commonbase/widget/HzConstraintLayout;

    move-object v2, v1

    invoke-direct/range {v2 .. v17}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;-><init>(Lcom/hozonauto/commonbase/widget/HzConstraintLayout;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;Landroidx/constraintlayout/widget/Guideline;Lcom/hozonauto/commonbase/widget/HzCircleImageView;Landroid/widget/RelativeLayout;Landroid/widget/RelativeLayout;Lcom/hozonauto/commonbase/widget/HzSeekBar;Lcom/hozonauto/commonbase/widget/HzTextView;Lcom/hozonauto/commonbase/widget/HzTextView;Lcom/hozonauto/commonbase/widget/HzTextView;Lcom/hozonauto/commonbase/widget/HzTextView;)V

    return-object v1

    :cond_ac
    const-string v0, "tvProgress"

    goto :goto_d5

    :cond_af
    const-string v0, "tvMusicTitle"

    goto :goto_d5

    :cond_b2
    const-string v0, "tvMusicSubtitle"

    goto :goto_d5

    :cond_b5
    const-string v0, "tvDuration"

    goto :goto_d5

    :cond_b8
    const-string v0, "seekBar"

    goto :goto_d5

    :cond_bb
    const-string v0, "rlSmallContent"

    goto :goto_d5

    :cond_be
    const-string v0, "rlMusicProgress"

    goto :goto_d5

    :cond_c1
    const-string v0, "ivSmallCover"

    goto :goto_d5

    :cond_c4
    const-string v0, "guideLineSmallContent"

    goto :goto_d5

    :cond_c7
    const-string v0, "dockCardMediaEmpty"

    goto :goto_d5

    :cond_ca
    const-string v0, "dockCardMediaCover"

    goto :goto_d5

    :cond_cd
    const-string v0, "dockCardClTypeExpand"

    goto :goto_d5

    :cond_d0
    const-string v0, "dockCardClPlayPanel"

    goto :goto_d5

    :cond_d3
    const-string v0, "dockCardBtnLyric"

    .line 202
    :goto_d5
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 22
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->getRoot()Lcom/hozonauto/commonbase/widget/HzConstraintLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Lcom/hozonauto/commonbase/widget/HzConstraintLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 99
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rootView:Lcom/hozonauto/commonbase/widget/HzConstraintLayout;

    return-object v0
.end method
