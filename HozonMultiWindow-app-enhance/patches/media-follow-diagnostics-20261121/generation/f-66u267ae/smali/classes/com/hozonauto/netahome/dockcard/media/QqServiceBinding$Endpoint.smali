.class public final Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;
.super Ljava/lang/Object;
.source "QqServiceBinding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "Endpoint"
.end annotation


# instance fields
.field public final connectionGeneration:J

.field public final selectionGeneration:J

.field public final serviceUid:I

.field public final sessionToken:Landroid/media/session/MediaSession$Token;

.field public final sourceKey:Ljava/lang/String;

.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

.field public final userId:I


# direct methods
.method private constructor <init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)V
    .registers 4

    .line 80
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$000(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->userId:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$100(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->serviceUid:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$200(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->selectionGeneration:J

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$300(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->sessionToken:Landroid/media/session/MediaSession$Token;

    .line 82
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$400(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->connectionGeneration()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->connectionGeneration:J

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$400(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->sourceKey()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->sourceKey:Ljava/lang/String;

    .line 83
    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$1;)V
    .registers 3

    .line 75
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;-><init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)V

    return-void
.end method


# virtual methods
.method public binder()Landroid/os/IBinder;
    .registers 4

    .line 86
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 87
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$500(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$600(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)I

    move-result v2

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$700(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;I)V

    return-object v1

    .line 88
    :cond_18
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$800(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$800(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)Landroid/os/IBinder;

    move-result-object v0

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-nez v0, :cond_2d

    goto :goto_34

    .line 89
    :cond_2d
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$800(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)Landroid/os/IBinder;

    move-result-object v0

    return-object v0

    .line 88
    :cond_34
    :goto_34
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    const/16 v2, 0xb

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$700(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;I)V

    return-object v1
.end method
