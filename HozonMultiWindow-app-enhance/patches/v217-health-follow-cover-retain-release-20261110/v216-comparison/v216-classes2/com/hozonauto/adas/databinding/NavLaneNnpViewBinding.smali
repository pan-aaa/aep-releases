.class public final Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;
.super Ljava/lang/Object;
.source "NavLaneNnpViewBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final adasFault:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final ivNnpSelfCalibration:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final nnpIcon:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final nnpSelfCalibrationView:Landroidx/constraintlayout/widget/ConstraintLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final progressNnpSelfCalibration:Lcom/hozonauto/adas/view/CircleProgressBar;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroid/view/View;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/hozonauto/adas/view/CircleProgressBar;)V
    .registers 7
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Landroidx/constraintlayout/widget/ConstraintLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Lcom/hozonauto/adas/view/CircleProgressBar;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->rootView:Landroid/view/View;

    .line 41
    iput-object p2, p0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->adasFault:Landroid/widget/ImageView;

    .line 42
    iput-object p3, p0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->ivNnpSelfCalibration:Landroid/widget/ImageView;

    .line 43
    iput-object p4, p0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->nnpIcon:Landroid/widget/ImageView;

    .line 44
    iput-object p5, p0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->nnpSelfCalibrationView:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 45
    iput-object p6, p0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->progressNnpSelfCalibration:Lcom/hozonauto/adas/view/CircleProgressBar;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;
    .registers 9
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 70
    sget v0, Lcom/hozonauto/adas/R$id;->adas_fault:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/ImageView;

    if-eqz v3, :cond_4b

    .line 75
    sget v0, Lcom/hozonauto/adas/R$id;->iv_nnp_self_calibration:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/ImageView;

    if-eqz v4, :cond_48

    .line 80
    sget v0, Lcom/hozonauto/adas/R$id;->nnp_icon:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/ImageView;

    if-eqz v5, :cond_45

    .line 85
    sget v0, Lcom/hozonauto/adas/R$id;->nnp_self_calibration_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v6, :cond_42

    .line 90
    sget v0, Lcom/hozonauto/adas/R$id;->progress_nnp_self_calibration:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/hozonauto/adas/view/CircleProgressBar;

    if-eqz v7, :cond_3f

    .line 95
    new-instance v0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;-><init>(Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/hozonauto/adas/view/CircleProgressBar;)V

    return-object v0

    :cond_3f
    const-string p0, "progressNnpSelfCalibration"

    goto :goto_4d

    :cond_42
    const-string p0, "nnpSelfCalibrationView"

    goto :goto_4d

    :cond_45
    const-string p0, "nnpIcon"

    goto :goto_4d

    :cond_48
    const-string p0, "ivNnpSelfCalibration"

    goto :goto_4d

    :cond_4b
    const-string p0, "adasFault"

    .line 98
    :goto_4d
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->rootView:Landroid/view/View;

    return-object v0
.end method
