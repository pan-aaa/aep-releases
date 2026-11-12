.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;
.super Ljava/lang/Object;
.source "OemMetadataSnapshot.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field final at:J

.field final binder:Landroid/os/IBinder;

.field final callback:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final directory:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field volatile expired:Z

.field final follower:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;",
            ">;"
        }
    .end annotation
.end field

.field final getter:Ljava/lang/reflect/Method;

.field final manager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

.field final owner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final remote:Ljava/lang/Object;

.field revision:Ljava/lang/Object;

.field final root:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final timeout:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    .line 153
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    .line 164
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->follower:Ljava/lang/ref/WeakReference;

    .line 165
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->owner:Ljava/lang/ref/WeakReference;

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->root:Ljava/lang/ref/WeakReference;

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->directory:Ljava/lang/ref/WeakReference;

    .line 166
    iget-object p2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->manager:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->manager:Ljava/lang/ref/WeakReference;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->callback:Ljava/lang/ref/WeakReference;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->callback:Ljava/lang/ref/WeakReference;

    .line 167
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->callback:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    .line 168
    if-eqz p1, :cond_9e

    if-eqz p2, :cond_9e

    const-string p3, "mIAudioSourceCallback"

    invoke-static {p1, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, p2, :cond_9e

    .line 169
    const-string p2, "mediaConnected"

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_9e

    .line 170
    const-string p2, "mIMediaSourceCommonCMDAidlInterface"

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->remote:Ljava/lang/Object;

    .line 171
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->remote:Ljava/lang/Object;

    check-cast p1, Landroid/os/IInterface;

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->binder:Landroid/os/IBinder;

    .line 172
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->binder:Landroid/os/IBinder;

    if-eqz p1, :cond_98

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->binder:Landroid/os/IBinder;

    invoke-interface {p1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p1

    if-eqz p1, :cond_98

    .line 173
    const-string p1, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Class;

    const/4 p3, 0x0

    sget-object p4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p4, p2, p3

    const/4 p3, 0x1

    sget-object p4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p4, p2, p3

    const-string p3, "getMediaInfo"

    invoke-virtual {p1, p3, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->getter:Ljava/lang/reflect/Method;

    .line 174
    return-void

    .line 172
    :cond_98
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 169
    :cond_9e
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method


# virtual methods
.method deliver(Ljava/lang/Object;Z)V
    .registers 13

    .line 188
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 190
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 191
    :try_start_8
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$600()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    move-result-object v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, p0, :cond_24

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->revision:Ljava/lang/Object;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1000()[Ljava/lang/Object;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    aget-object v4, v4, v5

    if-ne v0, v4, :cond_24

    move v0, v2

    goto :goto_25

    :cond_24
    move v0, v3

    .line 192
    :goto_25
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$600()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    move-result-object v4

    if-ne v4, p0, :cond_2f

    const/4 v4, 0x0

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$602(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    .line 193
    :cond_2f
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$900()Landroid/os/Handler;

    move-result-object v2

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v2, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 194
    monitor-exit v1
    :try_end_3b
    .catchall {:try_start_8 .. :try_end_3b} :catchall_127

    .line 195
    const/16 v1, 0x1c

    if-eqz v0, :cond_11f

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0xbb8

    cmp-long v0, v4, v6

    if-gez v0, :cond_11f

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->follower:Ljava/lang/ref/WeakReference;

    .line 196
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v7

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/view/View;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->directory:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v9

    invoke-static/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->snapshotCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_76

    goto/16 :goto_11f

    .line 200
    :cond_76
    const/16 v2, 0x1a

    :try_start_78
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->callback:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    .line 201
    if-eqz v0, :cond_10c

    if-eqz v4, :cond_10c

    const-string v5, "mIAudioSourceCallback"

    invoke-static {v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_10c

    const-string v5, "mIMediaSourceCommonCMDAidlInterface"

    .line 202
    invoke-static {v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->remote:Ljava/lang/Object;

    if-ne v5, v6, :cond_10c

    const-string v5, "mediaConnected"

    .line 203
    invoke-static {v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_10c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->binder:Landroid/os/IBinder;

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-nez v0, :cond_b1

    goto :goto_10c

    .line 206
    :cond_b1
    if-nez p2, :cond_104

    if-nez p1, :cond_b6

    goto :goto_104

    .line 209
    :cond_b6
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1100(Ljava/lang/Object;)I

    move-result p2

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    if-eq p2, v0, :cond_c8

    .line 210
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v1, p1, v3, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 213
    :cond_c8
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2
    :try_end_cd
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_78 .. :try_end_cd} :catch_116
    .catch Ljava/lang/RuntimeException; {:try_start_78 .. :try_end_cd} :catch_114

    .line 214
    :try_start_cd
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->revision:Ljava/lang/Object;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1000()[Ljava/lang/Object;

    move-result-object v5

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v6, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    aget-object v5, v5, v6

    if-ne v0, v5, :cond_f7

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    if-nez v0, :cond_e4

    goto :goto_f7

    .line 217
    :cond_e4
    invoke-static {v4, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1200(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ec

    monitor-exit p2

    return-void

    .line 218
    :cond_ec
    monitor-exit p2
    :try_end_ed
    .catchall {:try_start_cd .. :try_end_ed} :catchall_100

    .line 219
    :try_start_ed
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    const/16 p2, 0x19

    invoke-static {p2, p1, v3, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V
    :try_end_f6
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_ed .. :try_end_f6} :catch_116
    .catch Ljava/lang/RuntimeException; {:try_start_ed .. :try_end_f6} :catch_114

    .line 222
    goto :goto_11e

    .line 215
    :cond_f7
    :goto_f7
    :try_start_f7
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v1, p1, v3, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    monitor-exit p2

    return-void

    .line 218
    :catchall_100
    move-exception v0

    move-object p1, v0

    monitor-exit p2
    :try_end_103
    .catchall {:try_start_f7 .. :try_end_103} :catchall_100

    :try_start_103
    throw p1

    .line 207
    :cond_104
    :goto_104
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v2, p1, v3, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 204
    :cond_10c
    :goto_10c
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v1, p1, v3, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V
    :try_end_113
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_103 .. :try_end_113} :catch_116
    .catch Ljava/lang/RuntimeException; {:try_start_103 .. :try_end_113} :catch_114

    return-void

    .line 220
    :catch_114
    move-exception v0

    goto :goto_117

    :catch_116
    move-exception v0

    .line 221
    :goto_117
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v2, p1, v3, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 223
    :goto_11e
    return-void

    .line 197
    :cond_11f
    :goto_11f
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v1, p1, v3, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 194
    :catchall_127
    move-exception v0

    move-object p1, v0

    :try_start_129
    monitor-exit v1
    :try_end_12a
    .catchall {:try_start_129 .. :try_end_12a} :catchall_127

    throw p1
.end method

.method public run()V
    .registers 7

    .line 176
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    if-nez v0, :cond_76

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 177
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_22

    goto :goto_76

    .line 178
    :cond_22
    nop

    .line 179
    const/4 v0, 0x1

    :try_start_24
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->getter:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->remote:Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_3d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_24 .. :try_end_3d} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_3d} :catch_3e

    .line 180
    goto :goto_43

    :catch_3e
    move-exception v1

    goto :goto_41

    :catch_40
    move-exception v1

    :goto_41
    const/4 v1, 0x0

    move v3, v0

    .line 181
    :goto_43
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 182
    :try_start_48
    iget-boolean v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    if-nez v4, :cond_71

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$600()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    move-result-object v4

    if-eq v4, p0, :cond_53

    goto :goto_71

    .line 183
    :cond_53
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    invoke-direct {v4, p0, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;Ljava/lang/Object;Z)V

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$102(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    .line 184
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$200()Z

    move-result v1

    if-nez v1, :cond_6f

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$202(Z)Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$900()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$800()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 185
    :cond_6f
    monitor-exit v2

    .line 186
    return-void

    .line 182
    :cond_71
    :goto_71
    monitor-exit v2

    return-void

    .line 185
    :catchall_73
    move-exception v0

    monitor-exit v2
    :try_end_75
    .catchall {:try_start_48 .. :try_end_75} :catchall_73

    throw v0

    .line 177
    :cond_76
    :goto_76
    return-void
.end method
