.class public Lics/com/runtime/ComTransportSomeipSkeleton;
.super Lics/com/runtime/ComTransportSkeleton;
.source "ComTransportSomeipSkeleton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String; = "ComTransportSomeipSkeleton"


# instance fields
.field private m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Lics/com/runtime/ComTransportSkeleton;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    .line 23
    iput-object p1, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 14
    sget-object v0, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public createEventNotifySession(I)Lics/com/runtime/ComTransportSession;
    .locals 3

    .line 64
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_0

    .line 66
    :try_start_0
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->createEventNotifySession(I)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p1

    .line 67
    new-instance v0, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {v0, p1}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 70
    sget-object v0, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipSkeleton createEventNotifySession() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public createFieldNotifySession(I)Lics/com/runtime/ComTransportSession;
    .locals 3

    .line 78
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_0

    .line 80
    :try_start_0
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->createFieldNotifySession(I)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p1

    .line 81
    new-instance v0, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {v0, p1}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 84
    sget-object v0, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipSkeleton createFieldNotifySession() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public createResponseSession(ILics/com/runtime/ComTransportSession;)Lics/com/runtime/ComTransportSession;
    .locals 2

    .line 92
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    .line 94
    :try_start_0
    check-cast p2, Lics/com/runtime/ComTransportSomeipSession;

    .line 95
    invoke-virtual {p2}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->createResponseSession(ILandroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p1

    .line 96
    new-instance p2, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {p2, p1}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p1

    .line 99
    sget-object p2, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " ComTransportSomeipSkeleton createFieldNotifySession() Exception "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public sendEventNotify(I[BLics/com/runtime/ComTransportSession;)I
    .locals 5

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 133
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-byte v4, p2, v3

    .line 134
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 136
    :cond_0
    check-cast p3, Lics/com/runtime/ComTransportSomeipSession;

    .line 137
    iget-object p2, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz p2, :cond_1

    if-eqz p3, :cond_1

    .line 139
    :try_start_0
    invoke-virtual {p3}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p3

    invoke-interface {p2, p1, v0, p3}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->sendEventNotify(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 141
    sget-object p2, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " ComTransportSomeipSkeleton sendEventNotify() Exception "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return v2
.end method

.method public sendFieldGetResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I
    .locals 7

    .line 174
    new-instance v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;

    invoke-direct {v1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;-><init>()V

    .line 175
    iget-short v0, p1, Lics/com/runtime/ComTransportClientInfo;->family:S

    iput-short v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    .line 176
    iget v0, p1, Lics/com/runtime/ComTransportClientInfo;->ipv4:I

    iput v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    .line 177
    iget v0, p1, Lics/com/runtime/ComTransportClientInfo;->ipv6:I

    iput v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    .line 178
    iget-short v0, p1, Lics/com/runtime/ComTransportClientInfo;->port:S

    iput-short v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    .line 179
    iget-short p1, p1, Lics/com/runtime/ComTransportClientInfo;->protocol:S

    iput-short p1, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    .line 180
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 181
    array-length p1, p4

    const/4 v6, 0x0

    move v0, v6

    :goto_0
    if-ge v0, p1, :cond_0

    aget-byte v2, p4, v0

    .line 182
    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 184
    :cond_0
    check-cast p5, Lics/com/runtime/ComTransportSomeipSession;

    .line 185
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_1

    if-eqz p5, :cond_1

    .line 187
    :try_start_0
    invoke-virtual {p5}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object v5

    move v2, p2

    move v3, p3

    invoke-interface/range {v0 .. v5}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->sendFieldGetResponse(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v6
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 189
    sget-object p2, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, " ComTransportSomeipSkeleton sendFieldGetResponse() Exception "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return v6
.end method

.method public sendFieldNotify(I[BLics/com/runtime/ComTransportSession;)I
    .locals 5

    .line 198
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 199
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-byte v4, p2, v3

    .line 200
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 202
    :cond_0
    check-cast p3, Lics/com/runtime/ComTransportSomeipSession;

    .line 203
    iget-object p2, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz p2, :cond_1

    if-eqz p3, :cond_1

    .line 205
    :try_start_0
    invoke-virtual {p3}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p3

    invoke-interface {p2, p1, v0, p3}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->sendFieldNotify(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 207
    sget-object p2, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " ComTransportSomeipSkeleton sendFieldNotify() Exception "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return v2
.end method

.method public sendFieldSetResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I
    .locals 7

    .line 150
    new-instance v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;

    invoke-direct {v1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;-><init>()V

    .line 151
    iget-short v0, p1, Lics/com/runtime/ComTransportClientInfo;->family:S

    iput-short v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    .line 152
    iget v0, p1, Lics/com/runtime/ComTransportClientInfo;->ipv4:I

    iput v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    .line 153
    iget v0, p1, Lics/com/runtime/ComTransportClientInfo;->ipv6:I

    iput v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    .line 154
    iget-short v0, p1, Lics/com/runtime/ComTransportClientInfo;->port:S

    iput-short v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    .line 155
    iget-short p1, p1, Lics/com/runtime/ComTransportClientInfo;->protocol:S

    iput-short p1, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    .line 156
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 157
    array-length p1, p4

    const/4 v6, 0x0

    move v0, v6

    :goto_0
    if-ge v0, p1, :cond_0

    aget-byte v2, p4, v0

    .line 158
    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 160
    :cond_0
    check-cast p5, Lics/com/runtime/ComTransportSomeipSession;

    .line 161
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_1

    if-eqz p5, :cond_1

    .line 163
    :try_start_0
    invoke-virtual {p5}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object v5

    move v2, p2

    move v3, p3

    invoke-interface/range {v0 .. v5}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->sendFieldSetResponse(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v6
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 165
    sget-object p2, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, " ComTransportSomeipSkeleton sendFieldSetResponse() Exception "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return v6
.end method

.method public sendMethodResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I
    .locals 7

    .line 108
    new-instance v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;

    invoke-direct {v1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;-><init>()V

    .line 109
    iget-short v0, p1, Lics/com/runtime/ComTransportClientInfo;->family:S

    iput-short v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    .line 110
    iget v0, p1, Lics/com/runtime/ComTransportClientInfo;->ipv4:I

    iput v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    .line 111
    iget v0, p1, Lics/com/runtime/ComTransportClientInfo;->ipv6:I

    iput v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    .line 112
    iget-short v0, p1, Lics/com/runtime/ComTransportClientInfo;->port:S

    iput-short v0, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    .line 113
    iget-short p1, p1, Lics/com/runtime/ComTransportClientInfo;->protocol:S

    iput-short p1, v1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    .line 114
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 115
    array-length p1, p4

    const/4 v6, 0x0

    move v0, v6

    :goto_0
    if-ge v0, p1, :cond_0

    aget-byte v2, p4, v0

    .line 116
    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 118
    :cond_0
    check-cast p5, Lics/com/runtime/ComTransportSomeipSession;

    .line 119
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_1

    if-eqz p5, :cond_1

    .line 121
    :try_start_0
    invoke-virtual {p5}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object v5

    move v2, p2

    move v3, p3

    invoke-interface/range {v0 .. v5}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->sendMethodResponse(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v6
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 123
    sget-object p2, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, " ComTransportSomeipSkeleton sendMethodResponse() Exception "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return v6
.end method

.method public setCallback(Lics/com/runtime/ComTransportSkeletonCallback;)V
    .locals 3

    .line 28
    new-instance v0, Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;

    invoke-direct {v0, p0, p1}, Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;-><init>(Lics/com/runtime/ComTransportSomeipSkeleton;Lics/com/runtime/ComTransportSkeletonCallback;)V

    .line 29
    iget-object p1, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz p1, :cond_0

    .line 31
    :try_start_0
    invoke-interface {p1, v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->setCallback(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeletonCallback;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 33
    sget-object v0, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipSkeleton setCallback() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public start()I
    .locals 4

    .line 41
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_0

    .line 43
    :try_start_0
    invoke-interface {v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->start()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 45
    sget-object v1, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " ComTransportSomeipSkeleton start() Exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public stop()V
    .locals 4

    .line 53
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_0

    .line 55
    :try_start_0
    invoke-interface {v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->stop()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 57
    sget-object v1, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " ComTransportSomeipSkeleton stop() Exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method
