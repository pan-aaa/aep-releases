.class public final Lcom/hozonauto/adas/databinding/NavLaneBinding;
.super Ljava/lang/Object;
.source "NavLaneBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final accDistance:Lcom/hozonauto/adas/view/AccDistanceCardView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final adasAlarm:Lcom/hozonauto/adas/view/AlarmView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final adasSpeed:Lcom/hozonauto/adas/view/AdasSpeedView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final adasTsrLight:Lcom/hozonauto/adas/view/TsrTrafficLightView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final laneAcc:Lcom/hozonauto/adas/view/AdasAccView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final laneCcs:Lcom/hozonauto/adas/view/AdasCcsView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final laneLeftDiv:Landroid/widget/LinearLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final laneNnp:Lcom/hozonauto/adas/view/AdasNnpView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final laneSpeed:Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroid/view/View;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/view/View;Lcom/hozonauto/adas/view/AccDistanceCardView;Lcom/hozonauto/adas/view/AlarmView;Lcom/hozonauto/adas/view/AdasSpeedView;Lcom/hozonauto/adas/view/TsrTrafficLightView;Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/view/AdasCcsView;Landroid/widget/LinearLayout;Lcom/hozonauto/adas/view/AdasNnpView;Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;)V
    .registers 11
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/hozonauto/adas/view/AccDistanceCardView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/hozonauto/adas/view/AlarmView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/hozonauto/adas/view/AdasSpeedView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/hozonauto/adas/view/TsrTrafficLightView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Lcom/hozonauto/adas/view/AdasAccView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p7    # Lcom/hozonauto/adas/view/AdasCcsView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p8    # Landroid/widget/LinearLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p9    # Lcom/hozonauto/adas/view/AdasNnpView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p10    # Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->rootView:Landroid/view/View;

    .line 60
    iput-object p2, p0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->accDistance:Lcom/hozonauto/adas/view/AccDistanceCardView;

    .line 61
    iput-object p3, p0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasAlarm:Lcom/hozonauto/adas/view/AlarmView;

    .line 62
    iput-object p4, p0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasSpeed:Lcom/hozonauto/adas/view/AdasSpeedView;

    .line 63
    iput-object p5, p0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasTsrLight:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    .line 64
    iput-object p6, p0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneAcc:Lcom/hozonauto/adas/view/AdasAccView;

    .line 65
    iput-object p7, p0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneCcs:Lcom/hozonauto/adas/view/AdasCcsView;

    .line 66
    iput-object p8, p0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneLeftDiv:Landroid/widget/LinearLayout;

    .line 67
    iput-object p9, p0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneNnp:Lcom/hozonauto/adas/view/AdasNnpView;

    .line 68
    iput-object p10, p0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneSpeed:Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavLaneBinding;
    .registers 13
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 93
    sget v0, Lcom/hozonauto/adas/R$id;->acc_distance:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/hozonauto/adas/view/AccDistanceCardView;

    if-eqz v3, :cond_83

    .line 98
    sget v0, Lcom/hozonauto/adas/R$id;->adas_alarm:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/hozonauto/adas/view/AlarmView;

    if-eqz v4, :cond_80

    .line 103
    sget v0, Lcom/hozonauto/adas/R$id;->adas_speed:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/hozonauto/adas/view/AdasSpeedView;

    if-eqz v5, :cond_7d

    .line 108
    sget v0, Lcom/hozonauto/adas/R$id;->adas_tsr_light:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/hozonauto/adas/view/TsrTrafficLightView;

    if-eqz v6, :cond_7a

    .line 113
    sget v0, Lcom/hozonauto/adas/R$id;->lane_acc:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/hozonauto/adas/view/AdasAccView;

    if-eqz v7, :cond_77

    .line 118
    sget v0, Lcom/hozonauto/adas/R$id;->lane_ccs:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/hozonauto/adas/view/AdasCcsView;

    if-eqz v8, :cond_74

    .line 123
    sget v0, Lcom/hozonauto/adas/R$id;->lane_left_div:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_71

    .line 128
    sget v0, Lcom/hozonauto/adas/R$id;->lane_nnp:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/hozonauto/adas/view/AdasNnpView;

    if-eqz v10, :cond_6e

    .line 133
    sget v0, Lcom/hozonauto/adas/R$id;->lane_speed:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;

    if-eqz v11, :cond_6b

    .line 138
    new-instance v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v11}, Lcom/hozonauto/adas/databinding/NavLaneBinding;-><init>(Landroid/view/View;Lcom/hozonauto/adas/view/AccDistanceCardView;Lcom/hozonauto/adas/view/AlarmView;Lcom/hozonauto/adas/view/AdasSpeedView;Lcom/hozonauto/adas/view/TsrTrafficLightView;Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/view/AdasCcsView;Landroid/widget/LinearLayout;Lcom/hozonauto/adas/view/AdasNnpView;Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;)V

    return-object v0

    :cond_6b
    const-string p0, "laneSpeed"

    goto :goto_85

    :cond_6e
    const-string p0, "laneNnp"

    goto :goto_85

    :cond_71
    const-string p0, "laneLeftDiv"

    goto :goto_85

    :cond_74
    const-string p0, "laneCcs"

    goto :goto_85

    :cond_77
    const-string p0, "laneAcc"

    goto :goto_85

    :cond_7a
    const-string p0, "adasTsrLight"

    goto :goto_85

    :cond_7d
    const-string p0, "adasSpeed"

    goto :goto_85

    :cond_80
    const-string p0, "adasAlarm"

    goto :goto_85

    :cond_83
    const-string p0, "accDistance"

    .line 141
    :goto_85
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

    .line 74
    iget-object v0, p0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->rootView:Landroid/view/View;

    return-object v0
.end method
