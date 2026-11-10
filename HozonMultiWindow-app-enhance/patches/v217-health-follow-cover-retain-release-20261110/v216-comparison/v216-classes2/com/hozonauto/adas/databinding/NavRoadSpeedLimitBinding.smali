.class public final Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;
.super Ljava/lang/Object;
.source "NavRoadSpeedLimitBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final navRoadCamera:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final navRoadSpeedLimit:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final navRoadSpeedLimitBg:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final navRoadSpeedLimitRemind:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final navRoadSpeedLimitRoot:Landroid/widget/LinearLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroid/widget/LinearLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final speedLimitRl:Landroid/widget/RelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Lcom/hozonauto/adas/view/SkinCompatPagView;Landroid/widget/RelativeLayout;)V
    .registers 9
    .param p1    # Landroid/widget/LinearLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Landroid/widget/LinearLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p7    # Lcom/hozonauto/adas/view/SkinCompatPagView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p8    # Landroid/widget/RelativeLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->rootView:Landroid/widget/LinearLayout;

    .line 50
    iput-object p2, p0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadCamera:Landroid/widget/ImageView;

    .line 51
    iput-object p3, p0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimit:Landroid/widget/TextView;

    .line 52
    iput-object p4, p0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimitBg:Landroid/widget/TextView;

    .line 53
    iput-object p5, p0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimitRemind:Landroid/widget/ImageView;

    .line 54
    iput-object p6, p0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimitRoot:Landroid/widget/LinearLayout;

    .line 55
    iput-object p7, p0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    .line 56
    iput-object p8, p0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitRl:Landroid/widget/RelativeLayout;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;
    .registers 11
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 86
    sget v0, Lcom/hozonauto/adas/R$id;->nav_road_camera:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/ImageView;

    if-eqz v3, :cond_69

    .line 91
    sget v0, Lcom/hozonauto/adas/R$id;->nav_road_speed_limit:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/TextView;

    if-eqz v4, :cond_66

    .line 96
    sget v0, Lcom/hozonauto/adas/R$id;->nav_road_speed_limit_bg:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_63

    .line 101
    sget v0, Lcom/hozonauto/adas/R$id;->nav_road_speed_limit_remind:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/ImageView;

    if-eqz v6, :cond_60

    .line 106
    sget v0, Lcom/hozonauto/adas/R$id;->nav_road_speed_limit_root:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_5d

    .line 111
    sget v0, Lcom/hozonauto/adas/R$id;->speed_limit_pag:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/hozonauto/adas/view/SkinCompatPagView;

    if-eqz v8, :cond_5a

    .line 116
    sget v0, Lcom/hozonauto/adas/R$id;->speed_limit_rl:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/RelativeLayout;

    if-eqz v9, :cond_57

    .line 121
    new-instance v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    move-object v2, p0

    check-cast v2, Landroid/widget/LinearLayout;

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Lcom/hozonauto/adas/view/SkinCompatPagView;Landroid/widget/RelativeLayout;)V

    return-object v0

    :cond_57
    const-string p0, "speedLimitRl"

    goto :goto_6b

    :cond_5a
    const-string p0, "speedLimitPag"

    goto :goto_6b

    :cond_5d
    const-string p0, "navRoadSpeedLimitRoot"

    goto :goto_6b

    :cond_60
    const-string p0, "navRoadSpeedLimitRemind"

    goto :goto_6b

    :cond_63
    const-string p0, "navRoadSpeedLimitBg"

    goto :goto_6b

    :cond_66
    const-string p0, "navRoadSpeedLimit"

    goto :goto_6b

    :cond_69
    const-string p0, "navRoadCamera"

    .line 125
    :goto_6b
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 20
    invoke-virtual {p0}, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 62
    iget-object v0, p0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
