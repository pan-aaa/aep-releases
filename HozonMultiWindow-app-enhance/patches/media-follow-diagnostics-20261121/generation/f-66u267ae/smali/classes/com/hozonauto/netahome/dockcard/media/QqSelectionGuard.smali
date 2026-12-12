.class public final Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;
.super Ljava/lang/Object;
.source "QqSelectionGuard.java"

# interfaces
.implements Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$SelectionGuard;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;,
        Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;,
        Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;
    }
.end annotation


# static fields
.field public static final HOLDER_GONE:I = 0x4

.field public static final MISSING_OWNER:I = 0x1

.field public static final MISSING_SELECTION:I = 0x2

.field public static final OWNER_UNAVAILABLE:I = 0x5

.field public static final RELEASED:I = 0x7

.field public static final REVOKED:I = 0x6

.field public static final SELECTION_CHANGED:I = 0x3

.field public static final VALID:I


# instance fields
.field private final changes:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;

.field private claimed:Z

.field private ended:Z

.field private onInvalidated:Ljava/lang/Runnable;

.field private final owner:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;

.field private reason:I

.field private registered:Z

.field private final selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;


# direct methods
.method private constructor <init>(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;I)V
    .registers 5

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->changes:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;

    .line 79
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->owner:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->reason:I

    if-eqz p3, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->ended:Z

    .line 80
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;IZ)V
    .registers 3

    .line 7
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->terminate(IZ)V

    return-void
.end method

.method public static capture(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;)Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;
    .registers 4

    .line 68
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 69
    nop

    .line 70
    if-nez p0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    .line 71
    :goto_9
    const/4 v1, 0x0

    if-eqz p0, :cond_16

    .line 72
    :try_start_c
    invoke-interface {p0}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;->current()Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    move-result-object v1
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_10} :catch_14

    if-nez v1, :cond_13

    const/4 v0, 0x2

    .line 73
    :cond_13
    goto :goto_16

    :catch_14
    move-exception v0

    const/4 v0, 0x5

    .line 75
    :cond_16
    :goto_16
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    invoke-direct {v2, p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;-><init>(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;I)V

    return-object v2
.end method

.method private terminate(IZ)V
    .registers 5

    .line 131
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->ended:Z

    if-eqz v0, :cond_5

    return-void

    .line 132
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->ended:Z

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->reason:I

    .line 133
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->onInvalidated:Ljava/lang/Runnable;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->onInvalidated:Ljava/lang/Runnable;

    .line 134
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->registered:Z

    if-eqz v0, :cond_1f

    .line 135
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->registered:Z

    .line 136
    :try_start_16
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->owner:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->changes:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;

    invoke-interface {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;->unregister(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;)V
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_1d} :catch_1e

    goto :goto_1f

    :catch_1e
    move-exception v0

    .line 138
    :cond_1f
    :goto_1f
    if-eqz p2, :cond_26

    if-eqz p1, :cond_26

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 139
    :cond_26
    return-void
.end method


# virtual methods
.method connectionGeneration()J
    .registers 3

    .line 125
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->connectionGeneration:J

    return-wide v0
.end method

.method public isCurrent(IJLandroid/media/session/MediaSession$Token;)Z
    .registers 9

    .line 83
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 84
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->ended:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    return v1

    .line 85
    :cond_9
    nop

    .line 87
    :try_start_a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    if-eqz v0, :cond_47

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->owner:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;

    if-nez v0, :cond_13

    goto :goto_47

    .line 88
    :cond_13
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->access$100(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_21

    const/4 v1, 0x4

    goto :goto_48

    .line 89
    :cond_21
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->userId:I

    if-ne v0, p1, :cond_45

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->selectionGeneration:J

    cmp-long p1, v2, p2

    if-nez p1, :cond_45

    if-eqz p4, :cond_45

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->token:Landroid/media/session/MediaSession$Token;

    .line 90
    invoke-virtual {p1, p4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_45

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->owner:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;

    invoke-interface {p1}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;->current()Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_43} :catch_49

    if-eq p1, p2, :cond_48

    .line 91
    :cond_45
    const/4 v1, 0x3

    goto :goto_48

    .line 87
    :cond_47
    :goto_47
    const/4 v1, 0x2

    .line 92
    :cond_48
    :goto_48
    goto :goto_4b

    :catch_49
    move-exception p1

    const/4 v1, 0x5

    .line 93
    :goto_4b
    const/4 p1, 0x1

    if-eqz v1, :cond_51

    invoke-direct {p0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->terminate(IZ)V

    .line 94
    :cond_51
    iget-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->ended:Z

    xor-int/2addr p1, p2

    return p1
.end method

.method permitsValidation(Ljava/lang/Runnable;)Z
    .registers 6

    .line 99
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 100
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->ended:Z

    const/4 v1, 0x0

    if-nez v0, :cond_26

    if-nez p1, :cond_b

    goto :goto_26

    .line 101
    :cond_b
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->claimed:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->onInvalidated:Ljava/lang/Runnable;

    if-ne v0, p1, :cond_14

    goto :goto_24

    .line 103
    :cond_14
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->userId:I

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->selectionGeneration:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p0, p1, v2, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->isCurrent(IJLandroid/media/session/MediaSession$Token;)Z

    .line 104
    return v1

    .line 101
    :cond_24
    :goto_24
    const/4 p1, 0x1

    return p1

    .line 100
    :cond_26
    :goto_26
    return v1
.end method

.method public rejectionReason()I
    .registers 2

    .line 128
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->reason:I

    return v0
.end method

.method release(Ljava/lang/Runnable;)V
    .registers 3

    .line 121
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 122
    if-eqz p1, :cond_e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->onInvalidated:Ljava/lang/Runnable;

    if-ne v0, p1, :cond_e

    const/4 p1, 0x7

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->terminate(IZ)V

    .line 123
    :cond_e
    return-void
.end method

.method sourceKey()Ljava/lang/String;
    .registers 2

    .line 126
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->sourceKey:Ljava/lang/String;

    return-object v0
.end method

.method start(Ljava/lang/Runnable;)Z
    .registers 7

    .line 109
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 110
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->claimed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_47

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->ended:Z

    if-nez v0, :cond_47

    if-nez p1, :cond_f

    goto :goto_47

    .line 111
    :cond_f
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->claimed:Z

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->onInvalidated:Ljava/lang/Runnable;

    .line 112
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->userId:I

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->selectionGeneration:J

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p0, p1, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->isCurrent(IJLandroid/media/session/MediaSession$Token;)Z

    move-result p1

    if-nez p1, :cond_27

    return v1

    .line 114
    :cond_27
    :try_start_27
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->registered:Z

    .line 115
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->owner:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->changes:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;

    invoke-interface {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;->register(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;)V
    :try_end_30
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_30} :catch_31

    .line 116
    goto :goto_36

    :catch_31
    move-exception p1

    const/4 p1, 0x5

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->terminate(IZ)V

    .line 117
    :goto_36
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->userId:I

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->selectionGeneration:J

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->selected:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->isCurrent(IJLandroid/media/session/MediaSession$Token;)Z

    move-result p1

    return p1

    .line 110
    :cond_47
    :goto_47
    return v1
.end method
