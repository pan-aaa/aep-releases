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

    .line 31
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
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    .line 33
    const-string v0, "mDockCardItemMediaBinding"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 34
    const-string v1, "getRoot"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    .line 35
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "isBigMusicCard"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->bigField:Ljava/lang/reflect/Field;

    .line 36
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->bigField:Ljava/lang/reflect/Field;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 37
    const-string p1, "dock_card_cl_type_expand"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->expand:Landroid/view/View;

    .line 38
    const-string p1, "rl_music_progress"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    .line 39
    const-string p1, "dock_card_cl_play_panel"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    .line 40
    const-string p1, "media_cover_view"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    .line 41
    const-string p1, "dock_card_media_cover"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    .line 42
    const-string p1, "lyric_view"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    .line 43
    const-string p1, "lyric_progress_bar"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    .line 44
    const-string p1, "rl_small_content"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->small:Landroid/view/View;

    .line 45
    const-string p1, "iv_small_cover"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->thumbnail:Landroid/view/View;

    .line 46
    const-string p1, "dock_card_media_empty"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    .line 47
    const-string p1, "tv_music_title"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    .line 48
    const-string p1, "tv_music_subtitle"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    .line 49
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 50
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setTextColors(II)V

    .line 51
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    .line 52
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 53
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 54
    return-void
.end method

