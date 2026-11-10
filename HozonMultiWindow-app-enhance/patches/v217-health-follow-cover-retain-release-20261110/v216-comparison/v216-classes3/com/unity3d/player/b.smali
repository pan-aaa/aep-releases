.class final Lcom/unity3d/player/b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unity3d/player/b$a;,
        Lcom/unity3d/player/b$b;
    }
.end annotation


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Landroid/media/AudioManager;

.field private c:Lcom/unity3d/player/b$a;

.field private d:Landroid/os/HandlerThread;

.field private e:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/b;->a:Landroid/content/Context;

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/unity3d/player/b;->b:Landroid/media/AudioManager;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    const/4 v0, 0x5

    const-string v1, "[UnityHMI] AudioVolumeObserver unregister"

    invoke-static {v0, v1}, Lcom/unity3d/player/f;->Log(ILjava/lang/String;)V

    iget-object v1, p0, Lcom/unity3d/player/b;->c:Lcom/unity3d/player/b$a;

    const/4 v2, 0x0

    if-eqz v1, :cond_1d

    const-string v1, "[UnityHMI] AudioVolumeObserver unregistered observer"

    invoke-static {v0, v1}, Lcom/unity3d/player/f;->Log(ILjava/lang/String;)V

    iget-object v0, p0, Lcom/unity3d/player/b;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/unity3d/player/b;->c:Lcom/unity3d/player/b$a;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    iput-object v2, p0, Lcom/unity3d/player/b;->c:Lcom/unity3d/player/b$a;

    :cond_1d
    iget-object v0, p0, Lcom/unity3d/player/b;->e:Landroid/os/Handler;

    if-eqz v0, :cond_23

    iput-object v2, p0, Lcom/unity3d/player/b;->e:Landroid/os/Handler;

    :cond_23
    iget-object v0, p0, Lcom/unity3d/player/b;->d:Landroid/os/HandlerThread;

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    iput-object v2, p0, Lcom/unity3d/player/b;->d:Landroid/os/HandlerThread;

    :cond_2c
    return-void
.end method

.method public final a(Lcom/unity3d/player/b$b;)V
    .registers 9

    const/4 v0, 0x5

    const-string v1, "[UnityHMI] AudioVolumeObserver register"

    invoke-static {v0, v1}, Lcom/unity3d/player/f;->Log(ILjava/lang/String;)V

    iget-object v0, p0, Lcom/unity3d/player/b;->d:Landroid/os/HandlerThread;

    if-nez v0, :cond_16

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "AudioVolumeObserverThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/unity3d/player/b;->d:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    :cond_16
    iget-object v0, p0, Lcom/unity3d/player/b;->e:Landroid/os/Handler;

    if-nez v0, :cond_27

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/unity3d/player/b;->d:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/unity3d/player/b;->e:Landroid/os/Handler;

    :cond_27
    iget-object v0, p0, Lcom/unity3d/player/b;->c:Lcom/unity3d/player/b$a;

    if-nez v0, :cond_48

    new-instance v0, Lcom/unity3d/player/b$a;

    iget-object v3, p0, Lcom/unity3d/player/b;->e:Landroid/os/Handler;

    iget-object v4, p0, Lcom/unity3d/player/b;->b:Landroid/media/AudioManager;

    const/4 v5, 0x3

    move-object v1, v0

    move-object v2, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/unity3d/player/b$a;-><init>(Lcom/unity3d/player/b;Landroid/os/Handler;Landroid/media/AudioManager;ILcom/unity3d/player/b$b;)V

    iput-object v0, p0, Lcom/unity3d/player/b;->c:Lcom/unity3d/player/b$a;

    iget-object p1, p0, Lcom/unity3d/player/b;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v0, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/unity3d/player/b;->c:Lcom/unity3d/player/b$a;

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :cond_48
    return-void
.end method
