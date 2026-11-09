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

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    .line 33
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    .line 34
    const-string v0, "mDockCardItemMediaBinding"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 35
    const-string v1, "getRoot"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    .line 36
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "isBigMusicCard"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->bigField:Ljava/lang/reflect/Field;

    .line 37
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->bigField:Ljava/lang/reflect/Field;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 38
    const-string p1, "dock_card_cl_type_expand"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->expand:Landroid/view/View;

    .line 39
    const-string p1, "rl_music_progress"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    .line 40
    const-string p1, "dock_card_cl_play_panel"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    .line 41
    const-string p1, "media_cover_view"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    .line 42
    const-string p1, "dock_card_media_cover"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    .line 43
    const-string p1, "lyric_view"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    .line 44
    const-string p1, "lyric_progress_bar"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    .line 45
    const-string p1, "rl_small_content"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->small:Landroid/view/View;

    .line 46
    const-string p1, "iv_small_cover"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->thumbnail:Landroid/view/View;

    .line 47
    const-string p1, "dock_card_media_empty"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    .line 48
    const-string p1, "tv_music_title"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    .line 49
    const-string p1, "tv_music_subtitle"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    .line 50
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 51
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setTextColors(II)V

    .line 52
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    .line 53
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 54
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 55
    return-void
.end method

