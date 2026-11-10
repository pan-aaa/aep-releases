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
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;)V
    .registers 3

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
    .registers 1

    .line 14
    sget-object v0, Lics/com/runtime/ComTransportSomeipSkeleton;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public createEventNotifySession(I)Lics/com/runtime/ComTransportSession;
    .registers 5

    .line 64
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_25

    .line 66
    :try_start_4
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->createEventNotifySession(I)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p1

    .line 67
    new-instance v0, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {v0, p1}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_d} :catch_e

    return-object v0

    :catch_e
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

    :cond_25
    const/4 p1, 0x0

    return-object p1
.end method

.method public createFieldNotifySession(I)Lics/com/runtime/ComTransportSession;
    .registers 5

    .line 78
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_25

    .line 80
    :try_start_4
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->createFieldNotifySession(I)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p1

    .line 81
    new-instance v0, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {v0, p1}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_d} :catch_e

    return-object v0

    :catch_e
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

    :cond_25
    const/4 p1, 0x0

    return-object p1
.end method

.method public createResponseSession(ILics/com/runtime/ComTransportSession;)Lics/com/runtime/ComTransportSession;
    .registers 5

    .line 92
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_2d

    if-eqz p2, :cond_2d

    .line 94
    :try_start_6
    check-cast p2, Lics/com/runtime/ComTransportSomeipSession;

    .line 95
    invoke-virtual {p2}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->createResponseSession(ILandroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p1

    .line 96
    new-instance p2, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {p2, p1}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_15} :catch_16

    return-object p2

    :catch_16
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

    :cond_2d
    const/4 p1, 0x0

    return-object p1
.end method

.method public sendEventNotify(I[BLics/com/runtime/ComTransportSession;)I
    .registers 9

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 133
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_16

    aget-byte v4, p2, v3

    .line 134
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 136
    :cond_16
    check-cast p3, Lics/com/runtime/ComTransportSomeipSession;

    .line 137
    iget-object p2, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz p2, :cond_3e

    if-eqz p3, :cond_3e

    .line 139
    :try_start_1e
    invoke-virtual {p3}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p3

    invoke-interface {p2, p1, v0, p3}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->sendEventNotify(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v2
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_26} :catch_27

    goto :goto_3e

    :catch_27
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

    :cond_3e
    :goto_3e
    return v2
.end method

.method public sendFieldGetResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I
    .registers 13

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

    :goto_21
    if-ge v0, p1, :cond_2f

    aget-byte v2, p4, v0

    .line 182
    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 184
    :cond_2f
    check-cast p5, Lics/com/runtime/ComTransportSomeipSession;

    .line 185
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_59

    if-eqz p5, :cond_59

    .line 187
    :try_start_37
    invoke-virtual {p5}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object v5

    move v2, p2

    move v3, p3

    invoke-interface/range {v0 .. v5}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->sendFieldGetResponse(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v6
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_41} :catch_42

    goto :goto_59

    :catch_42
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

    :cond_59
    :goto_59
    return v6
.end method

.method public sendFieldNotify(I[BLics/com/runtime/ComTransportSession;)I
    .registers 9

    .line 198
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 199
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_16

    aget-byte v4, p2, v3

    .line 200
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 202
    :cond_16
    check-cast p3, Lics/com/runtime/ComTransportSomeipSession;

    .line 203
    iget-object p2, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz p2, :cond_3e

    if-eqz p3, :cond_3e

    .line 205
    :try_start_1e
    invoke-virtual {p3}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p3

    invoke-interface {p2, p1, v0, p3}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->sendFieldNotify(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v2
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_26} :catch_27

    goto :goto_3e

    :catch_27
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

    :cond_3e
    :goto_3e
    return v2
.end method

.method public sendFieldSetResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I
    .registers 13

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

    :goto_21
    if-ge v0, p1, :cond_2f

    aget-byte v2, p4, v0

    .line 158
    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 160
    :cond_2f
    check-cast p5, Lics/com/runtime/ComTransportSomeipSession;

    .line 161
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_59

    if-eqz p5, :cond_59

    .line 163
    :try_start_37
    invoke-virtual {p5}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object v5

    move v2, p2

    move v3, p3

    invoke-interface/range {v0 .. v5}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->sendFieldSetResponse(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v6
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_41} :catch_42

    goto :goto_59

    :catch_42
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

    :cond_59
    :goto_59
    return v6
.end method

.method public sendMethodResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I
    .registers 13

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

    :goto_21
    if-ge v0, p1, :cond_2f

    aget-byte v2, p4, v0

    .line 116
    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 118
    :cond_2f
    check-cast p5, Lics/com/runtime/ComTransportSomeipSession;

    .line 119
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_59

    if-eqz p5, :cond_59

    .line 121
    :try_start_37
    invoke-virtual {p5}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object v5

    move v2, p2

    move v3, p3

    invoke-interface/range {v0 .. v5}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->sendMethodResponse(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I

    move-result v6
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_41} :catch_42

    goto :goto_59

    :catch_42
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

    :cond_59
    :goto_59
    return v6
.end method

.method public setCallback(Lics/com/runtime/ComTransportSkeletonCallback;)V
    .registers 5

    .line 28
    new-instance v0, Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;

    invoke-direct {v0, p0, p1}, Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;-><init>(Lics/com/runtime/ComTransportSomeipSkeleton;Lics/com/runtime/ComTransportSkeletonCallback;)V

    .line 29
    iget-object p1, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz p1, :cond_24

    .line 31
    :try_start_9
    invoke-interface {p1, v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->setCallback(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeletonCallback;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_c} :catch_d

    goto :goto_24

    :catch_d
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

    :cond_24
    :goto_24
    return-void
.end method

.method public start()I
    .registers 5

    .line 41
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_20

    .line 43
    :try_start_4
    invoke-interface {v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->start()I

    move-result v0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_8} :catch_9

    goto :goto_21

    :catch_9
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

    :cond_20
    const/4 v0, 0x0

    :goto_21
    return v0
.end method

.method public stop()V
    .registers 5

    .line 53
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton;->m_someipBindingSkeleton:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v0, :cond_1f

    .line 55
    :try_start_4
    invoke-interface {v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->stop()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_1f

    :catch_8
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

    :cond_1f
    :goto_1f
    return-void
.end method
