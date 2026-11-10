.class public final Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;
.super Ljava/lang/Object;
.source "NavLaneSpeedViewBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field private final rootView:Landroid/view/View;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tvSpeedTitle:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tvSpeedValue:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 4
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;->rootView:Landroid/view/View;

    .line 28
    iput-object p2, p0, Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;->tvSpeedTitle:Landroid/widget/TextView;

    .line 29
    iput-object p3, p0, Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;->tvSpeedValue:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;
    .registers 4
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 54
    sget v0, Lcom/hozonauto/adas/R$id;->tv_speed_title:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_1d

    .line 59
    sget v1, Lcom/hozonauto/adas/R$id;->tv_speed_value:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_1a

    .line 64
    new-instance v2, Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;

    invoke-direct {v2, p0, v0, v1}, Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;-><init>(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v2

    :cond_1a
    const-string p0, "tvSpeedValue"

    goto :goto_1f

    :cond_1d
    const-string p0, "tvSpeedTitle"

    .line 66
    :goto_1f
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

    .line 35
    iget-object v0, p0, Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;->rootView:Landroid/view/View;

    return-object v0
.end method
