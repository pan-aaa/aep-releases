.class final Lcom/hozonauto/netahome/dockcard/media/LyricHost;
.super Ljava/lang/Object;
.source "LyricHost.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;
    }
.end annotation


# static fields
.field private static final EXTERNAL_COMPACT_MIN_HEIGHT:I = 0x4b


# instance fields
.field private final bigField:Ljava/lang/reflect/Field;

.field private final cover:Landroid/view/View;

.field private final coverContainer:Landroid/view/View;

.field private disposed:Z

.field private final empty:Landroid/view/View;

.field private final expand:Landroid/view/View;

.field private frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

.field final frameBudget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

.field final health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

.field final holder:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private lastBig:Z

.field private metadataMode:Z

.field private final nativeLyric:Landroid/view/View;

.field private oldSubtitle:Ljava/lang/CharSequence;

.field private oldTitle:Ljava/lang/CharSequence;

.field private final overridden:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final panel:Landroid/view/View;

.field private final previous:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private previousProgress:Ljava/lang/Integer;

.field private final progress:Landroid/view/View;

.field final root:Landroid/view/ViewGroup;

.field private final small:Landroid/view/View;

.field private final spinner:Landroid/view/View;

.field private final subtitle:Landroid/widget/TextView;

.field private final thumbnail:Landroid/view/View;

.field private final title:Landroid/widget/TextView;

