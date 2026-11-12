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

    .line 257
    if-eqz p1, :cond_22

    .line 258
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    if-nez p1, :cond_12

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    .line 259
    :cond_12
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_34

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_34

    .line 260
    :cond_22
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    if-eqz p1, :cond_34

    .line 261
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    .line 263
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

    .line 333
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

    .line 336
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

    .line 352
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

    .line 353
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->manager()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    return-void
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 328
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 329
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 330
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V
    .registers 12

    .line 242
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

    .line 243
    :cond_15
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/16 v1, 0x1a

    const/16 v2, 0xc

    if-ne p1, v1, :cond_1f

    move v1, v2

    goto :goto_28

    .line 244
    :cond_1f
    const/16 v1, 0x1b

    if-ne p1, v1, :cond_26

    const/16 v1, 0xd

    goto :goto_28

    :cond_26
    const/16 v1, 0xe

    :goto_28
    iput v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 245
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p2

    .line 246
    invoke-static {v2, p2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 247
    invoke-static {v2, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 248
    return-void
.end method

.method static manager()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 339
    const-string v0, "com.hozonauto.netahome.dockcard.media.MediaManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 340
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 339
    return-object v0
.end method

.method static media(I)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 348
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

    .line 349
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

    .line 277
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1a

    .line 278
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

    .line 280
    :cond_1a
    if-eqz p1, :cond_46

    .line 281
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

    .line 282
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

    .line 284
    :cond_46
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    const/4 v2, 0x4

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 285
    const/4 v0, 0x0

    if-nez p1, :cond_55

    goto :goto_56

    :cond_55
    move v2, v0

    .line 286
    :goto_56
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->small:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->thumbnail:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 287
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 289
    if-eqz p2, :cond_82

    if-eqz p1, :cond_78

    iget p2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt p2, v1, :cond_82

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    const/16 p2, 0xa

    if-gt p1, p2, :cond_82

    .line 290
    :cond_78
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 292
    :cond_82
    return-void
.end method

.method private override(Landroid/view/View;I)V
    .registers 5

    .line 251
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-ne v0, p2, :cond_7

    return-void

    .line 252
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 253
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 254
    return-void
.end method

.method private present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricFrame;I)Z
    .registers 37

    .line 121
    move-object/from16 v1, p0

    move/from16 v4, p2

    move-object/from16 v0, p11

    move-object/from16 v14, p13

    :try_start_8
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2, v14}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setFrameIdentity(Lcom/hozonauto/netahome/dockcard/media/LyricFrame;)V

    .line 122
    const/4 v2, 0x7

    const/4 v15, 0x0

    if-nez p12, :cond_4a

    if-eqz v14, :cond_4a

    iget-boolean v3, v14, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retired:Z

    if-nez v3, :cond_1f

    iget-object v3, v14, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 123
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-nez v3, :cond_4a

    .line 124
    :cond_1f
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
    :try_end_44
    .catchall {:try_start_8 .. :try_end_44} :catchall_46b

    .line 230
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 125
    return v15

    .line 127
    :cond_4a
    :try_start_4a
    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    const/16 v7, 0xb

    const/16 v8, 0xa

    if-nez v3, :cond_405

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_405

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->isShown()Z

    move-result v3

    if-eqz v3, :cond_405

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v3

    if-nez v3, :cond_405

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    .line 128
    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v3

    if-nez v3, :cond_7b

    move v3, v8

    move/from16 v21, v15

    const/16 v4, 0xd

    const/16 v19, 0x9

    goto/16 :goto_40c

    .line 135
    :cond_7b
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/16 v16, 0x2

    const/4 v3, 0x4

    if-nez p12, :cond_84

    move v10, v3

    goto :goto_86

    :cond_84
    move/from16 v10, v16

    :goto_86
    iput v10, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 136
    const-string v2, ""
    :try_end_8a
    .catchall {:try_start_4a .. :try_end_8a} :catchall_46b

    .line 137
    nop

    .line 139
    :try_start_8b
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->big()Z

    move-result v12
    :try_end_8f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_8b .. :try_end_8f} :catch_3dc
    .catch Ljava/lang/RuntimeException; {:try_start_8b .. :try_end_8f} :catch_3da
    .catchall {:try_start_8b .. :try_end_8f} :catchall_3d6

    .line 140
    nop

    .line 141
    xor-int/lit8 v10, v12, 0x1

    const/4 v11, 0x1

    if-eqz v0, :cond_a6

    :try_start_95
    iget v13, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v13, v11, :cond_9d

    iget v13, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I
    :try_end_9b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_95 .. :try_end_9b} :catch_a1
    .catch Ljava/lang/RuntimeException; {:try_start_95 .. :try_end_9b} :catch_9f
    .catchall {:try_start_95 .. :try_end_9b} :catchall_3ff

    if-le v13, v8, :cond_a6

    :cond_9d
    move v13, v11

    goto :goto_a7

    .line 224
    :catch_9f
    move-exception v0

    goto :goto_a2

    :catch_a1
    move-exception v0

    :goto_a2
    move/from16 v21, v15

    goto/16 :goto_3e1

    .line 141
    :cond_a6
    move v13, v15

    .line 142
    :goto_a7
    :try_start_a7
    iget-boolean v14, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z
    :try_end_a9
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_a7 .. :try_end_a9} :catch_3d2
    .catch Ljava/lang/RuntimeException; {:try_start_a7 .. :try_end_a9} :catch_3d0
    .catchall {:try_start_a7 .. :try_end_a9} :catchall_3cc

    if-eq v12, v14, :cond_b0

    :try_start_ab
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iput-boolean v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z

    .line 145
    :cond_b0
    const/4 v14, 0x3

    if-nez p12, :cond_102

    if-eqz p1, :cond_102

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v17

    if-eqz v17, :cond_102

    .line 146
    move v6, v15

    .line 147
    :goto_bc
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v18

    const/16 v19, 0x9

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v9

    if-ge v6, v9, :cond_db

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_db

    add-int/lit8 v6, v6, 0x1

    goto :goto_bc

    .line 148
    :cond_db
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    if-ge v6, v9, :cond_104

    if-ge v4, v6, :cond_104

    .line 149
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 150
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iput v14, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 151
    const-string v2, "\u7b49\u5f85\u6b4c\u8bcd\u5f00\u59cb"

    .line 152
    nop

    .line 154
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/16 v9, 0xc

    goto :goto_109

    .line 145
    :cond_102
    const/16 v19, 0x9

    .line 157
    :cond_104
    move/from16 v9, p14

    move-object v6, v2

    move-object/from16 v2, p12

    :goto_109
    if-nez v2, :cond_132

    if-eqz p1, :cond_132

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v18

    if-eqz v18, :cond_132

    if-ltz v4, :cond_132

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v18

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v14

    if-ge v4, v14, :cond_132

    .line 158
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v14

    invoke-interface {v14, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_132

    move v14, v13

    move v13, v11

    goto :goto_134

    :cond_132
    move v14, v13

    move v13, v15

    .line 159
    :goto_134
    if-nez v2, :cond_1b3

    if-eqz p1, :cond_156

    if-ltz v4, :cond_156

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v20

    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_156

    .line 160
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1b3

    if-nez v13, :cond_1b3

    .line 161
    :cond_156
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 162
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    if-nez p1, :cond_163

    move v5, v3

    goto :goto_173

    :cond_163
    if-ltz v4, :cond_172

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lt v4, v5, :cond_170

    goto :goto_172

    .line 163
    :cond_170
    const/4 v5, 0x6

    goto :goto_173

    :cond_172
    :goto_172
    const/4 v5, 0x5

    :goto_173
    iput v5, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 164
    if-eqz p13, :cond_198

    if-nez p1, :cond_17b

    const/4 v2, 0x3

    goto :goto_17c

    :cond_17b
    move v2, v3

    :goto_17c
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 165
    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v4

    .line 164
    const/16 v6, 0x36

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, 0x0

    move-object/from16 p2, p13

    move/from16 p4, v2

    move-wide/from16 p6, v4

    move/from16 p3, v6

    move/from16 p5, v7

    move/from16 p8, v8

    move/from16 p9, v9

    invoke-virtual/range {p2 .. p9}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 166
    :cond_198
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    if-nez p1, :cond_19d

    const/4 v3, 0x3

    :cond_19d
    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    .line 167
    if-eqz p10, :cond_1a6

    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    goto :goto_1a9

    :cond_1a6
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V
    :try_end_1a9
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_ab .. :try_end_1a9} :catch_a1
    .catch Ljava/lang/RuntimeException; {:try_start_ab .. :try_end_1a9} :catch_9f
    .catchall {:try_start_ab .. :try_end_1a9} :catchall_3ff

    .line 168
    :goto_1a9
    nop

    .line 228
    :try_start_1aa
    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_1ad
    .catchall {:try_start_1aa .. :try_end_1ad} :catchall_46b

    .line 230
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 168
    return v15

    .line 171
    :cond_1b3
    if-eqz v2, :cond_1ca

    if-eqz v0, :cond_1b8

    goto :goto_1ca

    .line 173
    :cond_1b8
    :try_start_1b8
    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    if-eqz v5, :cond_1bf

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    .line 174
    :cond_1bf
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    invoke-direct {v1, v5, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {v1, v5, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V
    :try_end_1c9
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1b8 .. :try_end_1c9} :catch_a1
    .catch Ljava/lang/RuntimeException; {:try_start_1b8 .. :try_end_1c9} :catch_9f
    .catchall {:try_start_1b8 .. :try_end_1c9} :catchall_3ff

    goto :goto_1cd

    .line 171
    :cond_1ca
    :goto_1ca
    :try_start_1ca
    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    .line 176
    :goto_1cd
    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 177
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->expand:Landroid/view/View;

    invoke-direct {v1, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v5

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    invoke-direct {v1, v7}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v7
    :try_end_1dc
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1ca .. :try_end_1dc} :catch_3d2
    .catch Ljava/lang/RuntimeException; {:try_start_1ca .. :try_end_1dc} :catch_3d0
    .catchall {:try_start_1ca .. :try_end_1dc} :catchall_3cc

    .line 179
    if-eqz v12, :cond_23d

    if-nez v2, :cond_23d

    if-eqz v0, :cond_1ea

    :try_start_1e2
    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v3, v11, :cond_23d

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-gt v3, v8, :cond_23d

    .line 181
    :cond_1ea
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    invoke-direct {v1, v3, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 182
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v3, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 183
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v3

    .line 184
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v18

    if-lez v18, :cond_226

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v18

    if-gtz v18, :cond_207

    goto :goto_226

    .line 188
    :cond_207
    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v5, v5, 0x9

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x14

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 189
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Rect;->top:I

    add-int/lit8 v5, v5, -0x1e

    iget v7, v7, Landroid/graphics/Rect;->top:I

    add-int/lit8 v7, v7, -0x9

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 190
    goto :goto_25b

    .line 185
    :cond_226
    :goto_226
    const/16 v2, 0x1c

    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 186
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V
    :try_end_234
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1e2 .. :try_end_234} :catch_a1
    .catch Ljava/lang/RuntimeException; {:try_start_1e2 .. :try_end_234} :catch_9f
    .catchall {:try_start_1e2 .. :try_end_234} :catchall_3ff

    .line 228
    :try_start_234
    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_237
    .catchall {:try_start_234 .. :try_end_237} :catchall_46b

    .line 230
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 186
    return v15

    .line 191
    :cond_23d
    :try_start_23d
    iget v3, v5, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x9

    .line 192
    iget v5, v7, Landroid/graphics/Rect;->top:I

    add-int/lit8 v5, v5, -0x9

    .line 193
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->isShown()Z

    move-result v7
    :try_end_24b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_23d .. :try_end_24b} :catch_3d2
    .catch Ljava/lang/RuntimeException; {:try_start_23d .. :try_end_24b} :catch_3d0
    .catchall {:try_start_23d .. :try_end_24b} :catchall_3cc

    if-eqz v7, :cond_25b

    :try_start_24d
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v7}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Rect;->top:I

    add-int/lit8 v7, v7, -0x9

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5
    :try_end_25b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_24d .. :try_end_25b} :catch_a1
    .catch Ljava/lang/RuntimeException; {:try_start_24d .. :try_end_25b} :catch_9f
    .catchall {:try_start_24d .. :try_end_25b} :catchall_3ff

    .line 196
    :cond_25b
    :goto_25b
    :try_start_25b
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v7

    .line 197
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getWidth()I

    move-result v8

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v11

    sub-int/2addr v8, v11

    add-int/lit16 v11, v7, 0x222

    invoke-static {v8, v11}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 198
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v11

    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 199
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getHeight()I

    move-result v11
    :try_end_284
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_25b .. :try_end_284} :catch_3d2
    .catch Ljava/lang/RuntimeException; {:try_start_25b .. :try_end_284} :catch_3d0
    .catchall {:try_start_25b .. :try_end_284} :catchall_3cc

    move/from16 v21, v15

    :try_start_286
    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v15}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v15

    sub-int/2addr v11, v15

    invoke-static {v11, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 200
    if-eqz v12, :cond_296

    sub-int v11, v5, v3

    goto :goto_298

    :cond_296
    const/16 v11, 0x91

    :goto_298
    sub-int/2addr v5, v3

    invoke-static {v11, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 201
    if-eqz v14, :cond_2a4

    if-nez v12, :cond_2a4

    const/16 v11, 0x4b

    goto :goto_2a6

    :cond_2a4
    const/16 v11, 0x5a

    .line 202
    :goto_2a6
    if-le v8, v7, :cond_3a3

    if-ge v5, v11, :cond_2ad

    move v2, v10

    goto/16 :goto_3a4

    .line 207
    :cond_2ad
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    const/4 v14, 0x4

    invoke-direct {v1, v11, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 208
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {v1, v11, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 210
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v11}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getLeft()I

    move-result v11
    :try_end_2be
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_286 .. :try_end_2be} :catch_3c9
    .catch Ljava/lang/RuntimeException; {:try_start_286 .. :try_end_2be} :catch_3c7
    .catchall {:try_start_286 .. :try_end_2be} :catchall_3cc

    if-ne v11, v7, :cond_2e1

    :try_start_2c0
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v11}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getTop()I

    move-result v11

    if-ne v11, v3, :cond_2e1

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v11}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getRight()I

    move-result v11

    if-ne v11, v8, :cond_2e1

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 211
    invoke-virtual {v11}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getBottom()I

    move-result v11
    :try_end_2d6
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2c0 .. :try_end_2d6} :catch_2de
    .catch Ljava/lang/RuntimeException; {:try_start_2c0 .. :try_end_2d6} :catch_2db
    .catchall {:try_start_2c0 .. :try_end_2d6} :catchall_3ff

    add-int v15, v3, v5

    if-eq v11, v15, :cond_2ec

    goto :goto_2e1

    .line 224
    :catch_2db
    move-exception v0

    goto/16 :goto_3e1

    :catch_2de
    move-exception v0

    goto/16 :goto_3e1

    .line 211
    :cond_2e1
    :goto_2e1
    :try_start_2e1
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v11}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->cancelMotion()V

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    add-int/2addr v5, v3

    invoke-virtual {v11, v7, v3, v8, v5}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->layout(IIII)V
    :try_end_2ec
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2e1 .. :try_end_2ec} :catch_3c9
    .catch Ljava/lang/RuntimeException; {:try_start_2e1 .. :try_end_2ec} :catch_3c7
    .catchall {:try_start_2e1 .. :try_end_2ec} :catchall_3cc

    .line 212
    :cond_2ec
    if-eqz v2, :cond_321

    .line 213
    if-eqz p13, :cond_313

    .line 214
    :try_start_2f0
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2f8

    const/4 v3, 0x3

    goto :goto_2f9

    :cond_2f8
    move v3, v14

    :goto_2f9
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v7

    .line 213
    const/16 v0, 0x36

    const/4 v5, 0x0

    move-object/from16 p3, p13

    move/from16 p4, v0

    move/from16 p6, v3

    move/from16 p9, v4

    move/from16 p10, v5

    move-wide/from16 p7, v7

    move/from16 p5, v9

    invoke-virtual/range {p3 .. p10}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 215
    :cond_313
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v2, v6, v9}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setStatus(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_318
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2f0 .. :try_end_318} :catch_2de
    .catch Ljava/lang/RuntimeException; {:try_start_2f0 .. :try_end_318} :catch_2db
    .catchall {:try_start_2f0 .. :try_end_318} :catchall_3ff

    .line 228
    :try_start_318
    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_31b
    .catchall {:try_start_318 .. :try_end_31b} :catchall_46b

    .line 230
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 215
    return v21

    .line 217
    :cond_321
    :try_start_321
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 218
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;
    :try_end_32c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_321 .. :try_end_32c} :catch_3c9
    .catch Ljava/lang/RuntimeException; {:try_start_321 .. :try_end_32c} :catch_3c7
    .catchall {:try_start_321 .. :try_end_32c} :catchall_3cc

    move-object/from16 v3, p1

    move/from16 v4, p2

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move/from16 v9, p7

    move-object/from16 v14, p13

    move/from16 v17, v10

    const/4 v15, 0x1

    move-wide/from16 v10, p8

    :try_start_33d
    invoke-virtual/range {v2 .. v14}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setFrame(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZZLcom/hozonauto/netahome/dockcard/media/LyricFrame;)V

    .line 219
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iput v15, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->frame(J)V

    .line 220
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    const/16 v3, 0xa

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_358
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_33d .. :try_end_358} :catch_39f
    .catch Ljava/lang/RuntimeException; {:try_start_33d .. :try_end_358} :catch_39d
    .catchall {:try_start_33d .. :try_end_358} :catchall_399

    .line 221
    if-eqz p13, :cond_38c

    if-eqz v13, :cond_35d

    goto :goto_35f

    :cond_35d
    move/from16 v16, v15

    :goto_35f
    :try_start_35f
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 222
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v2

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transitioning()Z

    move-result v0

    .line 221
    const/16 v4, 0x36

    const/4 v5, 0x2

    move/from16 p9, p2

    move-object/from16 p3, p13

    move/from16 p10, v0

    move-wide/from16 p7, v2

    move/from16 p4, v4

    move/from16 p5, v5

    move/from16 p6, v16

    invoke-virtual/range {p3 .. p10}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V
    :try_end_37f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_35f .. :try_end_37f} :catch_387
    .catch Ljava/lang/RuntimeException; {:try_start_35f .. :try_end_37f} :catch_385
    .catchall {:try_start_35f .. :try_end_37f} :catchall_380

    goto :goto_38c

    .line 228
    :catchall_380
    move-exception v0

    move/from16 v15, v17

    goto/16 :goto_401

    .line 224
    :catch_385
    move-exception v0

    goto :goto_388

    :catch_387
    move-exception v0

    :goto_388
    move/from16 v10, v17

    goto/16 :goto_3e1

    .line 223
    :cond_38c
    :goto_38c
    xor-int/lit8 v0, v13, 0x1

    .line 228
    move/from16 v2, v17

    :try_start_390
    invoke-direct {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_393
    .catchall {:try_start_390 .. :try_end_393} :catchall_46b

    .line 230
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v2, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 223
    return v0

    .line 228
    :catchall_399
    move-exception v0

    move/from16 v2, v17

    goto :goto_3ce

    .line 224
    :catch_39d
    move-exception v0

    goto :goto_3a0

    :catch_39f
    move-exception v0

    :goto_3a0
    move/from16 v2, v17

    goto :goto_3c5

    .line 202
    :cond_3a3
    move v2, v10

    .line 203
    :goto_3a4
    if-gt v8, v7, :cond_3a9

    const/16 v3, 0x1a

    goto :goto_3ab

    .line 204
    :cond_3a9
    const/16 v3, 0x1b

    .line 203
    :goto_3ab
    :try_start_3ab
    invoke-direct {v1, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 205
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/4 v3, 0x6

    invoke-virtual {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V
    :try_end_3b7
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3ab .. :try_end_3b7} :catch_3c4
    .catch Ljava/lang/RuntimeException; {:try_start_3ab .. :try_end_3b7} :catch_3c2
    .catchall {:try_start_3ab .. :try_end_3b7} :catchall_3c0

    .line 228
    :try_start_3b7
    invoke-direct {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_3ba
    .catchall {:try_start_3b7 .. :try_end_3ba} :catchall_46b

    .line 230
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 205
    return v21

    .line 228
    :catchall_3c0
    move-exception v0

    goto :goto_3ce

    .line 224
    :catch_3c2
    move-exception v0

    goto :goto_3c5

    :catch_3c4
    move-exception v0

    :goto_3c5
    move v10, v2

    goto :goto_3e1

    :catch_3c7
    move-exception v0

    goto :goto_3ca

    :catch_3c9
    move-exception v0

    :goto_3ca
    move v2, v10

    goto :goto_3e1

    .line 228
    :catchall_3cc
    move-exception v0

    move v2, v10

    :goto_3ce
    move v15, v2

    goto :goto_401

    .line 224
    :catch_3d0
    move-exception v0

    goto :goto_3d3

    :catch_3d2
    move-exception v0

    :goto_3d3
    move v2, v10

    goto/16 :goto_a2

    .line 228
    :catchall_3d6
    move-exception v0

    move/from16 v21, v15

    goto :goto_401

    .line 224
    :catch_3da
    move-exception v0

    goto :goto_3dd

    :catch_3dc
    move-exception v0

    :goto_3dd
    move/from16 v21, v15

    move/from16 v10, v21

    .line 225
    :goto_3e1
    :try_start_3e1
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/16 v3, 0xf

    iput v3, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 226
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/16 v4, 0xd

    invoke-virtual {v2, v4}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    const-string v2, "host_geometry"

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3f6
    .catchall {:try_start_3e1 .. :try_end_3f6} :catchall_3ff

    .line 228
    :try_start_3f6
    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_3f9
    .catchall {:try_start_3f6 .. :try_end_3f9} :catchall_46b

    .line 230
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 226
    return v21

    .line 228
    :catchall_3ff
    move-exception v0

    move v15, v10

    :goto_401
    :try_start_401
    invoke-direct {v1, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 229
    throw v0

    .line 127
    :cond_405
    move v3, v8

    move/from16 v21, v15

    const/16 v4, 0xd

    const/16 v19, 0x9

    .line 129
    :goto_40c
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iget-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    if-eqz v6, :cond_414

    move v2, v7

    goto :goto_434

    :cond_414
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v6

    if-nez v6, :cond_41e

    move v2, v3

    goto :goto_434

    .line 130
    :cond_41e
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->isShown()Z

    move-result v3

    if-nez v3, :cond_427

    goto :goto_434

    :cond_427
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_432

    const/16 v2, 0x8

    goto :goto_434

    :cond_432
    move/from16 v2, v19

    :goto_434
    iput v2, v5, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 131
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 132
    if-eqz p13, :cond_45c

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
    :cond_45c
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V
    :try_end_465
    .catchall {:try_start_401 .. :try_end_465} :catchall_46b

    .line 230
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 133
    return v21

    .line 230
    :catchall_46b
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

    .line 268
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    if-eqz v0, :cond_1a

    .line 269
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 270
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    .line 272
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

    .line 273
    :cond_3e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 274
    return-void
.end method

.method static source()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 343
    const-string v0, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 344
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 345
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

    .line 356
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 357
    if-nez p0, :cond_b

    const-string p0, ""

    return-object p0

    .line 358
    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x800

    if-gt p1, v0, :cond_14

    .line 359
    return-object p0

    .line 358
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

    .line 362
    const-string v0, "getTitle"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 363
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

    .line 364
    :cond_19
    const-string v0, "getDuration"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->longValue()J

    move-result-wide v0

    .line 365
    move-wide v2, v0

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const-string v0, "getId"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 366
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

    .line 365
    return-object v1

    .line 363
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

    .line 295
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    if-eqz v0, :cond_5

    return-void

    .line 296
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->stop(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V

    .line 297
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    .line 298
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    .line 299
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 300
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

    .line 301
    :cond_31
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setHealthOwner(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 302
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    .line 303
    if-eqz p1, :cond_54

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 304
    :cond_54
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 305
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

    .line 309
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setTextColors(II)V

    .line 310
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 311
    const/4 v0, 0x1

    return v0
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 313
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 314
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

    .line 265
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    return-void
.end method

.method retainsRestDocument(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;J)Z
    .registers 9

    .line 235
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 236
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

    .line 237
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v1

    if-eqz v1, :cond_4e

    const-wide/16 v1, 0x0

    cmp-long v1, p4, v1

    if-ltz v1, :cond_4e

    if-eqz p2, :cond_4e

    if-eqz p3, :cond_4e

    if-eqz v0, :cond_4e

    .line 238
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

    .line 236
    :goto_4f
    return p1
.end method
