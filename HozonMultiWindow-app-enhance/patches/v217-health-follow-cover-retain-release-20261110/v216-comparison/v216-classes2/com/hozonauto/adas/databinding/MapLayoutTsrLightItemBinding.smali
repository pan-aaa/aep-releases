.class public final Lcom/hozonauto/adas/databinding/MapLayoutTsrLightItemBinding;
.super Ljava/lang/Object;
.source "MapLayoutTsrLightItemBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field private final rootView:Landroid/view/View;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tsrGreenLight:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tsrRedLight:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tsrYellowLight:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    .registers 5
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

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightItemBinding;->rootView:Landroid/view/View;

    .line 31
    iput-object p2, p0, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightItemBinding;->tsrGreenLight:Landroid/widget/ImageView;

    .line 32
    iput-object p3, p0, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightItemBinding;->tsrRedLight:Landroid/widget/ImageView;

    .line 33
    iput-object p4, p0, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightItemBinding;->tsrYellowLight:Landroid/widget/ImageView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/MapLayoutTsrLightItemBinding;
    .registers 5
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 58
    sget v0, Lcom/hozonauto/adas/R$id;->tsr_green_light:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_2a

    .line 63
    sget v1, Lcom/hozonauto/adas/R$id;->tsr_red_light:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    if-eqz v1, :cond_27

    .line 68
    sget v2, Lcom/hozonauto/adas/R$id;->tsr_yellow_light:I

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    if-eqz v2, :cond_24

    .line 73
    new-instance v3, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightItemBinding;

    invoke-direct {v3, p0, v0, v1, v2}, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightItemBinding;-><init>(Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    return-object v3

    :cond_24
    const-string p0, "tsrYellowLight"

    goto :goto_2c

    :cond_27
    const-string p0, "tsrRedLight"

    goto :goto_2c

    :cond_2a
    const-string p0, "tsrGreenLight"

    .line 75
    :goto_2c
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

    .line 39
    iget-object v0, p0, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightItemBinding;->rootView:Landroid/view/View;

    return-object v0
.end method
