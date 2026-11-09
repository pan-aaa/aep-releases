.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;
.super Ljava/lang/Object;
.source "SourceBar.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Landroid/view/View$OnAttachStateChangeListener;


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

.field private lastUiMode:I

.field private final lyric:Landroid/view/View;

.field private final plus:Landroid/widget/Button;

.field private final root:Landroid/view/View;

.field private final row:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 12
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>(Ljava/lang/Object;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->helper:Ljava/lang/ref/WeakReference;

    const-string v0, "mDockCardItemMediaBinding"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 19
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "getRoot"

    invoke-static {p1, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    .line 20
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lastUiMode:I

    .line 21
    const-string p1, "dock_card_cl_type_expand"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    const-string p1, "dock_card_type_rv"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    const-string p1, "dock_card_iv_arrow_close"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->arrow:Landroid/view/View;

    const-string p1, "dock_card_btn_lyric"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    .line 22
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    instance-of p1, p1, Landroid/widget/LinearLayout;

    if-eqz p1, :cond_c3

    .line 23
    new-instance p1, Landroid/widget/Button;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p1, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    const-string v1, "\uff0b"

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    const/high16 v1, 0x41d00000    # 26.0f

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setTextSize(F)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    const-string v1, "\u6dfb\u52a0\u6216\u7ba1\u7406\u97f3\u6e90"

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setFocusable(Z)V

    .line 24
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setMinWidth(I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setMinimumWidth(I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setMinHeight(I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setMinimumHeight(I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/Button;->setPadding(IIII)V

    .line 25
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 26
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    check-cast p1, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->arrow:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const-string v3, "px_14"

    invoke-direct {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 27
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 28
    return-void

    .line 22
    :cond_c3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Source bar must retain horizontal LinearLayout contract"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 11
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->helper:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;)Landroid/view/View;
    .registers 1

    .line 11
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    return-object p0
.end method

.method public static bind(Ljava/lang/Object;)V
    .registers 2

    .line 32
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    if-eqz v0, :cond_10

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dispose()V

    .line 33
    :cond_10
    :try_start_10
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;-><init>(Ljava/lang/Object;)V

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->listen()V

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V
    :try_end_22
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_10 .. :try_end_22} :catch_24

    .line 34
    nop

    .line 35
    return-void

    .line 34
    :catch_24
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private dimension(Ljava/lang/String;)I
    .registers 5

    .line 30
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

    if-eqz v0, :cond_23

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    return p1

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

.method private dispose()V
    .registers 3

    .line 37
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dismissFor(Landroid/view/View;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method private listen()V
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method

.method private measure()V
    .registers 12

    .line 41
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 42
    :cond_9
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    .line 43
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lastUiMode:I

    if-eq v1, v2, :cond_20

    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lastUiMode:I

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dismissFor(Landroid/view/View;)V

    .line 45
    :cond_20
    :try_start_20
    const-string v1, "isIconExp"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_2c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_20 .. :try_end_2c} :catch_103

    const-string v2, "iconList"

    const/4 v3, 0x0

    if-nez v1, :cond_40

    :try_start_31
    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3e

    goto :goto_40

    :cond_3e
    move v1, v3

    goto :goto_41

    :cond_40
    :goto_40
    const/4 v1, 0x1

    :goto_41
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    if-eqz v1, :cond_47

    move v5, v3

    goto :goto_49

    :cond_47
    const/16 v5, 0x8

    :goto_49
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setVisibility(I)V

    .line 46
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    if-gtz v4, :cond_55

    return-void

    :cond_55
    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v1, :cond_66

    const/4 v2, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 47
    :cond_66
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    sub-int/2addr v2, v4

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_9a

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v5

    if-le v4, v5, :cond_9a

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    const-string v5, "px_1"

    invoke-direct {p0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v5

    sub-int/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 48
    :cond_9a
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->arrow:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->width:I
    :try_end_a2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_31 .. :try_end_a2} :catch_103

    const-string v5, "px_14"

    if-lez v4, :cond_af

    :try_start_a6
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->arrow:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_b3

    :cond_af
    invoke-direct {p0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v4

    :goto_b3
    if-eqz v1, :cond_ba

    invoke-direct {p0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v1

    goto :goto_bb

    :cond_ba
    move v1, v3

    .line 49
    :goto_bb
    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getPaddingLeft()I

    move-result v6

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getPaddingRight()I

    move-result v7

    add-int/2addr v6, v7

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLeft()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    sub-int/2addr v2, v7

    sub-int/2addr v2, v4

    sub-int/2addr v2, v1

    sub-int/2addr v2, v6

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 50
    int-to-long v2, v2

    int-to-long v7, v0

    invoke-direct {p0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v0

    const-string v5, "px_4"

    invoke-direct {p0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v0, v5

    int-to-long v9, v0

    mul-long/2addr v7, v9

    invoke-static {v2, v3, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v0, v2

    .line 51
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->width(Landroid/view/View;I)V

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    add-int/2addr v0, v4

    add-int/2addr v0, v1

    add-int/2addr v0, v6

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->width(Landroid/view/View;I)V
    :try_end_101
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_a6 .. :try_end_101} :catch_103

    .line 52
    nop

    .line 53
    return-void

    .line 52
    :catch_103
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static refresh(Ljava/lang/Object;)V
    .registers 3

    .line 38
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    if-eqz v0, :cond_15

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_15

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V

    :cond_15
    return-void
.end method

.method public static refreshOwner()V
    .registers 1

    .line 39
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    if-eqz v0, :cond_d

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V

    :cond_d
    return-void
.end method

.method private required(Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 29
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

    if-nez v0, :cond_1a

    const/4 v0, 0x0

    goto :goto_20

    :cond_1a
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :goto_20
    if-eqz v0, :cond_23

    return-object v0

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

    .line 54
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v1, p1, :cond_d

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_d
    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 55
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V

    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 56
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->listen()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 57
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dismissFor(Landroid/view/View;)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method
