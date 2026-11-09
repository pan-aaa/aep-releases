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

    .line 186
    if-eqz p1, :cond_22

    .line 187
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    if-nez p1, :cond_12

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    .line 188
    :cond_12
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_34

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_34

    .line 189
    :cond_22
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    if-eqz p1, :cond_34

    .line 190
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    .line 192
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

    .line 260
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

    .line 263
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

    .line 279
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

    .line 280
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->manager()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    return-void
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 255
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 256
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 257
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V
    .registers 4

    .line 174
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p2

    .line 175
    const/16 v0, 0xc

    invoke-static {v0, p2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 176
    invoke-static {v0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 177
    return-void
.end method

.method static manager()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 266
    const-string v0, "com.hozonauto.netahome.dockcard.media.MediaManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 267
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 266
    return-object v0
.end method

.method static media(I)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 275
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

    .line 276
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

    .line 206
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1a

    .line 207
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

    .line 209
    :cond_1a
    if-eqz p1, :cond_46

    .line 210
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

    .line 211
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

    .line 213
    :cond_46
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    const/4 v2, 0x4

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 214
    const/4 v0, 0x0

    if-nez p1, :cond_55

    goto :goto_56

    :cond_55
    move v2, v0

    .line 215
    :goto_56
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->small:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->thumbnail:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 216
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 218
    if-eqz p2, :cond_82

    if-eqz p1, :cond_78

    iget p2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt p2, v1, :cond_82

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    const/16 p2, 0xa

    if-gt p1, p2, :cond_82

    .line 219
    :cond_78
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 221
    :cond_82
    return-void
.end method

.method private override(Landroid/view/View;I)V
    .registers 5

    .line 180
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-ne v0, p2, :cond_7

    return-void

    .line 181
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 182
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 183
    return-void
.end method

.method private present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/String;)Z
    .registers 31

    .line 89
    move-object/from16 v1, p0

    move/from16 v4, p2

    move-object/from16 v0, p11

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    const/4 v13, 0x0

    if-nez v2, :cond_274

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_274

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->isShown()Z

    move-result v2

    if-eqz v2, :cond_274

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_274

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    .line 90
    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_2f

    move/from16 v17, v13

    goto/16 :goto_276

    .line 94
    :cond_2f
    nop

    .line 95
    nop

    .line 97
    :try_start_31
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->big()Z

    move-result v12
    :try_end_35
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_31 .. :try_end_35} :catch_258
    .catch Ljava/lang/RuntimeException; {:try_start_31 .. :try_end_35} :catch_256
    .catchall {:try_start_31 .. :try_end_35} :catchall_252

    .line 98
    nop

    .line 99
    xor-int/lit8 v14, v12, 0x1

    const/16 v15, 0xa

    const/4 v2, 0x1

    if-eqz v0, :cond_4e

    :try_start_3d
    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v3, v2, :cond_45

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-le v3, v15, :cond_4e

    :cond_45
    move v3, v2

    goto :goto_4f

    .line 166
    :catch_47
    move-exception v0

    goto :goto_4a

    :catch_49
    move-exception v0

    :goto_4a
    move/from16 v17, v13

    goto/16 :goto_25d

    .line 99
    :cond_4e
    move v3, v13

    .line 100
    :goto_4f
    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z

    if-eq v12, v5, :cond_58

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iput-boolean v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z

    .line 103
    :cond_58
    const/16 v5, 0xb

    if-nez p12, :cond_a2

    if-eqz p1, :cond_a2

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v6

    if-eqz v6, :cond_a2

    .line 104
    move v6, v13

    .line 105
    :goto_65
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_82

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_82

    add-int/lit8 v6, v6, 0x1

    goto :goto_65

    .line 106
    :cond_82
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_a2

    if-ge v4, v6, :cond_a2

    .line 107
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 108
    const-string v7, "\u7b49\u5f85\u6b4c\u8bcd\u5f00\u59cb"

    .line 110
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;
    :try_end_a1
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3d .. :try_end_a1} :catch_49
    .catch Ljava/lang/RuntimeException; {:try_start_3d .. :try_end_a1} :catch_47
    .catchall {:try_start_3d .. :try_end_a1} :catchall_26e

    goto :goto_a6

    .line 113
    :cond_a2
    const-string v6, ""

    move-object/from16 v7, p12

    :goto_a6
    if-nez v7, :cond_e0

    if-eqz p1, :cond_c6

    if-ltz v4, :cond_c6

    :try_start_ac
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v4, v8, :cond_c6

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_e0

    .line 114
    :cond_c6
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    invoke-static {v5, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 115
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    .line 116
    if-eqz p10, :cond_d8

    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    goto :goto_db

    :cond_d8
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V
    :try_end_db
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_ac .. :try_end_db} :catch_49
    .catch Ljava/lang/RuntimeException; {:try_start_ac .. :try_end_db} :catch_47
    .catchall {:try_start_ac .. :try_end_db} :catchall_26e

    .line 117
    :goto_db
    nop

    .line 169
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 117
    return v13

    .line 120
    :cond_e0
    const/4 v5, 0x4

    if-eqz v7, :cond_f8

    if-eqz v0, :cond_e6

    goto :goto_f8

    .line 122
    :cond_e6
    :try_start_e6
    iget-boolean v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    if-eqz v8, :cond_ed

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    .line 123
    :cond_ed
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    invoke-direct {v1, v8, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {v1, v8, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    goto :goto_fb

    .line 120
    :cond_f8
    :goto_f8
    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    .line 125
    :goto_fb
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 126
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->expand:Landroid/view/View;

    invoke-direct {v1, v8}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v8

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    invoke-direct {v1, v9}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v9

    .line 128
    if-eqz v12, :cond_165

    if-nez v7, :cond_165

    if-eqz v0, :cond_118

    iget v10, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v10, v2, :cond_165

    iget v10, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-gt v10, v15, :cond_165

    .line 130
    :cond_118
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    invoke-direct {v1, v10, v13}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 131
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v10, v13}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 132
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v10

    .line 133
    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v11

    if-lez v11, :cond_154

    invoke-virtual {v10}, Landroid/graphics/Rect;->width()I

    move-result v11

    if-gtz v11, :cond_135

    goto :goto_154

    .line 137
    :cond_135
    iget v8, v8, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v8, v8, 0x9

    iget v10, v10, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v10, v10, 0x14

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 138
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->top:I

    add-int/lit8 v10, v10, -0x1e

    iget v9, v9, Landroid/graphics/Rect;->top:I

    add-int/lit8 v9, v9, -0x9

    invoke-static {v10, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 139
    goto :goto_183

    .line 134
    :cond_154
    :goto_154
    const/16 v2, 0x1c

    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 135
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V
    :try_end_161
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_e6 .. :try_end_161} :catch_49
    .catch Ljava/lang/RuntimeException; {:try_start_e6 .. :try_end_161} :catch_47
    .catchall {:try_start_e6 .. :try_end_161} :catchall_26e

    .line 169
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 135
    return v13

    .line 140
    :cond_165
    :try_start_165
    iget v8, v8, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v8, v8, 0x9

    .line 141
    iget v9, v9, Landroid/graphics/Rect;->top:I

    add-int/lit8 v9, v9, -0x9

    .line 142
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->isShown()Z

    move-result v10

    if-eqz v10, :cond_183

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->top:I

    add-int/lit8 v10, v10, -0x9

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 145
    :cond_183
    :goto_183
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v10

    .line 146
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getWidth()I

    move-result v11

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v2

    sub-int/2addr v11, v2

    add-int/lit16 v2, v10, 0x222

    invoke-static {v11, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 147
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v11

    invoke-static {v11, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 148
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getHeight()I

    move-result v11
    :try_end_1ac
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_165 .. :try_end_1ac} :catch_49
    .catch Ljava/lang/RuntimeException; {:try_start_165 .. :try_end_1ac} :catch_47
    .catchall {:try_start_165 .. :try_end_1ac} :catchall_26e

    move/from16 v17, v13

    :try_start_1ae
    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v13}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v13

    sub-int/2addr v11, v13

    invoke-static {v11, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 149
    if-eqz v12, :cond_1be

    sub-int v11, v9, v8

    goto :goto_1c0

    :cond_1be
    const/16 v11, 0x91

    :goto_1c0
    sub-int/2addr v9, v8

    invoke-static {v11, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 150
    if-eqz v3, :cond_1cc

    if-nez v12, :cond_1cc

    const/16 v3, 0x4b

    goto :goto_1ce

    :cond_1cc
    const/16 v3, 0x5a

    .line 151
    :goto_1ce
    if-le v2, v10, :cond_238

    if-ge v9, v3, :cond_1d3

    goto :goto_238

    .line 156
    :cond_1d3
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    invoke-direct {v1, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 157
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {v1, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 159
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getLeft()I

    move-result v3

    if-ne v3, v10, :cond_1ff

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getTop()I

    move-result v3

    if-ne v3, v8, :cond_1ff

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getRight()I

    move-result v3

    if-ne v3, v2, :cond_1ff

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 160
    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getBottom()I

    move-result v3

    add-int v5, v8, v9

    if-eq v3, v5, :cond_205

    :cond_1ff
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    add-int/2addr v9, v8

    invoke-virtual {v3, v10, v8, v2, v9}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->layout(IIII)V

    .line 161
    :cond_205
    if-eqz v7, :cond_210

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v7, v6}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setStatus(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_20c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1ae .. :try_end_20c} :catch_250
    .catch Ljava/lang/RuntimeException; {:try_start_1ae .. :try_end_20c} :catch_24e
    .catchall {:try_start_1ae .. :try_end_20c} :catchall_26e

    .line 169
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 161
    return v17

    .line 162
    :cond_210
    :try_start_210
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 163
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v3

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move/from16 v9, p7

    move-wide/from16 v10, p8

    const/16 v16, 0x1

    invoke-virtual/range {v2 .. v12}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setFrame(Ljava/util/List;IJJZJZ)V

    .line 164
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    invoke-static {v15, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_233
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_210 .. :try_end_233} :catch_250
    .catch Ljava/lang/RuntimeException; {:try_start_210 .. :try_end_233} :catch_24e
    .catchall {:try_start_210 .. :try_end_233} :catchall_26e

    .line 165
    nop

    .line 169
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 165
    return v16

    .line 152
    :cond_238
    :goto_238
    if-gt v2, v10, :cond_23d

    const/16 v2, 0x1a

    goto :goto_23f

    .line 153
    :cond_23d
    const/16 v2, 0x1b

    .line 152
    :goto_23f
    :try_start_23f
    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 154
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V
    :try_end_24a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_23f .. :try_end_24a} :catch_250
    .catch Ljava/lang/RuntimeException; {:try_start_23f .. :try_end_24a} :catch_24e
    .catchall {:try_start_23f .. :try_end_24a} :catchall_26e

    .line 169
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 154
    return v17

    .line 166
    :catch_24e
    move-exception v0

    goto :goto_25d

    :catch_250
    move-exception v0

    goto :goto_25d

    .line 169
    :catchall_252
    move-exception v0

    move/from16 v17, v13

    goto :goto_270

    .line 166
    :catch_256
    move-exception v0

    goto :goto_259

    :catch_258
    move-exception v0

    :goto_259
    move/from16 v17, v13

    move/from16 v14, v17

    .line 167
    :goto_25d
    :try_start_25d
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    const-string v2, "host_geometry"

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_26a
    .catchall {:try_start_25d .. :try_end_26a} :catchall_26e

    .line 169
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 167
    return v17

    .line 169
    :catchall_26e
    move-exception v0

    move v13, v14

    :goto_270
    invoke-direct {v1, v13}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 170
    throw v0

    .line 89
    :cond_274
    move/from16 v17, v13

    .line 91
    :goto_276
    const/16 v2, 0xd

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 92
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    return v17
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

    .line 197
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    if-eqz v0, :cond_1a

    .line 198
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    .line 201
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

    .line 202
    :cond_3e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 203
    return-void
.end method

.method static source()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 270
    const-string v0, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 271
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 272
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

    .line 283
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 284
    if-nez p0, :cond_b

    const-string p0, ""

    return-object p0

    .line 285
    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x800

    if-gt p1, v0, :cond_14

    .line 286
    return-object p0

    .line 285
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

    .line 289
    const-string v0, "getTitle"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 290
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

    .line 291
    :cond_19
    const-string v0, "getDuration"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->longValue()J

    move-result-wide v0

    .line 292
    move-wide v2, v0

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const-string v0, "getId"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 293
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

    .line 292
    return-object v1

    .line 290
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

    .line 224
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    if-eqz v0, :cond_5

    return-void

    .line 225
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    .line 226
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    .line 227
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 228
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

    .line 229
    :cond_2a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    .line 230
    if-eqz p1, :cond_47

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 231
    :cond_47
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 232
    return-void
.end method

.method public onPreDraw()Z
    .registers 4

    .line 236
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setTextColors(II)V

    .line 237
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 238
    const/4 v0, 0x1

    return v0
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 240
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 241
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

    .line 194
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    return-void
.end method
