.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;
.super Ljava/lang/Object;
.source "SourceBar.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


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

.field private background:Landroid/graphics/drawable/Drawable;

.field private backgroundAlpha:I

.field private final bar:Landroid/view/View;

.field private final childPosition:[I

.field private final cover:Landroid/view/View;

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

.field private final originalTranslationZ:F

.field private final plus:Landroid/widget/Button;

.field private previousTextVisibility:I

.field private final root:Landroid/view/View;

.field private final rootPosition:[I

.field private final row:Landroid/view/View;

.field private final rowClipped:Z

.field private final rowPaddingClipped:Z

.field private final textArea:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 15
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

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const/4 v0, 0x2

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->rootPosition:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->childPosition:[I

    .line 22
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->previousTextVisibility:I

    .line 26
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->helper:Ljava/lang/ref/WeakReference;

    .line 27
    const-string v1, "mDockCardItemMediaBinding"

    invoke-static {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 28
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v3, v1, [Ljava/lang/Object;

    const-string v4, "getRoot"

    invoke-static {p1, v4, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    .line 29
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lastUiMode:I

    .line 30
    const-string p1, "dock_card_cl_type_expand"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    .line 31
    const-string p1, "dock_card_type_rv"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    .line 32
    const-string p1, "dock_card_iv_arrow_close"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->arrow:Landroid/view/View;

    .line 33
    const-string p1, "dock_card_btn_lyric"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    .line 34
    const-string p1, "iv_small_cover"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->cover:Landroid/view/View;

    .line 35
    const-string p1, "tv_music_title"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    const-string v2, "tv_music_subtitle"

    invoke-direct {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 36
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/View;

    if-eqz v3, :cond_134

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-ne v3, v2, :cond_134

    .line 38
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->textArea:Landroid/view/View;

    .line 39
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    instance-of p1, p1, Landroid/widget/LinearLayout;

    if-eqz p1, :cond_12c

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    instance-of p1, p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_12c

    .line 41
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationZ()F

    move-result p1

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->originalTranslationZ:F

    .line 42
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->rowClipped:Z

    .line 43
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getClipToPadding()Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->rowPaddingClipped:Z

    .line 44
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    check-cast p1, Landroid/view/ViewGroup;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 45
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 46
    new-instance p1, Landroid/widget/Button;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p1, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    .line 47
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    const-string v3, "\uff0b"

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setTextSize(F)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    const-string v3, "\u6dfb\u52a0\u6216\u7ba1\u7406\u97f3\u6e90"

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 48
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setFocusable(Z)V

    .line 49
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setMinWidth(I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setMinimumWidth(I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setMinHeight(I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 50
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 51
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar$1;

    invoke-direct {v2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    check-cast p1, Landroid/widget/LinearLayout;

    .line 58
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->arrow:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 59
    const-string v4, "px_14"

    invoke-direct {p0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v3, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 58
    invoke-virtual {p1, v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 60
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 61
    return-void

    .line 40
    :cond_12c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Source row must retain its existing layout contract"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 37
    :cond_134
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Metadata must retain its shared text container"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 13
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->helper:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;)Landroid/view/View;
    .registers 1

    .line 13
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    return-object p0
.end method

.method public static bind(Ljava/lang/Object;)V
    .registers 2

    .line 77
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 78
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    .line 79
    if-eqz v0, :cond_10

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dispose()V

    .line 81
    :cond_10
    :try_start_10
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;-><init>(Ljava/lang/Object;)V

    .line 82
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    .line 83
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->listen()V

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V
    :try_end_22
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_10 .. :try_end_22} :catch_24

    .line 84
    nop

    .line 85
    return-void

    .line 84
    :catch_24
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private dimension(Ljava/lang/String;)I
    .registers 5

    .line 71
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

    .line 72
    if-eqz v0, :cond_23

    .line 73
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    return p1

    .line 72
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

    .line 102
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dismissFor(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->unlisten()V

    .line 103
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->presentation(Z)V

    .line 104
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->rowClipped:Z

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 105
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->rowPaddingClipped:Z

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 106
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 107
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 108
    return-void
.end method

.method private leftInRoot(Landroid/view/View;)I
    .registers 4

    .line 155
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->childPosition:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 156
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->childPosition:[I

    const/4 v0, 0x0

    aget p1, p1, v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->rootPosition:[I

    aget v0, v1, v0

    sub-int/2addr p1, v0

    return p1
.end method

.method private listen()V
    .registers 2

    .line 88
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 89
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 90
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 91
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 92
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 94
    :cond_32
    return-void
.end method

.method private measure()V
    .registers 13

    .line 160
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 161
    if-nez v0, :cond_9

    return-void

    .line 162
    :cond_9
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    .line 163
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lastUiMode:I

    if-eq v1, v2, :cond_20

    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lastUiMode:I

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dismissFor(Landroid/view/View;)V

    .line 165
    :cond_20
    :try_start_20
    const-string v1, "iconList"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 166
    const-string v2, "isIconExp"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_40

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3e

    goto :goto_40

    :cond_3e
    move v0, v2

    goto :goto_41

    :cond_40
    :goto_40
    const/4 v0, 0x1

    .line 167
    :goto_41
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->plus:Landroid/widget/Button;

    if-eqz v0, :cond_47

    move v4, v2

    goto :goto_49

    :cond_47
    const/16 v4, 0x8

    :goto_49
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 168
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->presentation(Z)V

    .line 169
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    if-gtz v3, :cond_58

    return-void

    .line 170
    :cond_58
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->rootPosition:[I

    invoke-virtual {v3, v4}, Landroid/view/View;->getLocationInWindow([I)V

    .line 171
    if-eqz v0, :cond_66

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_6f

    :cond_66
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x2

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 172
    :goto_6f
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-direct {p0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->leftInRoot(Landroid/view/View;)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 173
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    sub-int/2addr v4, v5

    const-string v5, "px_1"

    invoke-direct {p0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v5

    .line 174
    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->cover:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->isShown()Z

    move-result v6

    if-eqz v6, :cond_ad

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->cover:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_ad

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->cover:Landroid/view/View;

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->leftInRoot(Landroid/view/View;)I

    move-result v6

    sub-int/2addr v6, v5

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 175
    :cond_ad
    if-nez v0, :cond_ca

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->textArea:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->isShown()Z

    move-result v6

    if-eqz v6, :cond_ca

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->textArea:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_ca

    .line 176
    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->textArea:Landroid/view/View;

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->leftInRoot(Landroid/view/View;)I

    move-result v6

    sub-int/2addr v6, v5

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 177
    :cond_ca
    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_e5

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->leftInRoot(Landroid/view/View;)I

    move-result v6

    if-le v6, v3, :cond_e5

    .line 178
    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->leftInRoot(Landroid/view/View;)I

    move-result v6

    sub-int/2addr v6, v5

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 179
    :cond_e5
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->arrow:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->width:I
    :try_end_ed
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_20 .. :try_end_ed} :catch_13e

    const-string v6, "px_14"

    if-lez v5, :cond_fa

    :try_start_f1
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->arrow:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_fe

    :cond_fa
    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v5

    .line 180
    :goto_fe
    if-eqz v0, :cond_105

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v0

    goto :goto_106

    :cond_105
    move v0, v2

    .line 181
    :goto_106
    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getPaddingRight()I

    move-result v8

    add-int/2addr v7, v8

    .line 182
    sub-int/2addr v4, v3

    sub-int/2addr v4, v5

    sub-int/2addr v4, v0

    sub-int/2addr v4, v7

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 183
    int-to-long v2, v2

    int-to-long v8, v1

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v1

    const-string v4, "px_4"

    invoke-direct {p0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->dimension(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v1, v4

    int-to-long v10, v1

    mul-long/2addr v8, v10

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 184
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->row:Landroid/view/View;

    invoke-static {v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->width(Landroid/view/View;I)V

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    add-int/2addr v1, v5

    add-int/2addr v1, v0

    add-int/2addr v1, v7

    invoke-static {v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->width(Landroid/view/View;I)V
    :try_end_13c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_f1 .. :try_end_13c} :catch_13e

    .line 185
    nop

    .line 186
    return-void

    .line 185
    :catch_13e
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private presentation(Z)V
    .registers 7

    .line 122
    if-eqz p1, :cond_1d

    .line 123
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->previousTextVisibility:I

    if-gez v0, :cond_e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->textArea:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->previousTextVisibility:I

    .line 124
    :cond_e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->textArea:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->textArea:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2b

    .line 125
    :cond_1d
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->previousTextVisibility:I

    if-ltz v0, :cond_2b

    .line 126
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->textArea:Landroid/view/View;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->previousTextVisibility:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->previousTextVisibility:I

    .line 128
    :cond_2b
    :goto_2b
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->originalTranslationZ:F

    .line 129
    if-eqz p1, :cond_6f

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_6f

    .line 130
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 131
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getElevation()F

    move-result v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->originalTranslationZ:F

    add-float/2addr v1, v2

    .line 132
    const/4 v2, 0x0

    :goto_4b
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_67

    .line 133
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 134
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    if-eq v3, v4, :cond_64

    invoke-virtual {v3}, Landroid/view/View;->getZ()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 132
    :cond_64
    add-int/lit8 v2, v2, 0x1

    goto :goto_4b

    .line 136
    :cond_67
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getElevation()F

    move-result v0

    sub-float v0, v1, v0

    .line 138
    :cond_6f
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTranslationZ()F

    move-result v1

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_7e

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationZ(F)V

    .line 139
    :cond_7e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 140
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->background:Landroid/graphics/drawable/Drawable;

    if-eq v0, v1, :cond_b4

    .line 141
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->background:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_93

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->background:Landroid/graphics/drawable/Drawable;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->backgroundAlpha:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 142
    :cond_93
    if-nez v0, :cond_97

    const/4 v1, 0x0

    goto :goto_9b

    :cond_97
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :goto_9b
    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->background:Landroid/graphics/drawable/Drawable;

    .line 143
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->background:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_b4

    .line 144
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->background:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v1

    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->backgroundAlpha:I

    .line 145
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->background:Landroid/graphics/drawable/Drawable;

    if-eq v1, v0, :cond_b4

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bar:Landroid/view/View;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->background:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 148
    :cond_b4
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->background:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_d5

    .line 149
    if-eqz p1, :cond_c6

    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->backgroundAlpha:I

    int-to-float p1, p1

    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    goto :goto_c8

    :cond_c6
    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->backgroundAlpha:I

    .line 150
    :goto_c8
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->background:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v0

    if-eq v0, p1, :cond_d5

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->background:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 152
    :cond_d5
    return-void
.end method

.method public static refresh(Ljava/lang/Object;)V
    .registers 3

    .line 111
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    .line 112
    if-eqz v0, :cond_15

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_15

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V

    .line 113
    :cond_15
    return-void
.end method

.method public static refreshOwner()V
    .registers 1

    .line 116
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    .line 117
    if-eqz v0, :cond_d

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V

    .line 118
    :cond_d
    return-void
.end method

.method private required(Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 64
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

    .line 65
    if-nez v0, :cond_1a

    const/4 v0, 0x0

    goto :goto_20

    :cond_1a
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 66
    :goto_20
    if-eqz v0, :cond_23

    .line 67
    return-object v0

    .line 66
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

.method private unlisten()V
    .registers 2

    .line 97
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->lyric:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 98
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 99
    :cond_1f
    return-void
.end method

.method private static width(Landroid/view/View;I)V
    .registers 4

    .line 189
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 190
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v1, p1, :cond_d

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    :cond_d
    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 193
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V

    return-void
.end method

.method public onPreDraw()Z
    .registers 2

    .line 194
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V

    const/4 v0, 0x1

    return v0
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 195
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->listen()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->measure()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 197
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->root:Landroid/view/View;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dismissFor(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->unlisten()V

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->presentation(Z)V

    .line 198
    return-void
.end method
