.class public Lics/com/runtime/ComTransportSomeipProxy;
.super Lics/com/runtime/ComTransportProxy;
.source "ComTransportSomeipProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String; = "ComTransportSomeipProxy"


# instance fields
.field private m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;)V
    .registers 3

    .line 19
    invoke-direct {p0}, Lics/com/runtime/ComTransportProxy;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    .line 20
    iput-object p1, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .registers 1

    .line 13
    sget-object v0, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public createFieldGetSession(I)Lics/com/runtime/ComTransportSession;
    .registers 5

    .line 89
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz v0, :cond_25

    .line 91
    :try_start_4
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->createFieldGetSession(I)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p1

    .line 92
    new-instance v0, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {v0, p1}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_d} :catch_e

    return-object v0

    :catch_e
    move-exception p1

    .line 95
    sget-object v0, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipProxy start() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    const/4 p1, 0x0

    return-object p1
.end method

.method public createFieldSetSession(I)Lics/com/runtime/ComTransportSession;
    .registers 5

    .line 75
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz v0, :cond_25

    .line 77
    :try_start_4
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->createFieldSetSession(I)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p1

    .line 78
    new-instance v0, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {v0, p1}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_d} :catch_e

    return-object v0

    :catch_e
    move-exception p1

    .line 81
    sget-object v0, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipProxy start() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    const/4 p1, 0x0

    return-object p1
.end method

.method public createMethodSession(I)Lics/com/runtime/ComTransportSession;
    .registers 5

    .line 61
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz v0, :cond_25

    .line 63
    :try_start_4
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->createMethodSession(I)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p1

    .line 64
    new-instance v0, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {v0, p1}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_d} :catch_e

    return-object v0

    :catch_e
    move-exception p1

    .line 67
    sget-object v0, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipProxy start() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    const/4 p1, 0x0

    return-object p1
.end method

.method public sendFieldGetRequest(I[BLics/com/runtime/ComTransportSession;)I
    .registers 9

    .line 162
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 163
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_16

    aget-byte v4, p2, v3

    .line 164
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 166
    :cond_16
    check-cast p3, Lics/com/runtime/ComTransportSomeipSession;

    .line 167
    iget-object p2, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz p2, :cond_3e

    if-eqz p3, :cond_3e

    .line 169
    :try_start_1e
    invoke-virtual {p3}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p3

    invoke-interface {p2, p1, v0, p3}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->sendFieldGetRequest(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v2
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_26} :catch_27

    goto :goto_3e

    :catch_27
    move-exception p1

    .line 171
    sget-object p2, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " ComTransportSomeipProxy start() Exception "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3e
    :goto_3e
    return v2
.end method

.method public sendFieldSetRequest(I[BLics/com/runtime/ComTransportSession;)I
    .registers 9

    .line 144
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 145
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_16

    aget-byte v4, p2, v3

    .line 146
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 148
    :cond_16
    check-cast p3, Lics/com/runtime/ComTransportSomeipSession;

    .line 149
    iget-object p2, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz p2, :cond_3e

    if-eqz p3, :cond_3e

    .line 151
    :try_start_1e
    invoke-virtual {p3}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p3

    invoke-interface {p2, p1, v0, p3}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->sendFieldSetRequest(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v2
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_26} :catch_27

    goto :goto_3e

    :catch_27
    move-exception p1

    .line 153
    sget-object p2, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " ComTransportSomeipProxy start() Exception "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3e
    :goto_3e
    return v2
.end method

.method public sendMethodRequest(I[BZLics/com/runtime/ComTransportSession;)I
    .registers 10

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 105
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_16

    aget-byte v4, p2, v3

    .line 106
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 108
    :cond_16
    check-cast p4, Lics/com/runtime/ComTransportSomeipSession;

    .line 109
    iget-object p2, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz p2, :cond_3e

    if-eqz p4, :cond_3e

    .line 111
    :try_start_1e
    invoke-virtual {p4}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p4

    invoke-interface {p2, p1, v0, p3, p4}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->sendMethodRequest(ILjava/util/ArrayList;ZLandroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v2
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_26} :catch_27

    goto :goto_3e

    :catch_27
    move-exception p1

    .line 113
    sget-object p2, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, " ComTransportSomeipProxy start() Exception "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3e
    :goto_3e
    return v2
.end method

.method public setCallback(Lics/com/runtime/ComTransportProxyCallback;)V
    .registers 5

    .line 25
    new-instance v0, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;

    invoke-direct {v0, p0, p1}, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;-><init>(Lics/com/runtime/ComTransportSomeipProxy;Lics/com/runtime/ComTransportProxyCallback;)V

    .line 26
    iget-object p1, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz p1, :cond_24

    .line 28
    :try_start_9
    invoke-interface {p1, v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->setCallback(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxyCallback;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_c} :catch_d

    goto :goto_24

    :catch_d
    move-exception p1

    .line 30
    sget-object v0, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipProxy setCallback() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_24
    :goto_24
    return-void
.end method

.method public start()I
    .registers 5

    .line 38
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz v0, :cond_20

    .line 40
    :try_start_4
    invoke-interface {v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->start()I

    move-result v0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_8} :catch_9

    goto :goto_21

    :catch_9
    move-exception v0

    .line 42
    sget-object v1, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " ComTransportSomeipProxy start() Exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_20
    const/4 v0, 0x0

    :goto_21
    return v0
.end method

.method public stop()V
    .registers 5

    .line 50
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz v0, :cond_1f

    .line 52
    :try_start_4
    invoke-interface {v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->stop()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_1f

    :catch_8
    move-exception v0

    .line 54
    sget-object v1, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " ComTransportSomeipProxy stop() Exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    :goto_1f
    return-void
.end method

.method public subscribeEvent(I)V
    .registers 5

    .line 121
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz v0, :cond_1f

    .line 123
    :try_start_4
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->subscribeEvent(I)I
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_1f

    :catch_8
    move-exception p1

    .line 125
    sget-object v0, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipProxy start() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    :goto_1f
    return-void
.end method

.method public subscribeField(I)V
    .registers 5

    .line 179
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz v0, :cond_1f

    .line 181
    :try_start_4
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->subscribeField(I)I
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_1f

    :catch_8
    move-exception p1

    .line 183
    sget-object v0, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipProxy start() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    :goto_1f
    return-void
.end method

.method public unsubscribeEvent(I)V
    .registers 5

    .line 132
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz v0, :cond_1f

    .line 134
    :try_start_4
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->unsubscribeEvent(I)I
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_1f

    :catch_8
    move-exception p1

    .line 136
    sget-object v0, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipProxy start() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    :goto_1f
    return-void
.end method

.method public unsubscribeField(I)V
    .registers 5

    .line 190
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy;->m_someipBindingProxy:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    if-eqz v0, :cond_1f

    .line 192
    :try_start_4
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;->unsubscribeField(I)I
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_1f

    :catch_8
    move-exception p1

    .line 194
    sget-object v0, Lics/com/runtime/ComTransportSomeipProxy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipProxy start() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    :goto_1f
    return-void
.end method
