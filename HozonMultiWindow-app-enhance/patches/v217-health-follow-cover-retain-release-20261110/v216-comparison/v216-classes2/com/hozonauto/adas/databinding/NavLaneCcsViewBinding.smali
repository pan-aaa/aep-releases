.class public final Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;
.super Ljava/lang/Object;
.source "NavLaneCcsViewBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final contentDiv:Landroid/widget/LinearLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroid/view/View;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final speedStatus:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tvCcsSpeed:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .registers 5
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/widget/LinearLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->rootView:Landroid/view/View;

    .line 33
    iput-object p2, p0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->contentDiv:Landroid/widget/LinearLayout;

    .line 34
    iput-object p3, p0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->speedStatus:Landroid/widget/ImageView;

    .line 35
    iput-object p4, p0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->tvCcsSpeed:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;
    .registers 5
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 60
    sget v0, Lcom/hozonauto/adas/R$id;->content_div:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2a

    .line 65
    sget v1, Lcom/hozonauto/adas/R$id;->speed_status:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    if-eqz v1, :cond_27

    .line 70
    sget v2, Lcom/hozonauto/adas/R$id;->tv_ccs_speed:I

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-eqz v2, :cond_24

    .line 75
    new-instance v3, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    invoke-direct {v3, p0, v0, v1, v2}, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;-><init>(Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    return-object v3

    :cond_24
    const-string p0, "tvCcsSpeed"

    goto :goto_2c

    :cond_27
    const-string p0, "speedStatus"

    goto :goto_2c

    :cond_2a
    const-string p0, "contentDiv"

    .line 77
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

    .line 41
    iget-object v0, p0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->rootView:Landroid/view/View;

    return-object v0
.end method