.method static attached(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 216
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

    .line 70
    const/4 v0, 0x2

    new-array v1, v0, [I

    new-array v0, v0, [I

    .line 71
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 72
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 73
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

    .line 74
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

    .line 73
    return-object v2
.end method

.method static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 219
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

    .line 235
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

    .line 236
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->manager()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    return-void
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 211
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 212
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 213
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V
    .registers 4

    .line 141
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p2

    .line 142
    const/16 v0, 0xc

    invoke-static {v0, p2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 143
    invoke-static {v0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 144
    return-void
.end method

.method static manager()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 222
    const-string v0, "com.hozonauto.netahome.dockcard.media.MediaManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 223
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 222
    return-object v0
.end method

.method static media(I)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 231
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

    .line 232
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

    .line 162
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1a

    .line 163
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    .line 165
    :cond_1a
    if-eqz p1, :cond_46

    .line 166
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

    .line 167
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

    .line 169
    :cond_46
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    const/4 v2, 0x4

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 170
    const/4 v0, 0x0

    if-nez p1, :cond_55

    goto :goto_56

    :cond_55
    move v2, v0

    .line 171
    :goto_56
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->small:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->thumbnail:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 172
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 174
    if-eqz p2, :cond_82

    if-eqz p1, :cond_78

    iget p2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt p2, v1, :cond_82

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    const/16 p2, 0xa

    if-gt p1, p2, :cond_82

    .line 175
    :cond_78
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 177
    :cond_82
    return-void
.end method

.method private override(Landroid/view/View;I)V
    .registers 5

    .line 147
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-ne v0, p2, :cond_7

    return-void

    .line 148
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 150
    return-void
.end method

.method private required(Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 57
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

    .line 58
    if-nez v0, :cond_1a

    const/4 v0, 0x0

    goto :goto_20

    :cond_1a
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 59
    :goto_20
    if-eqz v0, :cond_23

    .line 60
    return-object v0

    .line 59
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

.method static source()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 226
    const-string v0, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 227
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 228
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

    .line 239
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 240
    if-nez p0, :cond_b

    const-string p0, ""

    return-object p0

    .line 241
    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x800

    if-gt p1, v0, :cond_14

    .line 242
    return-object p0

    .line 241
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

    .line 245
    const-string v0, "getTitle"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 246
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

    .line 247
    :cond_19
    const-string v0, "getDuration"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->longValue()J

    move-result-wide v0

    .line 248
    move-wide v2, v0

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const-string v0, "getId"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 249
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

    .line 248
    return-object v1

    .line 246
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

    .line 64
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 65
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

    .line 180
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    if-eqz v0, :cond_5

    return-void

    .line 181
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    .line 182
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    .line 183
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 184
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

    .line 185
    :cond_2a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    .line 186
    if-eqz p1, :cond_47

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 187
    :cond_47
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 188
    return-void
.end method

.method public onPreDraw()Z
    .registers 4

    .line 192
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setTextColors(II)V

    .line 193
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 194
    const/4 v0, 0x1

    return v0
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 196
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 197
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V

    return-void
.end method

.method present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z
    .registers 28

    .line 79
    move-object/from16 v1, p0

    move/from16 v4, p2

    move-object/from16 v0, p11

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    const/4 v13, 0x0

    if-nez v2, :cond_1cc

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_1cc

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->isShown()Z

    move-result v2

    if-eqz v2, :cond_1cc

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_1cc

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    .line 80
    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_2d

    goto/16 :goto_1cc

    .line 85
    :cond_2d
    :try_start_2d
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->big()Z

    move-result v12

    .line 86
    const/16 v14, 0xa

    const/4 v15, 0x1

    if-eqz v0, :cond_40

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v2, v15, :cond_3e

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-le v2, v14, :cond_40

    :cond_3e
    move v2, v15

    goto :goto_41

    :cond_40
    move v2, v13

    .line 87
    :goto_41
    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z

    if-eq v12, v3, :cond_4a

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iput-boolean v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z

    .line 88
    :cond_4a
    if-eqz p1, :cond_1a3

    if-ltz v4, :cond_1a3

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v4, v3, :cond_1a3

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6a

    goto/16 :goto_1a3

    .line 95
    :cond_6a
    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    .line 96
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->expand:Landroid/view/View;

    invoke-direct {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v3

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    invoke-direct {v1, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v5

    .line 98
    if-eqz v12, :cond_cf

    if-eqz v0, :cond_85

    iget v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v6, v15, :cond_cf

    iget v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-gt v6, v14, :cond_cf

    .line 100
    :cond_85
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    invoke-direct {v1, v6, v13}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 101
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v6, v13}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 102
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v6

    .line 103
    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v7

    if-lez v7, :cond_c1

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v7

    if-gtz v7, :cond_a2

    goto :goto_c1

    .line 107
    :cond_a2
    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x9

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v6, v6, 0x14

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 108
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Rect;->top:I

    add-int/lit8 v6, v6, -0x1e

    iget v5, v5, Landroid/graphics/Rect;->top:I

    add-int/lit8 v5, v5, -0x9

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 109
    goto :goto_ed

    .line 104
    :cond_c1
    :goto_c1
    const/16 v2, 0x1c

    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 105
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    return v13

    .line 110
    :cond_cf
    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x9

    .line 111
    iget v5, v5, Landroid/graphics/Rect;->top:I

    add-int/lit8 v5, v5, -0x9

    .line 112
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->isShown()Z

    move-result v6

    if-eqz v6, :cond_ed

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Rect;->top:I

    add-int/lit8 v6, v6, -0x9

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 115
    :cond_ed
    :goto_ed
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v6

    .line 116
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getWidth()I

    move-result v7

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v8

    sub-int/2addr v7, v8

    add-int/lit16 v8, v6, 0x222

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 117
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v8

    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 118
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getHeight()I

    move-result v8

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v9}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v9

    sub-int/2addr v8, v9

    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 119
    if-eqz v12, :cond_126

    sub-int v8, v5, v3

    goto :goto_128

    :cond_126
    const/16 v8, 0x91

    :goto_128
    sub-int/2addr v5, v3

    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 120
    if-eqz v2, :cond_134

    if-nez v12, :cond_134

    const/16 v2, 0x4b

    goto :goto_136

    :cond_134
    const/16 v2, 0x5a

    .line 121
    :goto_136
    if-le v7, v6, :cond_190

    if-ge v5, v2, :cond_13b

    goto :goto_190

    .line 126
    :cond_13b
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    const/4 v8, 0x4

    invoke-direct {v1, v2, v8}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 127
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {v1, v2, v8}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 129
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getLeft()I

    move-result v2

    if-ne v2, v6, :cond_168

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getTop()I

    move-result v2

    if-ne v2, v3, :cond_168

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getRight()I

    move-result v2

    if-ne v2, v7, :cond_168

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 130
    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getBottom()I

    move-result v2

    add-int v8, v3, v5

    if-eq v2, v8, :cond_16e

    :cond_168
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    add-int/2addr v5, v3

    invoke-virtual {v2, v6, v3, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->layout(IIII)V

    .line 131
    :cond_16e
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 132
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v3

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move/from16 v9, p7

    move-wide/from16 v10, p8

    invoke-virtual/range {v2 .. v12}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setFrame(Ljava/util/List;IJJZJZ)V

    .line 133
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 134
    return v15

    .line 122
    :cond_190
    :goto_190
    if-gt v7, v6, :cond_195

    const/16 v2, 0x1a

    goto :goto_197

    .line 123
    :cond_195
    const/16 v2, 0x1b

    .line 122
    :goto_197
    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 124
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    return v13

    .line 89
    :cond_1a3
    :goto_1a3
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    const/16 v3, 0xb

    invoke-static {v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 90
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    .line 91
    if-eqz p10, :cond_1b7

    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    goto :goto_1ba

    :cond_1b7
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V
    :try_end_1ba
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2d .. :try_end_1ba} :catch_1bd
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_1ba} :catch_1bb

    .line 92
    :goto_1ba
    return v13

    .line 135
    :catch_1bb
    move-exception v0

    goto :goto_1be

    :catch_1bd
    move-exception v0

    .line 136
    :goto_1be
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    const-string v2, "host_geometry"

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v13

    .line 81
    :cond_1cc
    :goto_1cc
    const/16 v2, 0xd

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 82
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    return v13
.end method

.method restore()V
    .registers 4

    .line 153
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    if-eqz v0, :cond_1a

    .line 154
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    .line 157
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

    .line 158
    :cond_3e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 159
    return-void
.end method
