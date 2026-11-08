.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;
.super Ljava/lang/Object;
.source "SourceBar.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# static fields
.field private static active:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final arrow:Landroid/view/View;

.field private final bar:Landroid/view/View;

.field private final helper:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final lyric:Landroid/view/View;

.field private final root:Landroid/view/View;

.field private final row:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 10
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->helper:Ljava/lang/ref/WeakReference;

    .line 15
    const-string v0, "mDockCardItemMediaBinding"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 16
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "getRoot"

    invoke-static {p1, v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    .line 17
    const-string p1, "dock_card_cl_type_expand"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    const-string p1, "dock_card_type_rv"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    .line 18
    const-string p1, "dock_card_iv_arrow_close"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->arrow:Landroid/view/View;

    const-string p1, "dock_card_btn_lyric"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    .line 19
    return-void
.end method

.method public static bind(Ljava/lang/Object;)V
    .registers 3

    .line 32
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 33
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    .line 34
    if-eqz v0, :cond_17

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 36
    :cond_17
    :try_start_17
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;-><init>(Ljava/lang/Object;)V

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    .line 37
    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V
    :try_end_30
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_17 .. :try_end_30} :catch_32

    .line 38
    nop

    .line 39
    return-void

    .line 38
    :catch_32
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private dimension(Ljava/lang/String;)I
    .registers 5

    .line 27
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dimen"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 28
    if-eqz v0, :cond_23

    .line 29
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    return p1

    .line 28
    :cond_23
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing source-bar dimension: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private measure()V
    .registers 10

    .line 45
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 46
    if-eqz v0, :cond_cc

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    if-gtz v1, :cond_12

    goto/16 :goto_cc

    .line 48
    :cond_12
    :try_start_12
    const-string v1, "iconList"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 49
    const-string v2, "isIconExp"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_31

    const/4 v0, 0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 50
    :cond_31
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    sub-int/2addr v0, v2

    .line 51
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_65

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    if-le v2, v3, :cond_65

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    const-string v3, "px_1"

    invoke-direct {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 52
    :cond_65
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->arrow:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I
    :try_end_6d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_12 .. :try_end_6d} :catch_c5

    const-string v3, "px_14"

    if-lez v2, :cond_7a

    :try_start_71
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->arrow:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_7e

    :cond_7a
    invoke-direct {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v2

    .line 53
    :goto_7e
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    add-int/2addr v4, v5

    .line 54
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    sub-int/2addr v0, v5

    sub-int/2addr v0, v2

    sub-int/2addr v0, v4

    const/4 v5, 0x0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 55
    int-to-long v5, v0

    int-to-long v0, v1

    invoke-direct {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v3

    const-string v7, "px_4"

    invoke-direct {p0, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v3, v7

    int-to-long v7, v3

    mul-long/2addr v0, v7

    invoke-static {v5, v6, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 56
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->width(Landroid/view/View;I)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    add-int/2addr v0, v2

    add-int/2addr v0, v4

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->width(Landroid/view/View;I)V
    :try_end_c3
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_71 .. :try_end_c3} :catch_c5

    .line 57
    nop

    .line 58
    return-void

    .line 57
    :catch_c5
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 46
    :cond_cc
    :goto_cc
    return-void
.end method

.method public static refresh(Ljava/lang/Object;)V
    .registers 3

    .line 41
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    .line 42
    if-eqz v0, :cond_15

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_15

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V

    .line 43
    :cond_15
    return-void
.end method

.method private required(Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 21
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 22
    if-nez v0, :cond_1a

    const/4 v0, 0x0

    goto :goto_20

    :cond_1a
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 23
    :goto_20
    if-eqz v0, :cond_23

    .line 24
    return-object v0

    .line 23
    :cond_23
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing source-bar anchor: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static width(Landroid/view/View;I)V
    .registers 4

    .line 60
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 61
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v1, p1, :cond_d

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    :cond_d
    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 63
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V

    return-void
.end method
