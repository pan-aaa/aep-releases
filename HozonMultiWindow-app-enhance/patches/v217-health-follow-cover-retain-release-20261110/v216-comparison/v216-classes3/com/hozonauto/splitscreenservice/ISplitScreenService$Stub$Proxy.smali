.class Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;
.super Ljava/lang/Object;
.source "ISplitScreenService.java"

# interfaces
.implements Lcom/hozonauto/splitscreenservice/ISplitScreenService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lcom/hozonauto/splitscreenservice/ISplitScreenService;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p1, p0, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 116
    iget-object v0, p0, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public splitDragEnd(FF)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 148
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 149
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.splitscreenservice.ISplitScreenService"

    .line 151
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 152
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeFloat(F)V

    .line 153
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 154
    iget-object v2, p0, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 155
    invoke-static {}, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub;->getDefaultImpl()Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 156
    invoke-static {}, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub;->getDefaultImpl()Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/hozonauto/splitscreenservice/ISplitScreenService;->splitDragEnd(FF)V
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_3b

    .line 162
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 163
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 159
    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    .line 162
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 163
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3b
    move-exception p1

    .line 162
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 163
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 164
    throw p1
.end method

.method public splitDragStart(FF)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 128
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 129
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.splitscreenservice.ISplitScreenService"

    .line 131
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeFloat(F)V

    .line 133
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 134
    iget-object v2, p0, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 135
    invoke-static {}, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub;->getDefaultImpl()Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 136
    invoke-static {}, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub;->getDefaultImpl()Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/hozonauto/splitscreenservice/ISplitScreenService;->splitDragStart(FF)V
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_3b

    .line 142
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 143
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 139
    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    .line 142
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 143
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3b
    move-exception p1

    .line 142
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 143
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 144
    throw p1
.end method

.method public splitDragging(FF)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 168
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 169
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.splitscreenservice.ISplitScreenService"

    .line 171
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 172
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeFloat(F)V

    .line 173
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 174
    iget-object v2, p0, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 175
    invoke-static {}, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub;->getDefaultImpl()Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 176
    invoke-static {}, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub;->getDefaultImpl()Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/hozonauto/splitscreenservice/ISplitScreenService;->splitDragging(FF)V
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_3b

    .line 182
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 183
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 179
    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    .line 182
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 183
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3b
    move-exception p1

    .line 182
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 183
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 184
    throw p1
.end method
