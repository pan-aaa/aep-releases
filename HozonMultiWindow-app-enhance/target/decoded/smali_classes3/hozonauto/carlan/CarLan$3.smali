.class Lhozonauto/carlan/CarLan$3;
.super Ljava/lang/Object;
.source "CarLan.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/CarLan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhozonauto/carlan/CarLan;


# direct methods
.method constructor <init>(Lhozonauto/carlan/CarLan;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lhozonauto/carlan/CarLan$3;->this$0:Lhozonauto/carlan/CarLan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 3

    .line 119
    iget-object v0, p0, Lhozonauto/carlan/CarLan$3;->this$0:Lhozonauto/carlan/CarLan;

    monitor-enter v0

    .line 120
    :try_start_0
    iget-object v1, p0, Lhozonauto/carlan/CarLan$3;->this$0:Lhozonauto/carlan/CarLan;

    invoke-static {p2}, Lhozonauto/carlan/ICarLan$Stub;->asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/ICarLan;

    move-result-object v2

    invoke-static {v1, v2}, Lhozonauto/carlan/CarLan;->access$202(Lhozonauto/carlan/CarLan;Lhozonauto/carlan/ICarLan;)Lhozonauto/carlan/ICarLan;

    .line 121
    iget-object v1, p0, Lhozonauto/carlan/CarLan$3;->this$0:Lhozonauto/carlan/CarLan;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lhozonauto/carlan/CarLan;->access$302(Lhozonauto/carlan/CarLan;I)I

    .line 122
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    iget-object v0, p0, Lhozonauto/carlan/CarLan$3;->this$0:Lhozonauto/carlan/CarLan;

    invoke-static {v0}, Lhozonauto/carlan/CarLan;->access$400(Lhozonauto/carlan/CarLan;)Landroid/content/ServiceConnection;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/ServiceConnection;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V

    return-void

    :catchall_0
    move-exception p1

    .line 122
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 3

    .line 127
    iget-object v0, p0, Lhozonauto/carlan/CarLan$3;->this$0:Lhozonauto/carlan/CarLan;

    monitor-enter v0

    .line 128
    :try_start_0
    iget-object v1, p0, Lhozonauto/carlan/CarLan$3;->this$0:Lhozonauto/carlan/CarLan;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lhozonauto/carlan/CarLan;->access$202(Lhozonauto/carlan/CarLan;Lhozonauto/carlan/ICarLan;)Lhozonauto/carlan/ICarLan;

    .line 129
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 131
    iget-object v0, p0, Lhozonauto/carlan/CarLan$3;->this$0:Lhozonauto/carlan/CarLan;

    invoke-virtual {v0}, Lhozonauto/carlan/CarLan;->disconnect()V

    .line 132
    iget-object v0, p0, Lhozonauto/carlan/CarLan$3;->this$0:Lhozonauto/carlan/CarLan;

    invoke-static {v0}, Lhozonauto/carlan/CarLan;->access$400(Lhozonauto/carlan/CarLan;)Landroid/content/ServiceConnection;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/ServiceConnection;->onServiceDisconnected(Landroid/content/ComponentName;)V

    return-void

    :catchall_0
    move-exception p1

    .line 129
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
