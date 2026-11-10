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

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    .line 31
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    .line 34
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    .line 35
    const-string v0, "mDockCardItemMediaBinding"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 36
    const-string v1, "getRoot"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    .line 37
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "isBigMusicCard"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->bigField:Ljava/lang/reflect/Field;

    .line 38
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->bigField:Ljava/lang/reflect/Field;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 39
    const-string p1, "dock_card_cl_type_expand"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->expand:Landroid/view/View;

    .line 40
    const-string p1, "rl_music_progress"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    .line 41
    const-string p1, "dock_card_cl_play_panel"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    .line 42
    const-string p1, "media_cover_view"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    .line 43
    const-string p1, "dock_card_media_cover"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    .line 44
    const-string p1, "lyric_view"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    .line 45
    const-string p1, "lyric_progress_bar"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    .line 46
    const-string p1, "rl_small_content"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->small:Landroid/view/View;

    .line 47
    const-string p1, "iv_small_cover"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->thumbnail:Landroid/view/View;

    .line 48
    const-string p1, "dock_card_media_empty"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    .line 49
    const-string p1, "tv_music_title"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    .line 50
    const-string p1, "tv_music_subtitle"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->required(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    .line 51
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 52
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setTextColors(II)V

    .line 53
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    .line 54
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 55
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 56
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setHealthOwner(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 57
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->created(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 58
    return-void
.end method

.method private applyProgressPolicy(Z)V
    .registers 3

    .line 201
    if-eqz p1, :cond_22

    .line 202
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    if-nez p1, :cond_12

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    .line 203
    :cond_12
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_34

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_34

    .line 204
    :cond_22
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    if-eqz p1, :cond_34

    .line 205
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previousProgress:Ljava/lang/Integer;

    .line 207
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

    .line 277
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

    .line 74
    const/4 v0, 0x2

    new-array v1, v0, [I

    new-array v0, v0, [I

    .line 75
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 76
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 77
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

    .line 78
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

    .line 77
    return-object v2
.end method

.method static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 280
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

    .line 296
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

    .line 297
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->manager()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    return-void
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 272
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 273
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 274
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V
    .registers 6

    .line 187
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/16 v1, 0x1a

    const/16 v2, 0xc

    if-ne p1, v1, :cond_a

    move v1, v2

    goto :goto_13

    .line 188
    :cond_a
    const/16 v1, 0x1b

    if-ne p1, v1, :cond_11

    const/16 v1, 0xd

    goto :goto_13

    :cond_11
    const/16 v1, 0xe

    :goto_13
    iput v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 189
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p2

    .line 190
    invoke-static {v2, p2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 191
    invoke-static {v2, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 192
    return-void
.end method

.method static manager()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 283
    const-string v0, "com.hozonauto.netahome.dockcard.media.MediaManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 284
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 283
    return-object v0
.end method

.method static media(I)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 292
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

    .line 293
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

    .line 221
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1a

    .line 222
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

    .line 224
    :cond_1a
    if-eqz p1, :cond_46

    .line 225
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

    .line 226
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

    .line 228
    :cond_46
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    const/4 v2, 0x4

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 229
    const/4 v0, 0x0

    if-nez p1, :cond_55

    goto :goto_56

    :cond_55
    move v2, v0

    .line 230
    :goto_56
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->small:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->thumbnail:Landroid/view/View;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 231
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-direct {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 233
    if-eqz p2, :cond_82

    if-eqz p1, :cond_78

    iget p2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt p2, v1, :cond_82

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    const/16 p2, 0xa

    if-gt p1, p2, :cond_82

    .line 234
    :cond_78
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 236
    :cond_82
    return-void
.end method

.method private override(Landroid/view/View;I)V
    .registers 5

    .line 195
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-ne v0, p2, :cond_7

    return-void

    .line 196
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 197
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 198
    return-void
.end method

.method private present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/String;)Z
    .registers 31

    .line 93
    move-object/from16 v1, p0

    move/from16 v4, p2

    move-object/from16 v0, p11

    :try_start_6
    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    const/16 v3, 0xb

    const/16 v13, 0xa

    const/16 v5, 0x9

    const/4 v14, 0x0

    if-nez v2, :cond_2cb

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_2cb

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->isShown()Z

    move-result v2

    if-eqz v2, :cond_2cb

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_2cb

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    .line 94
    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_35

    move/from16 v17, v14

    goto/16 :goto_2cd

    .line 100
    :cond_35
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/4 v6, 0x4

    if-nez p12, :cond_3c

    move v7, v6

    goto :goto_3d

    :cond_3c
    const/4 v7, 0x2

    :goto_3d
    iput v7, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 101
    const-string v2, ""
    :try_end_41
    .catchall {:try_start_6 .. :try_end_41} :catchall_30d

    .line 102
    nop

    .line 104
    :try_start_42
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->big()Z

    move-result v12
    :try_end_46
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_42 .. :try_end_46} :catch_2a4
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_46} :catch_2a2
    .catchall {:try_start_42 .. :try_end_46} :catchall_29e

    .line 105
    nop

    .line 106
    xor-int/lit8 v15, v12, 0x1

    const/4 v7, 0x1

    if-eqz v0, :cond_5d

    :try_start_4c
    iget v8, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v8, v7, :cond_54

    iget v8, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-le v8, v13, :cond_5d

    :cond_54
    move v8, v7

    goto :goto_5e

    .line 177
    :catch_56
    move-exception v0

    goto :goto_59

    :catch_58
    move-exception v0

    :goto_59
    move/from16 v17, v14

    goto/16 :goto_2a9

    .line 106
    :cond_5d
    move v8, v14

    .line 107
    :goto_5e
    iget-boolean v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z

    if-eq v12, v9, :cond_67

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iput-boolean v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->lastBig:Z

    .line 110
    :cond_67
    if-nez p12, :cond_b4

    if-eqz p1, :cond_b4

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v9

    if-eqz v9, :cond_b4

    .line 111
    move v9, v14

    .line 112
    :goto_72
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_8f

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_8f

    add-int/lit8 v9, v9, 0x1

    goto :goto_72

    .line 113
    :cond_8f
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_b4

    if-ge v4, v9, :cond_b4

    .line 114
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 115
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/4 v10, 0x3

    iput v10, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 116
    const-string v2, "\u7b49\u5f85\u6b4c\u8bcd\u5f00\u59cb"

    .line 118
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    goto :goto_b7

    .line 121
    :cond_b4
    move-object v9, v2

    move-object/from16 v2, p12

    :goto_b7
    if-nez v2, :cond_10d

    if-eqz p1, :cond_d7

    if-ltz v4, :cond_d7

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v4, v10, :cond_d7

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_10d

    .line 122
    :cond_d7
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 123
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    if-nez p1, :cond_e3

    goto :goto_f3

    :cond_e3
    if-ltz v4, :cond_f2

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v4, v3, :cond_f0

    goto :goto_f2

    .line 124
    :cond_f0
    const/4 v6, 0x6

    goto :goto_f3

    :cond_f2
    :goto_f2
    const/4 v6, 0x5

    :goto_f3
    iput v6, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 125
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    .line 126
    if-eqz p10, :cond_100

    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    goto :goto_103

    :cond_100
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V
    :try_end_103
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4c .. :try_end_103} :catch_58
    .catch Ljava/lang/RuntimeException; {:try_start_4c .. :try_end_103} :catch_56
    .catchall {:try_start_4c .. :try_end_103} :catchall_2c5

    .line 127
    :goto_103
    nop

    .line 181
    :try_start_104
    invoke-direct {v1, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_107
    .catchall {:try_start_104 .. :try_end_107} :catchall_30d

    .line 183
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 127
    return v14

    .line 130
    :cond_10d
    if-eqz v2, :cond_124

    if-eqz v0, :cond_112

    goto :goto_124

    .line 132
    :cond_112
    :try_start_112
    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    if-eqz v3, :cond_119

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    .line 133
    :cond_119
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    invoke-direct {v1, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {v1, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    goto :goto_127

    .line 130
    :cond_124
    :goto_124
    invoke-direct {v1, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadata(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Z)V

    .line 135
    :goto_127
    invoke-direct {v1, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 136
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->expand:Landroid/view/View;

    invoke-direct {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v3

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->panel:Landroid/view/View;

    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v10

    .line 138
    if-eqz v12, :cond_194

    if-nez v2, :cond_194

    if-eqz v0, :cond_144

    iget v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-lt v11, v7, :cond_194

    iget v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-gt v11, v13, :cond_194

    .line 140
    :cond_144
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->coverContainer:Landroid/view/View;

    invoke-direct {v1, v11, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 141
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v11, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 142
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->cover:Landroid/view/View;

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v11

    .line 143
    invoke-virtual {v11}, Landroid/graphics/Rect;->height()I

    move-result v16

    if-lez v16, :cond_17e

    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v16

    if-gtz v16, :cond_161

    goto :goto_17e

    .line 147
    :cond_161
    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, v5

    iget v11, v11, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v11, v11, 0x14

    invoke-static {v3, v11}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 148
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v11

    iget v11, v11, Landroid/graphics/Rect;->top:I

    add-int/lit8 v11, v11, -0x1e

    iget v10, v10, Landroid/graphics/Rect;->top:I

    sub-int/2addr v10, v5

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 149
    goto :goto_1b1

    .line 144
    :cond_17e
    :goto_17e
    const/16 v2, 0x1c

    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 145
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V
    :try_end_18b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_112 .. :try_end_18b} :catch_58
    .catch Ljava/lang/RuntimeException; {:try_start_112 .. :try_end_18b} :catch_56
    .catchall {:try_start_112 .. :try_end_18b} :catchall_2c5

    .line 181
    :try_start_18b
    invoke-direct {v1, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_18e
    .catchall {:try_start_18b .. :try_end_18e} :catchall_30d

    .line 183
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 145
    return v14

    .line 150
    :cond_194
    :try_start_194
    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, v5

    .line 151
    iget v10, v10, Landroid/graphics/Rect;->top:I

    sub-int/2addr v10, v5

    .line 152
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->isShown()Z

    move-result v11

    if-eqz v11, :cond_1b0

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->progress:Landroid/view/View;

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->box(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v11

    iget v11, v11, Landroid/graphics/Rect;->top:I

    sub-int/2addr v11, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v5

    goto :goto_1b1

    :cond_1b0
    move v5, v10

    .line 155
    :goto_1b1
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v10

    .line 156
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getWidth()I

    move-result v11

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v7

    sub-int/2addr v11, v7

    add-int/lit16 v7, v10, 0x222

    invoke-static {v11, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 157
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v11

    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 158
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getHeight()I

    move-result v11
    :try_end_1da
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_194 .. :try_end_1da} :catch_58
    .catch Ljava/lang/RuntimeException; {:try_start_194 .. :try_end_1da} :catch_56
    .catchall {:try_start_194 .. :try_end_1da} :catchall_2c5

    move/from16 v17, v14

    :try_start_1dc
    iget-object v14, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v14}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v14

    sub-int/2addr v11, v14

    invoke-static {v11, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 159
    if-eqz v12, :cond_1ec

    sub-int v11, v5, v3

    goto :goto_1ee

    :cond_1ec
    const/16 v11, 0x91

    :goto_1ee
    sub-int/2addr v5, v3

    invoke-static {v11, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 160
    if-eqz v8, :cond_1fa

    if-nez v12, :cond_1fa

    const/16 v8, 0x4b

    goto :goto_1fc

    :cond_1fa
    const/16 v8, 0x5a

    .line 161
    :goto_1fc
    if-le v7, v10, :cond_27f

    if-ge v5, v8, :cond_202

    goto/16 :goto_27f

    .line 166
    :cond_202
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->nativeLyric:Landroid/view/View;

    invoke-direct {v1, v8, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 167
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->spinner:Landroid/view/View;

    invoke-direct {v1, v8, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->override(Landroid/view/View;I)V

    .line 169
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getLeft()I

    move-result v6

    if-ne v6, v10, :cond_22e

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getTop()I

    move-result v6

    if-ne v6, v3, :cond_22e

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getRight()I

    move-result v6

    if-ne v6, v7, :cond_22e

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 170
    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getBottom()I

    move-result v6

    add-int v8, v3, v5

    if-eq v6, v8, :cond_234

    :cond_22e
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    add-int/2addr v5, v3

    invoke-virtual {v6, v10, v3, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->layout(IIII)V

    .line 171
    :cond_234
    if-eqz v2, :cond_244

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v2, v9}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setStatus(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_23b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1dc .. :try_end_23b} :catch_29c
    .catch Ljava/lang/RuntimeException; {:try_start_1dc .. :try_end_23b} :catch_29a
    .catchall {:try_start_1dc .. :try_end_23b} :catchall_2c5

    .line 181
    :try_start_23b
    invoke-direct {v1, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_23e
    .catchall {:try_start_23b .. :try_end_23e} :catchall_30d

    .line 183
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 171
    return v17

    .line 172
    :cond_244
    :try_start_244
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 173
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v3

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move/from16 v9, p7

    move-wide/from16 v10, p8

    const/4 v14, 0x1

    invoke-virtual/range {v2 .. v12}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setFrame(Ljava/util/List;IJJZJZ)V

    .line 174
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iput v14, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->frame(J)V

    .line 175
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    invoke-static {v13, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_275
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_244 .. :try_end_275} :catch_29c
    .catch Ljava/lang/RuntimeException; {:try_start_244 .. :try_end_275} :catch_29a
    .catchall {:try_start_244 .. :try_end_275} :catchall_2c5

    .line 176
    nop

    .line 181
    :try_start_276
    invoke-direct {v1, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_279
    .catchall {:try_start_276 .. :try_end_279} :catchall_30d

    .line 183
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 176
    return v14

    .line 162
    :cond_27f
    :goto_27f
    if-gt v7, v10, :cond_284

    const/16 v2, 0x1a

    goto :goto_286

    .line 163
    :cond_284
    const/16 v2, 0x1b

    .line 162
    :goto_286
    :try_start_286
    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->geometry(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 164
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V
    :try_end_291
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_286 .. :try_end_291} :catch_29c
    .catch Ljava/lang/RuntimeException; {:try_start_286 .. :try_end_291} :catch_29a
    .catchall {:try_start_286 .. :try_end_291} :catchall_2c5

    .line 181
    :try_start_291
    invoke-direct {v1, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_294
    .catchall {:try_start_291 .. :try_end_294} :catchall_30d

    .line 183
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 164
    return v17

    .line 177
    :catch_29a
    move-exception v0

    goto :goto_2a9

    :catch_29c
    move-exception v0

    goto :goto_2a9

    .line 181
    :catchall_29e
    move-exception v0

    move/from16 v17, v14

    goto :goto_2c7

    .line 177
    :catch_2a2
    move-exception v0

    goto :goto_2a5

    :catch_2a4
    move-exception v0

    :goto_2a5
    move/from16 v17, v14

    move/from16 v15, v17

    .line 178
    :goto_2a9
    :try_start_2a9
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/16 v3, 0xf

    iput v3, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 179
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    const-string v2, "host_geometry"

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2bc
    .catchall {:try_start_2a9 .. :try_end_2bc} :catchall_2c5

    .line 181
    :try_start_2bc
    invoke-direct {v1, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V
    :try_end_2bf
    .catchall {:try_start_2bc .. :try_end_2bf} :catchall_30d

    .line 183
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 179
    return v17

    .line 181
    :catchall_2c5
    move-exception v0

    move v14, v15

    :goto_2c7
    :try_start_2c7
    invoke-direct {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    .line 182
    throw v0

    .line 93
    :cond_2cb
    move/from16 v17, v14

    .line 95
    :goto_2cd
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    if-eqz v4, :cond_2d4

    goto :goto_2f4

    :cond_2d4
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_2de

    move v3, v13

    goto :goto_2f4

    .line 96
    :cond_2de
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->isShown()Z

    move-result v3

    if-nez v3, :cond_2e8

    const/4 v3, 0x7

    goto :goto_2f4

    :cond_2e8
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->empty:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_2f3

    const/16 v3, 0x8

    goto :goto_2f4

    :cond_2f3
    move v3, v5

    :goto_2f4
    iput v3, v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 97
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    const/16 v2, 0xd

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 98
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V
    :try_end_307
    .catchall {:try_start_2c7 .. :try_end_307} :catchall_30d

    .line 183
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 98
    return v17

    .line 183
    :catchall_30d
    move-exception v0

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v2, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    throw v0
.end method

.method private required(Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 61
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

    .line 62
    if-nez v0, :cond_1a

    const/4 v0, 0x0

    goto :goto_20

    :cond_1a
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 63
    :goto_20
    if-eqz v0, :cond_23

    .line 64
    return-object v0

    .line 63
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

    .line 212
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    if-eqz v0, :cond_1a

    .line 213
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldTitle:Ljava/lang/CharSequence;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->oldSubtitle:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->metadataMode:Z

    .line 216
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

    .line 217
    :cond_3e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->overridden:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->previous:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 218
    return-void
.end method

.method static source()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 287
    const-string v0, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 288
    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 289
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

    .line 300
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 301
    if-nez p0, :cond_b

    const-string p0, ""

    return-object p0

    .line 302
    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x800

    if-gt p1, v0, :cond_14

    .line 303
    return-object p0

    .line 302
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

    .line 306
    const-string v0, "getTitle"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 307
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

    .line 308
    :cond_19
    const-string v0, "getDuration"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->longValue()J

    move-result-wide v0

    .line 309
    move-wide v2, v0

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const-string v0, "getId"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->text(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 310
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

    .line 309
    return-object v1

    .line 307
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

    .line 68
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 69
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

    .line 239
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    if-eqz v0, :cond_5

    return-void

    .line 240
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->stop(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V

    .line 241
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->disposed:Z

    .line 242
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    .line 243
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 244
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 245
    :cond_2f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setHealthOwner(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 246
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    .line 247
    if-eqz p1, :cond_52

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 248
    :cond_52
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 249
    return-void
.end method

.method public onPreDraw()Z
    .registers 4

    .line 253
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setTextColors(II)V

    .line 254
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 255
    const/4 v0, 0x1

    return v0
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 257
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 258
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V

    return-void
.end method

.method present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z
    .registers 25

    .line 83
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

    .line 87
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

    .line 88
    return-void
.end method

.method restore()V
    .registers 2

    .line 209
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restoreOverlay()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->applyProgressPolicy(Z)V

    return-void
.end method
