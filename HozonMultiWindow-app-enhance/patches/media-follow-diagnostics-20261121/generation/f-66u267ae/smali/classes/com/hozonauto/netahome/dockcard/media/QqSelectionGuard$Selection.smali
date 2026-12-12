.class public final Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;
.super Ljava/lang/Object;
.source "QqSelectionGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Selection"
.end annotation


# instance fields
.field public final connectionGeneration:J

.field private final holder:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final selectionGeneration:J

.field public final sourceKey:Ljava/lang/String;

.field public final token:Landroid/media/session/MediaSession$Token;

.field public final userId:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;IJJLandroid/media/session/MediaSession$Token;)V
    .registers 12

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    if-eqz p1, :cond_39

    if-eqz p8, :cond_39

    if-eqz p3, :cond_d

    const/16 v0, 0xa

    if-ne p3, v0, :cond_39

    :cond_d
    const-wide/16 v0, 0x0

    cmp-long v2, p4, v0

    if-lez v2, :cond_39

    cmp-long v0, p6, v0

    if-lez v0, :cond_39

    .line 45
    const-string v0, "oem:qq"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 46
    const-string v0, "app:com.tencent.qqmusiccar"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 48
    :cond_27
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->holder:Ljava/lang/ref/WeakReference;

    .line 49
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->sourceKey:Ljava/lang/String;

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->userId:I

    iput-object p8, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->token:Landroid/media/session/MediaSession$Token;

    .line 50
    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->selectionGeneration:J

    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->connectionGeneration:J

    .line 51
    return-void

    .line 47
    :cond_39
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Authoritative QQ holder/source/user/token/epochs required"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;->holder:Ljava/lang/ref/WeakReference;

    return-object p0
.end method
