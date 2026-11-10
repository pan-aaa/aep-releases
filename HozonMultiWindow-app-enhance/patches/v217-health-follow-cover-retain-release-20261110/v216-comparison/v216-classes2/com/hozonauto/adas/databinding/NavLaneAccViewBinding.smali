.class public final Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;
.super Ljava/lang/Object;
.source "NavLaneAccViewBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final relSpeed:Landroid/widget/RelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroid/view/View;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final speed:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final speedStatus:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final speedType:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/view/View;Landroid/widget/RelativeLayout;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .registers 6
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/widget/RelativeLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->rootView:Landroid/view/View;

    .line 36
    iput-object p2, p0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->relSpeed:Landroid/widget/RelativeLayout;

    .line 37
    iput-object p3, p0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speed:Landroid/widget/TextView;

    .line 38
    iput-object p4, p0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedStatus:Landroid/widget/ImageView;

    .line 39
    iput-object p5, p0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedType:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;
    .registers 8
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 64
    sget v0, Lcom/hozonauto/adas/R$id;->rel_speed:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/RelativeLayout;

    if-eqz v3, :cond_3d

    .line 69
    sget v0, Lcom/hozonauto/adas/R$id;->speed:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/TextView;

    if-eqz v4, :cond_3a

    .line 74
    sget v0, Lcom/hozonauto/adas/R$id;->speed_status:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/ImageView;

    if-eqz v5, :cond_37

    .line 79
    sget v0, Lcom/hozonauto/adas/R$id;->speed_type:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/TextView;

    if-eqz v6, :cond_34

    .line 84
    new-instance v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;-><init>(Landroid/view/View;Landroid/widget/RelativeLayout;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    return-object v0

    :cond_34
    const-string p0, "speedType"

    goto :goto_3f

    :cond_37
    const-string p0, "speedStatus"

    goto :goto_3f

    :cond_3a
    const-string p0, "speed"

    goto :goto_3f

    :cond_3d
    const-string p0, "relSpeed"

    .line 86
    :goto_3f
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

    .line 45
    iget-object v0, p0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->rootView:Landroid/view/View;

    return-object v0
.end method
