.class Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;
.super Ljava/lang/Object;
.source "IAutoSimilarWidgetViewService.java"

# interfaces
.implements Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-object p1, p0, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public addSurface(IILandroid/view/Surface;Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 138
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 139
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.multiscreen.IAutoSimilarWidgetViewService"

    .line 141
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 142
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 143
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p3, :cond_1e

    .line 145
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 146
    invoke-virtual {p3, v0, v3}, Landroid/view/Surface;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_21

    .line 149
    :cond_1e
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    :goto_21
    if-eqz p4, :cond_28

    .line 151
    invoke-interface {p4}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v4

    goto :goto_29

    :cond_28
    const/4 v4, 0x0

    :goto_29
    invoke-virtual {v0, v4}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 152
    iget-object v4, p0, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    invoke-interface {v4, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_48

    .line 153
    invoke-static {}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    move-result-object v2

    if-eqz v2, :cond_48

    .line 154
    invoke-static {}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3, p4}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;->addSurface(IILandroid/view/Surface;Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V
    :try_end_41
    .catchall {:try_start_8 .. :try_end_41} :catchall_52

    .line 160
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 161
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 157
    :cond_48
    :try_start_48
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_52

    .line 160
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 161
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_52
    move-exception p1

    .line 160
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 161
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 162
    throw p1
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 126
    iget-object v0, p0, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public dispatchTouchEvent(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;Landroid/view/MotionEvent;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 185
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 186
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.multiscreen.IAutoSimilarWidgetViewService"

    .line 188
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-eqz p1, :cond_14

    .line 189
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    const/4 v2, 0x0

    if-eqz p2, :cond_23

    const/4 v3, 0x1

    .line 191
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 192
    invoke-virtual {p2, v0, v2}, Landroid/view/MotionEvent;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_26

    .line 195
    :cond_23
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 197
    :goto_26
    iget-object v3, p0, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x3

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_43

    .line 198
    invoke-static {}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    move-result-object v2

    if-eqz v2, :cond_43

    .line 199
    invoke-static {}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;->dispatchTouchEvent(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;Landroid/view/MotionEvent;)V
    :try_end_3c
    .catchall {:try_start_8 .. :try_end_3c} :catchall_4d

    .line 205
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 206
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 202
    :cond_43
    :try_start_43
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_4d

    .line 205
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 206
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_4d
    move-exception p1

    .line 205
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 206
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 207
    throw p1
.end method

.method public removeSurface(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 166
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 167
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.multiscreen.IAutoSimilarWidgetViewService"

    .line 169
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-eqz p1, :cond_14

    .line 170
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 171
    iget-object v2, p0, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_36

    .line 172
    invoke-static {}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    move-result-object v2

    if-eqz v2, :cond_36

    .line 173
    invoke-static {}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;->removeSurface(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V
    :try_end_2f
    .catchall {:try_start_8 .. :try_end_2f} :catchall_40

    .line 179
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 180
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 176
    :cond_36
    :try_start_36
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_40

    .line 179
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 180
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_40
    move-exception p1

    .line 179
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 180
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 181
    throw p1
.end method