.field final view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    .line 32
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frameBudget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    .line 43
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    .line 46
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    .line 47
    const-string v0, "mDockCardItemMediaBinding"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 48
    const-string v1, "getRoot"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    .line 49
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "isBigMusicCard"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->bigField:Ljava/lang/reflect/Field;

    .line 50
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->bigField:Ljava/lang/reflect/Field;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 51
    const-string p1, "dock_card_cl_type_expand"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->expand:Landroid/view/View;

    .line 52
    const-string p1, "rl_music_progress"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    .line 53
    const-string p1, "dock_card_cl_play_panel"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    .line 54
    const-string p1, "media_cover_view"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    .line 55
    const-string p1, "dock_card_media_cover"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    .line 56
    const-string p1, "lyric_view"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    .line 57
    const-string p1, "lyric_progress_bar"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    .line 58
    const-string p1, "rl_small_content"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->small:Landroid/view/View;

    .line 59
    const-string p1, "iv_small_cover"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->thumbnail:Landroid/view/View;

    .line 60
    const-string p1, "dock_card_media_empty"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    .line 61
    const-string p1, "tv_music_title"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    .line 62
    const-string p1, "tv_music_subtitle"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    .line 63
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 64
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setTextColors(II)V

    .line 65
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    .line 66
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 67
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 68
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setHealthOwner(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 69
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->created(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 70
    return-void
.end method

.method private applyProgressPolicy(Z)V
    .registers 3

    .line 263
    if-eqz p1, :cond_22

    .line 264
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    if-nez p1, :cond_12

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    .line 265
    :cond_12
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_34

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_34

    .line 266
    :cond_22
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    if-eqz p1, :cond_34

    .line 267
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    .line 269
    :cond_34
    :goto_34
    return-void
.end method

.method static attached(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 339
    const-string v0, "mDockCardItemMediaBinding"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "getRoot"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    return p0
.end method

.method private box(Landroid/view/View;)Landroid/graphics/Rect;
    .registers 10

    .line 86
    const/4 v0, 0x2

    new-array v1, v0, [I

    new-array v0, v0, [I

    .line 87
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 88
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 89
    new-instance v2, Landroid/graphics/Rect;

    const/4 v3, 0x0

    aget v4, v0, v3

    aget v5, v1, v3

    sub-int/2addr v4, v5

    const/4 v5, 0x1

    aget v6, v0, v5

    aget v7, v1, v5

    sub-int/2addr v6, v7

    aget v7, v0, v3

    aget v3, v1, v3

    sub-int/2addr v7, v3

    .line 90
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    add-int/2addr v7, v3

    aget v0, v0, v5

    aget v1, v1, v5

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr v0, p1

    invoke-direct {v2, v4, v6, v7, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 89
    return-object v2
.end method

.method static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 342
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static deliverNative(ILjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 358
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->manager()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-class v3, Ljava/util/List;

    aput-object v3, v1, v2

    const-string v2, "lyricChanged"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 359
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->manager()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    return-void
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 334
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 335
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 336
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V
    .registers 12

    .line 248
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v0, :cond_15

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v5

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/16 v2, 0x36

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 249
    :cond_15
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/16 v1, 0x1a

    const/16 v2, 0xc

    if-ne p1, v1, :cond_1f

    move v1, v2

    goto :goto_28

    .line 250
    :cond_1f
    const/16 v1, 0x1b

    if-ne p1, v1, :cond_26

    const/16 v1, 0xd

    goto :goto_28

    :cond_26
    const/16 v1, 0xe

    :goto_28
    iput v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 251
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p2

    .line 252
    invoke-static {v2, p2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 253
    invoke-static {v2, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 254
    return-void
.end method

.method static manager()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 345
    const-string v0, "com.hozonauto.netahome.dockcard.media.MediaManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 346
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 345
    return-object v0
.end method

.method static media(I)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 354
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->manager()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v2

    const-string v2, "getMediaInfo"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 355
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->manager()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V
    .registers 7

    .line 283
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1a

    .line 284
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    .line 286
    :cond_1a
    if-eqz p1, :cond_46

    .line 287
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    :cond_31
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_46

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 290
    :cond_46
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    const/4 v2, 0x4

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 291
    const/4 v0, 0x0

    if-nez p1, :cond_55

    goto :goto_56

    :cond_55
    move v2, v0

    .line 292
    :goto_56
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->small:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->thumbnail:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 293
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 295
    if-eqz p2, :cond_82

    if-eqz p1, :cond_78

    iget p2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt p2, v1, :cond_82

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    const/16 p2, 0xa

    if-gt p1, p2, :cond_82

    .line 296
    :cond_78
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 298
    :cond_82
    return-void
.end method

.method private override(Landroid/view/View;I)V
    .registers 5

    .line 257
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-ne v0, p2, :cond_7

    return-void

    .line 258
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 259
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 260
    return-void
.end method

.method private present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricFrame;I)Z
    .registers 40

    .line 121
    move-object/from16 v1, p0

    move-object/from16 v0, p11

    move-object/from16 v14, p13

    :try_start_6
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2, v14}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setFrameIdentity(Lcom/hozonauto/netahome/dockcard/media/LyricFrame;)V

    .line 122
    const/4 v2, 0x7

    const/4 v15, 0x0

    if-nez p12, :cond_48

    if-eqz v14, :cond_48

    iget-boolean v3, v14, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retired:Z

    if-nez v3, :cond_1d

    iget-object v3, v14, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 123
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-nez v3, :cond_48

    .line 124
    :cond_1d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v3

    const/4 v0, -0x1

    const/4 v5, 0x0

    const/16 v6, 0x36

    const/4 v7, 0x7

    const/4 v8, 0x0

    move/from16 p7, v0

    move-wide/from16 p5, v3

    move/from16 p8, v5

    move/from16 p2, v6

    move/from16 p3, v7

    move/from16 p4, v8

    move-object/from16 p1, v14

    invoke-virtual/range {p1 .. p8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 125
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V
    :try_end_42
    .catchall {:try_start_6 .. :try_end_42} :catchall_493

    .line 236
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 125
    return v15

    .line 127
    :cond_48
    :try_start_48
    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    const/16 v6, 0xb

    const/16 v7, 0xa

    if-nez v3, :cond_42d

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_42d

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->isShown()Z

    move-result v3

    if-eqz v3, :cond_42d

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v3

    if-nez v3, :cond_42d

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    .line 128
    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v3

    if-nez v3, :cond_77

    move v3, v7

    const/16 v4, 0xd

    const/16 v23, 0x9

    goto/16 :goto_432

    .line 135
    :cond_77
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/16 v16, 0x2

    const/4 v3, 0x4

    if-nez p12, :cond_80

    move v9, v3

    goto :goto_82

    :cond_80
    move/from16 v9, v16

    :goto_82
    iput v9, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 136
    const-string v2, ""
    :try_end_86
    .catchall {:try_start_48 .. :try_end_86} :catchall_493

    .line 137
    nop

    .line 139
    :try_start_87
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->big()Z

    move-result v12
    :try_end_8b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_87 .. :try_end_8b} :catch_405
    .catch Ljava/lang/RuntimeException; {:try_start_87 .. :try_end_8b} :catch_403
    .catchall {:try_start_87 .. :try_end_8b} :catchall_400

    .line 140
    nop

    .line 141
    xor-int/lit8 v9, v12, 0x1

    const/4 v10, 0x1

    if-eqz v0, :cond_a1

    :try_start_91
    iget v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v11, v10, :cond_99

    iget v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I
    :try_end_97
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_91 .. :try_end_97} :catch_9e
    .catch Ljava/lang/RuntimeException; {:try_start_91 .. :try_end_97} :catch_9b
    .catchall {:try_start_91 .. :try_end_97} :catchall_427

    if-le v11, v7, :cond_a1

    :cond_99
    move v11, v10

    goto :goto_a2

    .line 230
    :catch_9b
    move-exception v0

    goto/16 :goto_407

    :catch_9e
    move-exception v0

    goto/16 :goto_407

    .line 141
    :cond_a1
    move v11, v15

    .line 142
    :goto_a2
    :try_start_a2
    iget-boolean v13, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z
    :try_end_a4
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_a2 .. :try_end_a4} :catch_3fd
    .catch Ljava/lang/RuntimeException; {:try_start_a2 .. :try_end_a4} :catch_3fb
    .catchall {:try_start_a2 .. :try_end_a4} :catchall_3f7

    if-eq v12, v13, :cond_ab

    :try_start_a6
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iput-boolean v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z

    .line 143
    :cond_ab
    if-nez p12, :cond_b8

    if-eqz p1, :cond_b8

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v13

    if-eqz v13, :cond_b8

    move/from16 v17, v10

    goto :goto_ba

    :cond_b8
    move/from16 v17, v15

    .line 144
    :goto_ba
    if-eqz v17, :cond_c9

    .line 145
    nop

    .line 146
    if-eqz p13, :cond_c2

    invoke-virtual/range {p13 .. p13}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->stopMotion()V

    .line 150
    :cond_c2
    const-wide/16 v13, 0x0

    move-wide/from16 v18, v13

    move v13, v15

    move v14, v13

    goto :goto_cf

    .line 144
    :cond_c9
    move/from16 v13, p2

    move-wide/from16 v18, p5

    move/from16 v14, p7

    .line 150
    :goto_cf
    move/from16 v20, v15

    const/4 v15, 0x3

    if-nez p12, :cond_124

    if-eqz p1, :cond_124

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v21

    if-eqz v21, :cond_124

    .line 151
    move/from16 v5, v20

    .line 152
    :goto_de
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v22

    const/16 v23, 0x9

    invoke-interface/range {v22 .. v22}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_fd

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_fd

    add-int/lit8 v5, v5, 0x1

    goto :goto_de

    .line 153
    :cond_fd
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_126

    if-ge v13, v5, :cond_126

    .line 154
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    invoke-static {v6, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 155
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iput v15, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 156
    const-string v2, "\u7b49\u5f85\u6b4c\u8bcd\u5f00\u59cb"

    .line 157
    nop

    .line 159
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/16 v8, 0xc

    goto :goto_12b

    .line 150
    :cond_124
    const/16 v23, 0x9

    .line 162
    :cond_126
    move/from16 v8, p14

    move-object v5, v2

    move-object/from16 v2, p12

    :goto_12b
    if-nez v2, :cond_153

    if-eqz p1, :cond_153

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v22

    if-eqz v22, :cond_153

    if-ltz v13, :cond_153

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v22

    invoke-interface/range {v22 .. v22}, Ljava/util/List;->size()I

    move-result v15

    if-ge v13, v15, :cond_153

    .line 163
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_153

    move v15, v10

    goto :goto_155

    :cond_153
    move/from16 v15, v20

    .line 164
    :goto_155
    if-nez v2, :cond_1d6

    if-eqz p1, :cond_179

    if-ltz v13, :cond_179

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v24

    invoke-interface/range {v24 .. v24}, Ljava/util/List;->size()I

    move-result v4

    if-ge v13, v4, :cond_179

    .line 165
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1d6

    if-nez v15, :cond_1d6

    if-nez v17, :cond_1d6

    .line 166
    :cond_179
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    invoke-static {v6, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 167
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    if-nez p1, :cond_186

    move v4, v3

    goto :goto_196

    :cond_186
    if-ltz v13, :cond_195

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lt v13, v4, :cond_193

    goto :goto_195

    .line 168
    :cond_193
    const/4 v4, 0x6

    goto :goto_196

    :cond_195
    :goto_195
    const/4 v4, 0x5

    :goto_196
    iput v4, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 169
    if-eqz p13, :cond_1bb

    if-nez p1, :cond_19e

    const/4 v2, 0x3

    goto :goto_19f

    :cond_19e
    move v2, v3

    :goto_19f
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 170
    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v4

    .line 169
    const/16 v6, 0x36

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v10, 0x0

    move-object/from16 p2, p13

    move/from16 p4, v2

    move-wide/from16 p6, v4

    move/from16 p3, v6

    move/from16 p5, v7

    move/from16 p8, v8

    move/from16 p9, v10

    invoke-virtual/range {p2 .. p9}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 171
    :cond_1bb
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    if-nez p1, :cond_1c0

    const/4 v3, 0x3

    :cond_1c0
    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    .line 172
    if-eqz p10, :cond_1c9

    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    goto :goto_1cc

    :cond_1c9
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V
    :try_end_1cc
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_a6 .. :try_end_1cc} :catch_9e
    .catch Ljava/lang/RuntimeException; {:try_start_a6 .. :try_end_1cc} :catch_9b
    .catchall {:try_start_a6 .. :try_end_1cc} :catchall_427

    .line 173
    :goto_1cc
    nop

    .line 234
    :try_start_1cd
    invoke-direct {v1, v9}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_1d0
    .catchall {:try_start_1cd .. :try_end_1d0} :catchall_493

    .line 236
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 173
    return v20

    .line 176
    :cond_1d6
    if-eqz v2, :cond_1ed

    if-eqz v0, :cond_1db

    goto :goto_1ed

    .line 178
    :cond_1db
    :try_start_1db
    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    if-eqz v4, :cond_1e2

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    .line 179
    :cond_1e2
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V
    :try_end_1ec
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1db .. :try_end_1ec} :catch_9e
    .catch Ljava/lang/RuntimeException; {:try_start_1db .. :try_end_1ec} :catch_9b
    .catchall {:try_start_1db .. :try_end_1ec} :catchall_427

    goto :goto_1f0

    .line 176
    :cond_1ed
    :goto_1ed
    :try_start_1ed
    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    .line 181
    :goto_1f0
    invoke-direct {v1, v9}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 182
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->expand:Landroid/view/View;

    invoke-direct {v1, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v4

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    invoke-direct {v1, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v6
    :try_end_1ff
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1ed .. :try_end_1ff} :catch_3fd
    .catch Ljava/lang/RuntimeException; {:try_start_1ed .. :try_end_1ff} :catch_3fb
    .catchall {:try_start_1ed .. :try_end_1ff} :catchall_3f7

    .line 184
    if-eqz v12, :cond_264

    if-nez v2, :cond_264

    if-eqz v0, :cond_20d

    :try_start_205
    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v3, v10, :cond_264

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-gt v3, v7, :cond_264

    .line 186
    :cond_20d
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    move/from16 v7, v20

    invoke-direct {v1, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 187
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 188
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v3

    .line 189
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v7

    if-lez v7, :cond_24b

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v7

    if-gtz v7, :cond_22c

    goto :goto_24b

    .line 193
    :cond_22c
    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v4, v4, 0x9

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x14

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 194
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->top:I

    add-int/lit8 v4, v4, -0x1e

    iget v6, v6, Landroid/graphics/Rect;->top:I

    add-int/lit8 v6, v6, -0x9

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 195
    goto :goto_282

    .line 190
    :cond_24b
    :goto_24b
    const/16 v2, 0x1c

    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 191
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V
    :try_end_259
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_205 .. :try_end_259} :catch_9e
    .catch Ljava/lang/RuntimeException; {:try_start_205 .. :try_end_259} :catch_9b
    .catchall {:try_start_205 .. :try_end_259} :catchall_427

    .line 234
    :try_start_259
    invoke-direct {v1, v9}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_25c
    .catchall {:try_start_259 .. :try_end_25c} :catchall_493

    .line 236
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 191
    const/16 v20, 0x0

    return v20

    .line 196
    :cond_264
    :try_start_264
    iget v3, v4, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x9

    .line 197
    iget v4, v6, Landroid/graphics/Rect;->top:I

    add-int/lit8 v4, v4, -0x9

    .line 198
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->isShown()Z

    move-result v6
    :try_end_272
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_264 .. :try_end_272} :catch_3fd
    .catch Ljava/lang/RuntimeException; {:try_start_264 .. :try_end_272} :catch_3fb
    .catchall {:try_start_264 .. :try_end_272} :catchall_3f7

    if-eqz v6, :cond_282

    :try_start_274
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Rect;->top:I

    add-int/lit8 v6, v6, -0x9

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4
    :try_end_282
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_274 .. :try_end_282} :catch_9e
    .catch Ljava/lang/RuntimeException; {:try_start_274 .. :try_end_282} :catch_9b
    .catchall {:try_start_274 .. :try_end_282} :catchall_427

    .line 201
    :cond_282
    :goto_282
    :try_start_282
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v6

    .line 202
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getWidth()I

    move-result v7

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v10

    sub-int/2addr v7, v10

    add-int/lit16 v10, v6, 0x222

    invoke-static {v7, v10}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 203
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v10

    invoke-static {v10, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 204
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getHeight()I

    move-result v10

    move/from16 p5, v8

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v8

    sub-int/2addr v10, v8

    invoke-static {v10, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 205
    if-eqz v12, :cond_2bd

    sub-int v8, v4, v3

    goto :goto_2bf

    :cond_2bd
    const/16 v8, 0x91

    :goto_2bf
    sub-int/2addr v4, v3

    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 206
    if-eqz v11, :cond_2cb

    if-nez v12, :cond_2cb

    const/16 v8, 0x4b

    goto :goto_2cd

    :cond_2cb
    const/16 v8, 0x5a

    .line 207
    :goto_2cd
    if-le v7, v6, :cond_3d1

    if-ge v4, v8, :cond_2d4

    move v2, v9

    goto/16 :goto_3d2

    .line 212
    :cond_2d4
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    const/4 v10, 0x4

    invoke-direct {v1, v8, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 213
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {v1, v8, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 215
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getLeft()I

    move-result v8
    :try_end_2e5
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_282 .. :try_end_2e5} :catch_3fd
    .catch Ljava/lang/RuntimeException; {:try_start_282 .. :try_end_2e5} :catch_3fb
    .catchall {:try_start_282 .. :try_end_2e5} :catchall_3f7

    if-ne v8, v6, :cond_301

    :try_start_2e7
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getTop()I

    move-result v8

    if-ne v8, v3, :cond_301

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getRight()I

    move-result v8

    if-ne v8, v7, :cond_301

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 216
    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getBottom()I

    move-result v8
    :try_end_2fd
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2e7 .. :try_end_2fd} :catch_9e
    .catch Ljava/lang/RuntimeException; {:try_start_2e7 .. :try_end_2fd} :catch_9b
    .catchall {:try_start_2e7 .. :try_end_2fd} :catchall_427

    add-int v11, v3, v4

    if-eq v8, v11, :cond_30c

    :cond_301
    :try_start_301
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->cancelMotion()V

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    add-int/2addr v4, v3

    invoke-virtual {v8, v6, v3, v7, v4}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->layout(IIII)V
    :try_end_30c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_301 .. :try_end_30c} :catch_3fd
    .catch Ljava/lang/RuntimeException; {:try_start_301 .. :try_end_30c} :catch_3fb
    .catchall {:try_start_301 .. :try_end_30c} :catchall_3f7

    .line 217
    :cond_30c
    if-eqz v2, :cond_348

    .line 218
    if-eqz p13, :cond_336

    .line 219
    :try_start_310
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_318

    const/4 v3, 0x3

    goto :goto_319

    :cond_318
    move v3, v10

    :goto_319
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v6

    .line 218
    const/16 v0, 0x36

    const/4 v4, 0x0

    move/from16 p3, p5

    move-object/from16 p1, p13

    move/from16 p2, v0

    move/from16 p4, v3

    move/from16 p8, v4

    move-wide/from16 p5, v6

    move/from16 p7, v13

    invoke-virtual/range {p1 .. p8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    move/from16 v8, p3

    goto :goto_338

    :cond_336
    move/from16 v8, p5

    .line 220
    :goto_338
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v2, v5, v8}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setStatus(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_33d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_310 .. :try_end_33d} :catch_9e
    .catch Ljava/lang/RuntimeException; {:try_start_310 .. :try_end_33d} :catch_9b
    .catchall {:try_start_310 .. :try_end_33d} :catchall_427

    .line 234
    :try_start_33d
    invoke-direct {v1, v9}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_340
    .catchall {:try_start_33d .. :try_end_340} :catchall_493

    .line 236
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 220
    const/16 v20, 0x0

    return v20

    .line 222
    :cond_348
    move v4, v13

    :try_start_349
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 223
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;
    :try_end_354
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_349 .. :try_end_354} :catch_3fd
    .catch Ljava/lang/RuntimeException; {:try_start_349 .. :try_end_354} :catch_3fb
    .catchall {:try_start_349 .. :try_end_354} :catchall_3f7

    move-object/from16 v3, p1

    move-wide/from16 v5, p3

    move-wide/from16 v10, p8

    move v13, v15

    move-wide/from16 v7, v18

    const/4 v15, 0x1

    move/from16 v18, v9

    move v9, v14

    move-object/from16 v14, p13

    :try_start_363
    invoke-virtual/range {v2 .. v14}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setFrame(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZZLcom/hozonauto/netahome/dockcard/media/LyricFrame;)V

    .line 224
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iput v15, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v5

    invoke-virtual {v2, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->frame(J)V

    .line 225
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    const/16 v3, 0xa

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_37e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_363 .. :try_end_37e} :catch_3cd
    .catch Ljava/lang/RuntimeException; {:try_start_363 .. :try_end_37e} :catch_3cb
    .catchall {:try_start_363 .. :try_end_37e} :catchall_3c7

    .line 226
    if-eqz p13, :cond_3ba

    .line 227
    if-eqz v17, :cond_385

    const/16 v16, 0x3

    goto :goto_38a

    :cond_385
    if-eqz v13, :cond_388

    goto :goto_38a

    :cond_388
    move/from16 v16, v15

    :goto_38a
    :try_start_38a
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 228
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v2

    if-eqz v17, :cond_394

    const/4 v0, -0x1

    move v4, v0

    :cond_394
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transitioning()Z

    move-result v0

    .line 226
    const/16 v5, 0x36

    const/4 v6, 0x2

    move-object/from16 p1, p13

    move/from16 p8, v0

    move-wide/from16 p5, v2

    move/from16 p7, v4

    move/from16 p2, v5

    move/from16 p3, v6

    move/from16 p4, v16

    invoke-virtual/range {p1 .. p8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V
    :try_end_3ae
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_38a .. :try_end_3ae} :catch_3b6
    .catch Ljava/lang/RuntimeException; {:try_start_38a .. :try_end_3ae} :catch_3b4
    .catchall {:try_start_38a .. :try_end_3ae} :catchall_3af

    goto :goto_3ba

    .line 234
    :catchall_3af
    move-exception v0

    move/from16 v15, v18

    goto/16 :goto_429

    .line 230
    :catch_3b4
    move-exception v0

    goto :goto_3b7

    :catch_3b6
    move-exception v0

    :goto_3b7
    move/from16 v9, v18

    goto :goto_407

    .line 229
    :cond_3ba
    :goto_3ba
    xor-int/lit8 v0, v13, 0x1

    .line 234
    move/from16 v2, v18

    :try_start_3be
    invoke-direct {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_3c1
    .catchall {:try_start_3be .. :try_end_3c1} :catchall_493

    .line 236
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v2, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 229
    return v0

    .line 234
    :catchall_3c7
    move-exception v0

    move/from16 v2, v18

    goto :goto_3f9

    .line 230
    :catch_3cb
    move-exception v0

    goto :goto_3ce

    :catch_3cd
    move-exception v0

    :goto_3ce
    move/from16 v2, v18

    goto :goto_3f5

    .line 207
    :cond_3d1
    move v2, v9

    .line 208
    :goto_3d2
    if-gt v7, v6, :cond_3d7

    const/16 v3, 0x1a

    goto :goto_3d9

    .line 209
    :cond_3d7
    const/16 v3, 0x1b

    .line 208
    :goto_3d9
    :try_start_3d9
    invoke-direct {v1, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 210
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/4 v3, 0x6

    invoke-virtual {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V
    :try_end_3e5
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3d9 .. :try_end_3e5} :catch_3f4
    .catch Ljava/lang/RuntimeException; {:try_start_3d9 .. :try_end_3e5} :catch_3f2
    .catchall {:try_start_3d9 .. :try_end_3e5} :catchall_3f0

    .line 234
    :try_start_3e5
    invoke-direct {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_3e8
    .catchall {:try_start_3e5 .. :try_end_3e8} :catchall_493

    .line 236
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 210
    const/16 v20, 0x0

    return v20

    .line 234
    :catchall_3f0
    move-exception v0

    goto :goto_3f9

    .line 230
    :catch_3f2
    move-exception v0

    goto :goto_3f5

    :catch_3f4
    move-exception v0

    :goto_3f5
    move v9, v2

    goto :goto_407

    .line 234
    :catchall_3f7
    move-exception v0

    move v2, v9

    :goto_3f9
    move v15, v2

    goto :goto_429

    .line 230
    :catch_3fb
    move-exception v0

    goto :goto_3fe

    :catch_3fd
    move-exception v0

    :goto_3fe
    move v2, v9

    goto :goto_407

    .line 234
    :catchall_400
    move-exception v0

    const/4 v15, 0x0

    goto :goto_429

    .line 230
    :catch_403
    move-exception v0

    goto :goto_406

    :catch_405
    move-exception v0

    :goto_406
    const/4 v9, 0x0

    .line 231
    :goto_407
    :try_start_407
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/16 v3, 0xf

    iput v3, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 232
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/16 v4, 0xd

    invoke-virtual {v2, v4}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    const-string v2, "host_geometry"

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_41c
    .catchall {:try_start_407 .. :try_end_41c} :catchall_427

    .line 234
    :try_start_41c
    invoke-direct {v1, v9}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_41f
    .catchall {:try_start_41c .. :try_end_41f} :catchall_493

    .line 236
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 232
    const/16 v20, 0x0

    return v20

    .line 234
    :catchall_427
    move-exception v0

    move v15, v9

    :goto_429
    :try_start_429
    invoke-direct {v1, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 235
    throw v0

    .line 127
    :cond_42d
    move v3, v7

    const/16 v4, 0xd

    const/16 v23, 0x9

    .line 129
    :goto_432
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iget-boolean v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    if-eqz v7, :cond_43a

    move v2, v6

    goto :goto_45a

    :cond_43a
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v6

    if-nez v6, :cond_444

    move v2, v3

    goto :goto_45a

    .line 130
    :cond_444
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->isShown()Z

    move-result v3

    if-nez v3, :cond_44d

    goto :goto_45a

    :cond_44d
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_458

    const/16 v2, 0x8

    goto :goto_45a

    :cond_458
    move/from16 v2, v23

    :goto_45a
    iput v2, v5, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 131
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 132
    if-eqz p13, :cond_482

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v2

    const/4 v0, -0x1

    const/4 v4, 0x0

    const/16 v5, 0x36

    const/4 v6, 0x5

    const/4 v7, 0x0

    move-object/from16 p1, p13

    move/from16 p7, v0

    move-wide/from16 p5, v2

    move/from16 p8, v4

    move/from16 p2, v5

    move/from16 p3, v6

    move/from16 p4, v7

    invoke-virtual/range {p1 .. p8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 133
    :cond_482
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V
    :try_end_48b
    .catchall {:try_start_429 .. :try_end_48b} :catchall_493

    .line 236
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 133
    const/16 v20, 0x0

    return v20

    .line 236
    :catchall_493
    move-exception v0

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v2, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    throw v0
.end method

.method private required(Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 73
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 74
    if-nez v0, :cond_1a

    const/4 v0, 0x0

    goto :goto_20

    :cond_1a
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 75
    :goto_20
    if-eqz v0, :cond_23

    .line 76
    return-object v0

    .line 75
    :cond_23
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing lyric anchor: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private restoreOverlay()V
    .registers 4

    .line 274
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    if-eqz v0, :cond_1a

    .line 275
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 276
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    .line 278
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_22
    if-ltz v0, :cond_3e

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_22

    .line 279
    :cond_3e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 280
    return-void
.end method

.method static source()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 349
    const-string v0, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 350
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 351
    const-string v1, "getCurrentSourceType"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method static text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 362
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 363
    if-nez p0, :cond_b

    const-string p0, ""

    return-object p0

    .line 364
    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x800

    if-gt p1, v0, :cond_14

    .line 365
    return-object p0

    .line 364
    :cond_14
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Oversized host metadata"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static track(ILjava/lang/Object;J)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 368
    const-string v0, "getTitle"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 369
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_47

    const-string v0, "unknow"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_47

    .line 370
    :cond_19
    const-string v0, "getDuration"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->longValue()J

    move-result-wide v0

    .line 371
    move-wide v2, v0

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const-string v0, "getId"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 372
    const-string v5, "getArtist"

    invoke-static {p1, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "getAlbum"

    invoke-static {p1, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    move v2, p0

    move-wide v9, p2

    move-object v3, v0

    invoke-direct/range {v1 .. v10}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    .line 371
    return-object v1

    .line 369
    :cond_47
    :goto_47
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method big()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 81
    if-eqz v0, :cond_12

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->bigField:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method dispose(Z)V
    .registers 4

    .line 301
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    if-eqz v0, :cond_5

    return-void

    .line 302
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->stop(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V

    .line 303
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    .line 304
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    .line 305
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 306
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 307
    :cond_31
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setHealthOwner(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 308
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    .line 309
    if-eqz p1, :cond_54

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 310
    :cond_54
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 311
    return-void
.end method

.method frame(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/LyricFrame;
    .registers 13

    .line 34
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    invoke-virtual {v0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->matches(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v0

    if-nez v0, :cond_47

    .line 35
    :cond_c
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retire(J)V

    .line 36
    :cond_1b
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v7

    .line 37
    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v8

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v3 .. v8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 38
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frameBudget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget(Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;)V

    .line 39
    if-eqz v4, :cond_47

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v4

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/16 v1, 0x34

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 41
    :cond_47
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    return-object p1
.end method

.method public onPreDraw()Z
    .registers 4

    .line 315
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setTextColors(II)V

    .line 316
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 317
    const/4 v0, 0x1

    return v0
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 319
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 320
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V

    return-void
.end method

.method present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z
    .registers 25

    .line 95
    move-object/from16 v11, p11

    invoke-virtual {p0, p1, p1, v11}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    move-result-object v12

    .line 96
    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v1, -0x1

    const-wide/16 v3, -0x1

    const-wide/16 v5, -0x1

    move-object v0, v12

    invoke-virtual/range {v0 .. v8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->clock(JJJFZ)V

    .line 97
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move/from16 v7, p7

    move-wide/from16 v8, p8

    move/from16 v10, p10

    invoke-virtual/range {v0 .. v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/LyricFrame;)Z

    move-result p1

    return p1
.end method

.method present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/LyricFrame;)Z
    .registers 28

    .line 101
    move-object/from16 v13, p12

    iput-object v13, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 102
    if-eqz v13, :cond_b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frameBudget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    invoke-virtual {v13, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget(Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;)V

    .line 103
    :cond_b
    const/4 v12, 0x0

    const/16 v14, 0x9

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move/from16 v7, p7

    move-wide/from16 v8, p8

    move/from16 v10, p10

    move-object/from16 v11, p11

    invoke-direct/range {v0 .. v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricFrame;I)Z

    move-result v1

    return v1
.end method

.method presentStatus(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V
    .registers 4

    .line 107
    const/4 v0, 0x3

    invoke-virtual {p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->presentStatus(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V

    .line 108
    return-void
.end method

.method presentStatus(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V
    .registers 19

    .line 110
    move-object/from16 v11, p2

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 111
    if-eqz v0, :cond_19

    iget-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retired:Z

    if-nez v1, :cond_19

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v1, v11, :cond_19

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 112
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-nez v1, :cond_17

    goto :goto_19

    :cond_17
    move-object v13, v0

    goto :goto_1f

    .line 113
    :cond_19
    :goto_19
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, v11}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    move-result-object v0

    move-object v13, v0

    .line 114
    :goto_1f
    invoke-virtual {v13}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->stopMotion()V

    .line 115
    const-wide/16 v8, -0x1

    const/4 v10, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object/from16 v12, p1

    move/from16 v14, p3

    invoke-direct/range {v0 .. v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricFrame;I)Z

    .line 116
    return-void
.end method

.method restore()V
    .registers 2

    .line 271
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    return-void
.end method

.method retainsRestDocument(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;J)Z
    .registers 9

    .line 241
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 242
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    if-nez v1, :cond_4e

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_4e

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->isShown()Z

    move-result v1

    if-eqz v1, :cond_4e

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v1

    if-nez v1, :cond_4e

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v1

    if-eqz v1, :cond_4e

    if-eqz p1, :cond_4e

    .line 243
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v1

    if-eqz v1, :cond_4e

    const-wide/16 v1, 0x0

    cmp-long v1, p4, v1

    if-ltz v1, :cond_4e

    if-eqz p2, :cond_4e

    if-eqz p3, :cond_4e

    if-eqz v0, :cond_4e

    .line 244
    invoke-virtual {v0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->matches(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result p2

    if-eqz p2, :cond_4e

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {p1, p4, p5}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->indexAt(J)I

    move-result p1

    invoke-virtual {p2, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->retainsRest(Lcom/hozonauto/netahome/dockcard/media/LyricFrame;I)Z

    move-result p1

    if-eqz p1, :cond_4e

    const/4 p1, 0x1

    goto :goto_4f

    :cond_4e
    const/4 p1, 0x0

    .line 242
    :goto_4f
    return p1
.end method
