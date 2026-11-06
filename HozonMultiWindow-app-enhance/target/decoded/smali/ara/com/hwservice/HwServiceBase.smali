.class public Lara/com/hwservice/HwServiceBase;
.super Ljava/lang/Object;
.source "HwServiceBase.java"

# interfaces
.implements Landroid/os/IHwBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lara/com/hwservice/HwServiceBase$HwBinderService;,
        Lara/com/hwservice/HwServiceBase$HwServiceHandler;
    }
.end annotation


# instance fields
.field private mCookies:J

.field private mHandler:Lara/com/hwservice/HwServiceBase$HwServiceHandler;

.field private mServiceCookieMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Lara/com/hwservice/HwServiceBase$HwBinderService;",
            ">;"
        }
    .end annotation
.end field

.field private mThread:Landroid/os/HandlerThread;


# direct methods
.method public constructor <init>(Landroid/os/HandlerThread;)V
    .locals 2

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1

    .line 50
    iput-wide v0, p0, Lara/com/hwservice/HwServiceBase;->mCookies:J

    .line 58
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lara/com/hwservice/HwServiceBase;->mServiceCookieMap:Ljava/util/HashMap;

    if-nez p1, :cond_0

    .line 77
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "HwBinder-Thread"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lara/com/hwservice/HwServiceBase;->mThread:Landroid/os/HandlerThread;

    goto :goto_0

    .line 80
    :cond_0
    iput-object p1, p0, Lara/com/hwservice/HwServiceBase;->mThread:Landroid/os/HandlerThread;

    .line 82
    :goto_0
    iget-object p1, p0, Lara/com/hwservice/HwServiceBase;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->isAlive()Z

    move-result p1

    if-nez p1, :cond_1

    .line 83
    iget-object p1, p0, Lara/com/hwservice/HwServiceBase;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 85
    :cond_1
    new-instance p1, Lara/com/hwservice/HwServiceBase$HwServiceHandler;

    iget-object v0, p0, Lara/com/hwservice/HwServiceBase;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lara/com/hwservice/HwServiceBase$HwServiceHandler;-><init>(Lara/com/hwservice/HwServiceBase;Landroid/os/Looper;)V

    iput-object p1, p0, Lara/com/hwservice/HwServiceBase;->mHandler:Lara/com/hwservice/HwServiceBase$HwServiceHandler;

    return-void
.end method