.method private applyProgressPolicy(Z)V
    .registers 3

    .line 179
    if-eqz p1, :cond_22

    .line 180
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    if-nez p1, :cond_12

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    .line 181
    :cond_12
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_34

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_34

    .line 182
    :cond_22
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    if-eqz p1, :cond_34

    .line 183
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    .line 185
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

    .line 253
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

    .line 71
    const/4 v0, 0x2

    new-array v1, v0, [I

    new-array v0, v0, [I

    .line 72
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 73
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 74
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

    .line 75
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

    .line 74
    return-object v2
.end method

.method static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 256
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

    .line 272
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

    .line 273
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->manager()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    return-void
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 248
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 249
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 250
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V
    .registers 4

    .line 167
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p2

    .line 168
    const/16 v0, 0xc

    invoke-static {v0, p2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 169
    invoke-static {v0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 170
    return-void
.end method

.method static manager()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 259
    const-string v0, "com.hozonauto.netahome.dockcard.media.MediaManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 260
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 259
    return-object v0
.end method

.method static media(I)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 268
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

    .line 269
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

    .line 199
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1a

    .line 200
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

    .line 202
    :cond_1a
    if-eqz p1, :cond_46

    .line 203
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

    .line 204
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

    .line 206
    :cond_46
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    const/4 v2, 0x4

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 207
    const/4 v0, 0x0

    if-nez p1, :cond_55

    goto :goto_56

    :cond_55
    move v2, v0

    .line 208
    :goto_56
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->small:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->thumbnail:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 209
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 211
    if-eqz p2, :cond_82

    if-eqz p1, :cond_78

    iget p2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt p2, v1, :cond_82

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    const/16 p2, 0xa

    if-gt p1, p2, :cond_82

    .line 212
    :cond_78
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 214
    :cond_82
    return-void
.end method

.method private override(Landroid/view/View;I)V
    .registers 5

    .line 173
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-ne v0, p2, :cond_7

    return-void

    .line 174
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 175
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 176
    return-void
.end method

.method private present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/String;)Z
    .registers 30

    .line 89
    move-object/from16 v1, p0

    move/from16 v4, p2

    move-object/from16 v0, p11

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    const/4 v13, 0x0

    if-nez v2, :cond_231

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_231

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->isShown()Z

    move-result v2

    if-eqz v2, :cond_231

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_231

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    .line 90
    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_2d

    goto/16 :goto_231

    .line 94
    :cond_2d
    nop

    .line 96
    :try_start_2e
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->big()Z

    move-result v12
    :try_end_32
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2e .. :try_end_32} :catch_218
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_32} :catch_216
    .catchall {:try_start_2e .. :try_end_32} :catchall_214

    .line 97
    nop

    .line 98
    xor-int/lit8 v14, v12, 0x1

    const/16 v15, 0xa

    const/4 v2, 0x1

    if-eqz v0, :cond_4a

    :try_start_3a
    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v3, v2, :cond_42

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-le v3, v15, :cond_4a

    :cond_42
    move v3, v2

    goto :goto_4b

    .line 159
    :catch_44
    move-exception v0

    goto/16 :goto_21a

    :catch_47
    move-exception v0

    goto/16 :goto_21a

    .line 98
    :cond_4a
    move v3, v13

    .line 99
    :goto_4b
    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z

    if-eq v12, v5, :cond_54

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iput-boolean v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z

    .line 102
    :cond_54
    const/16 v5, 0xb

    if-nez p12, :cond_6c

    if-eqz p1, :cond_6c

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v6

    if-eqz v6, :cond_6c

    if-gez v4, :cond_6c

    .line 103
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 104
    const-string v6, "\u7b49\u5f85\u6b4c\u8bcd\u5f00\u59cb"

    goto :goto_6e

    .line 106
    :cond_6c
    move-object/from16 v6, p12

    :goto_6e
    if-nez v6, :cond_a8

    if-eqz p1, :cond_8e

    if-ltz v4, :cond_8e

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v4, v7, :cond_8e

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_a8

    .line 107
    :cond_8e
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    invoke-static {v5, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 108
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    .line 109
    if-eqz p10, :cond_a0

    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    goto :goto_a3

    :cond_a0
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V
    :try_end_a3
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3a .. :try_end_a3} :catch_47
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_a3} :catch_44
    .catchall {:try_start_3a .. :try_end_a3} :catchall_22b

    .line 110
    :goto_a3
    nop

    .line 162
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 110
    return v13

    .line 113
    :cond_a8
    const/4 v5, 0x4

    if-eqz v6, :cond_c0

    if-eqz v0, :cond_ae

    goto :goto_c0

    .line 115
    :cond_ae
    :try_start_ae
    iget-boolean v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    if-eqz v7, :cond_b5

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    .line 116
    :cond_b5
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    invoke-direct {v1, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {v1, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    goto :goto_c3

    .line 113
    :cond_c0
    :goto_c0
    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    .line 118
    :goto_c3
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 119
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->expand:Landroid/view/View;

    invoke-direct {v1, v7}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v7

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    invoke-direct {v1, v8}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v8

    .line 121
    if-eqz v12, :cond_12d

    if-nez v6, :cond_12d

    if-eqz v0, :cond_e0

    iget v9, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v9, v2, :cond_12d

    iget v9, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-gt v9, v15, :cond_12d

    .line 123
    :cond_e0
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    invoke-direct {v1, v9, v13}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 124
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v9, v13}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 125
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v9}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v9

    .line 126
    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v10

    if-lez v10, :cond_11c

    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v10

    if-gtz v10, :cond_fd

    goto :goto_11c

    .line 130
    :cond_fd
    iget v7, v7, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v7, v7, 0x9

    iget v9, v9, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v9, v9, 0x14

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 131
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v9}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v9

    iget v9, v9, Landroid/graphics/Rect;->top:I

    add-int/lit8 v9, v9, -0x1e

    iget v8, v8, Landroid/graphics/Rect;->top:I

    add-int/lit8 v8, v8, -0x9

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 132
    goto :goto_14b

    .line 127
    :cond_11c
    :goto_11c
    const/16 v2, 0x1c

    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 128
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V
    :try_end_129
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_ae .. :try_end_129} :catch_47
    .catch Ljava/lang/RuntimeException; {:try_start_ae .. :try_end_129} :catch_44
    .catchall {:try_start_ae .. :try_end_129} :catchall_22b

    .line 162
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 128
    return v13

    .line 133
    :cond_12d
    :try_start_12d
    iget v7, v7, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v7, v7, 0x9

    .line 134
    iget v8, v8, Landroid/graphics/Rect;->top:I

    add-int/lit8 v8, v8, -0x9

    .line 135
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->isShown()Z

    move-result v9

    if-eqz v9, :cond_14b

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v9}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v9

    iget v9, v9, Landroid/graphics/Rect;->top:I

    add-int/lit8 v9, v9, -0x9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 138
    :cond_14b
    :goto_14b
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v9}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v9

    .line 139
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getWidth()I

    move-result v10

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v11

    sub-int/2addr v10, v11

    add-int/lit16 v11, v9, 0x222

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 140
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v11

    invoke-static {v11, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 141
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getHeight()I

    move-result v11

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v11, v2

    invoke-static {v11, v8}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 142
    if-eqz v12, :cond_184

    sub-int v8, v2, v7

    goto :goto_186

    :cond_184
    const/16 v8, 0x91

    :goto_186
    sub-int/2addr v2, v7

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 143
    if-eqz v3, :cond_192

    if-nez v12, :cond_192

    const/16 v3, 0x4b

    goto :goto_194

    :cond_192
    const/16 v3, 0x5a

    .line 144
    :goto_194
    if-le v10, v9, :cond_1fe

    if-ge v2, v3, :cond_199

    goto :goto_1fe

    .line 149
    :cond_199
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    invoke-direct {v1, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 150
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {v1, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 152
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getLeft()I

    move-result v3

    if-ne v3, v9, :cond_1c5

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getTop()I

    move-result v3

    if-ne v3, v7, :cond_1c5

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getRight()I

    move-result v3

    if-ne v3, v10, :cond_1c5

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 153
    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getBottom()I

    move-result v3

    add-int v5, v7, v2

    if-eq v3, v5, :cond_1cb

    :cond_1c5
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    add-int/2addr v2, v7

    invoke-virtual {v3, v9, v7, v10, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->layout(IIII)V

    .line 154
    :cond_1cb
    if-eqz v6, :cond_1d6

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v6}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setStatus(Ljava/lang/String;)V
    :try_end_1d2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_12d .. :try_end_1d2} :catch_47
    .catch Ljava/lang/RuntimeException; {:try_start_12d .. :try_end_1d2} :catch_44
    .catchall {:try_start_12d .. :try_end_1d2} :catchall_22b

    .line 162
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 154
    return v13

    .line 155
    :cond_1d6
    :try_start_1d6
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 156
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v3

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move/from16 v9, p7

    move-wide/from16 v10, p8

    const/16 v16, 0x1

    invoke-virtual/range {v2 .. v12}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setFrame(Ljava/util/List;IJJZJZ)V

    .line 157
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    invoke-static {v15, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_1f9
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1d6 .. :try_end_1f9} :catch_47
    .catch Ljava/lang/RuntimeException; {:try_start_1d6 .. :try_end_1f9} :catch_44
    .catchall {:try_start_1d6 .. :try_end_1f9} :catchall_22b

    .line 158
    nop

    .line 162
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 158
    return v16

    .line 145
    :cond_1fe
    :goto_1fe
    if-gt v10, v9, :cond_203

    const/16 v2, 0x1a

    goto :goto_205

    .line 146
    :cond_203
    const/16 v2, 0x1b

    .line 145
    :goto_205
    :try_start_205
    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 147
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V
    :try_end_210
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_205 .. :try_end_210} :catch_47
    .catch Ljava/lang/RuntimeException; {:try_start_205 .. :try_end_210} :catch_44
    .catchall {:try_start_205 .. :try_end_210} :catchall_22b

    .line 162
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 147
    return v13

    .line 162
    :catchall_214
    move-exception v0

    goto :goto_22d

    .line 159
    :catch_216
    move-exception v0

    goto :goto_219

    :catch_218
    move-exception v0

    :goto_219
    move v14, v13

    .line 160
    :goto_21a
    :try_start_21a
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    const-string v2, "host_geometry"

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_227
    .catchall {:try_start_21a .. :try_end_227} :catchall_22b

    .line 162
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 160
    return v13

    .line 162
    :catchall_22b
    move-exception v0

    move v13, v14

    :goto_22d
    invoke-direct {v1, v13}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 163
    throw v0

    .line 91
    :cond_231
    :goto_231
    const/16 v2, 0xd

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 92
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    return v13
.end method

.method private required(Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 58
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

    .line 59
    if-nez v0, :cond_1a

    const/4 v0, 0x0

    goto :goto_20

    :cond_1a
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 60
    :goto_20
    if-eqz v0, :cond_23

    .line 61
    return-object v0

    .line 60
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

    .line 190
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    if-eqz v0, :cond_1a

    .line 191
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 192
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    .line 194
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

    .line 195
    :cond_3e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 196
    return-void
.end method

.method static source()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 263
    const-string v0, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 264
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 265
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

    .line 276
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 277
    if-nez p0, :cond_b

    const-string p0, ""

    return-object p0

    .line 278
    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x800

    if-gt p1, v0, :cond_14

    .line 279
    return-object p0

    .line 278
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

    .line 282
    const-string v0, "getTitle"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 283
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

    .line 284
    :cond_19
    const-string v0, "getDuration"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->longValue()J

    move-result-wide v0

    .line 285
    move-wide v2, v0

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const-string v0, "getId"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 286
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

    .line 285
    return-object v1

    .line 283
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

    .line 65
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 66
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

    .line 217
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    if-eqz v0, :cond_5

    return-void

    .line 218
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    .line 219
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    .line 220
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 221
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 222
    :cond_2a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    .line 223
    if-eqz p1, :cond_47

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 224
    :cond_47
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 225
    return-void
.end method

.method public onPreDraw()Z
    .registers 4

    .line 229
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setTextColors(II)V

    .line 230
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 231
    const/4 v0, 0x1

    return v0
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 233
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 234
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V

    return-void
.end method

.method present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z
    .registers 25

    .line 80
    const/4 v12, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move/from16 v7, p7

    move-wide/from16 v8, p8

    move/from16 v10, p10

    move-object/from16 v11, p11

    invoke-direct/range {v0 .. v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method presentStatus(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V
    .registers 16

    .line 84
    const-wide/16 v8, -0x1

    const/4 v10, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v12, p1

    move-object v11, p2

    invoke-direct/range {v0 .. v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/String;)Z

    .line 85
    return-void
.end method

.method restore()V
    .registers 2

    .line 187
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    return-void
.end method
