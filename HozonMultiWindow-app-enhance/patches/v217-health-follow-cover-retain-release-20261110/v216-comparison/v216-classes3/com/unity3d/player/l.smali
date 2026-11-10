.class final Lcom/unity3d/player/l;
.super Ljava/lang/Object;


# static fields
.field private static a:Z


# instance fields
.field private b:Z

.field private c:Z

.field private d:Z

.field private e:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/unity3d/player/l;->b:Z

    iput-boolean v0, p0, Lcom/unity3d/player/l;->c:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/unity3d/player/l;->d:Z

    iput-boolean v0, p0, Lcom/unity3d/player/l;->e:Z

    return-void
.end method

.method static a()V
    .registers 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/unity3d/player/l;->a:Z

    return-void
.end method

.method static b()V
    .registers 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/unity3d/player/l;->a:Z

    return-void
.end method

.method static c()Z
    .registers 1

    sget-boolean v0, Lcom/unity3d/player/l;->a:Z

    return v0
.end method


# virtual methods
.method final a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/unity3d/player/l;->b:Z

    return-void
.end method

.method final b(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/unity3d/player/l;->d:Z

    return-void
.end method

.method final c(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/unity3d/player/l;->e:Z

    return-void
.end method

.method final d(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/unity3d/player/l;->c:Z

    return-void
.end method

.method final d()Z
    .registers 2

    iget-boolean v0, p0, Lcom/unity3d/player/l;->d:Z

    return v0
.end method

.method final e()Z
    .registers 2

    iget-boolean v0, p0, Lcom/unity3d/player/l;->e:Z

    return v0
.end method

.method final e(Z)Z
    .registers 3

    sget-boolean v0, Lcom/unity3d/player/l;->a:Z

    if-eqz v0, :cond_14

    if-nez p1, :cond_a

    iget-boolean p1, p0, Lcom/unity3d/player/l;->b:Z

    if-eqz p1, :cond_14

    :cond_a
    iget-boolean p1, p0, Lcom/unity3d/player/l;->d:Z

    if-nez p1, :cond_14

    iget-boolean p1, p0, Lcom/unity3d/player/l;->c:Z

    if-nez p1, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    const/4 p1, 0x0

    return p1
.end method

.method final f()Z
    .registers 2

    iget-boolean v0, p0, Lcom/unity3d/player/l;->c:Z

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    iget-boolean v1, p0, Lcom/unity3d/player/l;->d:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/unity3d/player/l;->b:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/unity3d/player/l;->c:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "UnityPlayerState[mPaused: %b, mHasFocus: %b, mIsRunning: %b]"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