.method static synthetic access$000(Lara/com/hwservice/HwServiceBase;Lara/com/hwservice/HwServiceBase$HwBinderService;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lara/com/hwservice/HwServiceBase;->findService(Lara/com/hwservice/HwServiceBase$HwBinderService;)V

    return-void
.end method

.method private findService(Lara/com/hwservice/HwServiceBase$HwBinderService;)V
    .locals 4

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "findservice servicename = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FW_API_HwSvcBase"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    :try_start_0
    iget-object v0, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    iget-object v1, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInstanceName:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/os/HwBinder;->getService(Ljava/lang/String;Ljava/lang/String;)Landroid/os/IHwBinder;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 191
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " HwServiceBase ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") found service Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FW_API_HwSvcBase"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-eqz v0, :cond_1

    .line 196
    iget-wide v2, p0, Lara/com/hwservice/HwServiceBase;->mCookies:J

    invoke-interface {v0, p0, v2, v3}, Landroid/os/IHwBinder;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result v2

    if-nez v2, :cond_0

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HwServiceBase ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") linkToDeath Failed cookie =  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lara/com/hwservice/HwServiceBase;->mCookies:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "FW_API_HwSvcBase"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    iget-object v0, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    iget-object p1, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInstanceName:Ljava/lang/String;

    invoke-direct {p0, v0, p1, v1}, Lara/com/hwservice/HwServiceBase;->getService(Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    .line 204
    :cond_0
    iget-object v1, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lara/com/hwservice/HwServiceBase;->onHwBinderConnected(Landroid/os/IHwBinder;Ljava/lang/String;)V

    .line 207
    new-instance v1, Lara/com/hwservice/HwServiceBase$HwBinderService;

    iget-object v2, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    iget-object p1, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInstanceName:Ljava/lang/String;

    invoke-direct {v1, p0, v2, p1, v0}, Lara/com/hwservice/HwServiceBase$HwBinderService;-><init>(Lara/com/hwservice/HwServiceBase;Ljava/lang/String;Ljava/lang/String;Landroid/os/IHwBinder;)V

    .line 208
    iget-object v0, p0, Lara/com/hwservice/HwServiceBase;->mServiceCookieMap:Ljava/util/HashMap;

    monitor-enter v0

    .line 209
    :try_start_1
    iget-object p1, p0, Lara/com/hwservice/HwServiceBase;->mServiceCookieMap:Ljava/util/HashMap;

    iget-wide v2, p0, Lara/com/hwservice/HwServiceBase;->mCookies:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 211
    iget-wide v0, p0, Lara/com/hwservice/HwServiceBase;->mCookies:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lara/com/hwservice/HwServiceBase;->mCookies:J

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 210
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    .line 214
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HwServiceBase ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") found service Failed"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "FW_API_HwSvcBase"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    iget-object v0, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    iget-object p1, p1, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInstanceName:Ljava/lang/String;

    invoke-direct {p0, v0, p1, v1}, Lara/com/hwservice/HwServiceBase;->getService(Ljava/lang/String;Ljava/lang/String;I)V

    :goto_1
    return-void
.end method

.method private getService(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getService"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " reason "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FW_API_HwSvcBase"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    new-instance v0, Lara/com/hwservice/HwServiceBase$HwBinderService;

    invoke-direct {v0, p0, p1, p2}, Lara/com/hwservice/HwServiceBase$HwBinderService;-><init>(Lara/com/hwservice/HwServiceBase;Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    .line 106
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 p2, 0x1

    if-ne p2, p3, :cond_0

    .line 108
    iput p3, p1, Landroid/os/Message;->what:I

    .line 109
    iget-object p2, p0, Lara/com/hwservice/HwServiceBase;->mHandler:Lara/com/hwservice/HwServiceBase$HwServiceHandler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    :cond_0
    const/4 p2, 0x2

    if-ne p2, p3, :cond_1

    .line 111
    iput p3, p1, Landroid/os/Message;->what:I

    .line 112
    iget-object p2, p0, Lara/com/hwservice/HwServiceBase;->mHandler:Lara/com/hwservice/HwServiceBase$HwServiceHandler;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public getService(Ljava/lang/String;)V
    .locals 1

    const-string v0, "default"

    .line 89
    invoke-virtual {p0, p1, v0}, Lara/com/hwservice/HwServiceBase;->getService(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getService(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 93
    invoke-direct {p0, p1, p2, v0}, Lara/com/hwservice/HwServiceBase;->getService(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public onHwBinderConnected(Landroid/os/IHwBinder;Ljava/lang/String;)V
    .locals 0

    const p0, 0x0

    throw p0
.end method

.method public onHwBinderDisconnected(Landroid/os/IHwBinder;Ljava/lang/String;)V
    .locals 0

    const p0, 0x0

    throw p0
.end method

.method public serviceDied(J)V
    .locals 5

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "serviceDied cookie = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FW_API_HwSvcBase"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    iget-object v0, p0, Lara/com/hwservice/HwServiceBase;->mServiceCookieMap:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 147
    iget-object v0, p0, Lara/com/hwservice/HwServiceBase;->mServiceCookieMap:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lara/com/hwservice/HwServiceBase$HwBinderService;

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "serviceDied service = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FW_API_HwSvcBase"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    iget-object v1, v0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mBinder:Landroid/os/IHwBinder;

    invoke-interface {v1, p0}, Landroid/os/IHwBinder;->unlinkToDeath(Landroid/os/IHwBinder$DeathRecipient;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HwServiceBase ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") unlinkToDeath Failed cookie =  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lara/com/hwservice/HwServiceBase;->mCookies:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FW_API_HwSvcBase"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    :cond_0
    iget-object v1, v0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mBinder:Landroid/os/IHwBinder;

    iget-object v2, v0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lara/com/hwservice/HwServiceBase;->onHwBinderDisconnected(Landroid/os/IHwBinder;Ljava/lang/String;)V

    .line 162
    iget-object v1, v0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    iget-object v2, v0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInstanceName:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-direct {p0, v1, v2, v3}, Lara/com/hwservice/HwServiceBase;->getService(Ljava/lang/String;Ljava/lang/String;I)V

    .line 165
    iget-object v1, p0, Lara/com/hwservice/HwServiceBase;->mServiceCookieMap:Ljava/util/HashMap;

    monitor-enter v1

    :try_start_0
    const-string v2, "FW_API_HwSvcBase"

    .line 167
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "serviceDied remove "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    iget-object v0, p0, Lara/com/hwservice/HwServiceBase;->mServiceCookieMap:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    return-void
.end method
