.class public final Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;
.super Ljava/lang/Object;
.source "FullScreenSeatBeltLayoutBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final backText:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final frontText:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroid/view/View;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatBackLayout:Landroid/widget/LinearLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatFrontLayout:Landroid/widget/LinearLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatLb:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatLf:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatMb:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatRb:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatRf:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    .registers 11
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
    .param p4    # Landroid/widget/LinearLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Landroid/widget/LinearLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p7    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p8    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p9    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p10    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->rootView:Landroid/view/View;

    .line 53
    iput-object p2, p0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->backText:Landroid/widget/TextView;

    .line 54
    iput-object p3, p0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->frontText:Landroid/widget/TextView;

    .line 55
    iput-object p4, p0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatBackLayout:Landroid/widget/LinearLayout;

    .line 56
    iput-object p5, p0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatFrontLayout:Landroid/widget/LinearLayout;

    .line 57
    iput-object p6, p0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLb:Landroid/widget/ImageView;

    .line 58
    iput-object p7, p0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLf:Landroid/widget/ImageView;

    .line 59
    iput-object p8, p0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatMb:Landroid/widget/ImageView;

    .line 60
    iput-object p9, p0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRb:Landroid/widget/ImageView;

    .line 61
    iput-object p10, p0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRf:Landroid/widget/ImageView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;
    .registers 13
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    const v0, 0x7f090092

    .line 86
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_8c

    const v0, 0x7f09015a

    .line 91
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/TextView;

    if-eqz v4, :cond_89

    const v0, 0x7f0902ab

    .line 96
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_86

    const v0, 0x7f0902ac

    .line 101
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/LinearLayout;

    if-eqz v6, :cond_83

    const v0, 0x7f0902ad

    .line 106
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/ImageView;

    if-eqz v7, :cond_80

    const v0, 0x7f0902ae

    .line 111
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/ImageView;

    if-eqz v8, :cond_7d

    const v0, 0x7f0902af

    .line 116
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/ImageView;

    if-eqz v9, :cond_7a

    const v0, 0x7f0902b0

    .line 121
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/widget/ImageView;

    if-eqz v10, :cond_77

    const v0, 0x7f0902b1

    .line 126
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/widget/ImageView;

    if-eqz v11, :cond_74

    .line 131
    new-instance v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v11}, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;-><init>(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    return-object v0

    :cond_74
    const-string p0, "seatRf"

    goto :goto_8e

    :cond_77
    const-string p0, "seatRb"

    goto :goto_8e

    :cond_7a
    const-string p0, "seatMb"

    goto :goto_8e

    :cond_7d
    const-string p0, "seatLf"

    goto :goto_8e

    :cond_80
    const-string p0, "seatLb"

    goto :goto_8e

    :cond_83
    const-string p0, "seatFrontLayout"

    goto :goto_8e

    :cond_86
    const-string p0, "seatBackLayout"

    goto :goto_8e

    :cond_89
    const-string p0, "frontText"

    goto :goto_8e

    :cond_8c
    const-string p0, "backText"

    .line 134
    :goto_8e
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;
    .registers 3
    .param p0    # Landroid/view/LayoutInflater;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    if-eqz p1, :cond_d

    const v0, 0x7f0c004e

    .line 76
    invoke-virtual {p0, v0, p1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 77
    invoke-static {p1}, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->bind(Landroid/view/View;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object p0

    return-object p0

    .line 74
    :cond_d
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "parent"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 67
    iget-object v0, p0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->rootView:Landroid/view/View;

    return-object v0
.end method
