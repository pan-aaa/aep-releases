.class public Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;
.super Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeletonCallback$Stub;
.source "ComTransportSomeipSkeleton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lics/com/runtime/ComTransportSomeipSkeleton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ComTransportSomeipSkeletonCallback"
.end annotation


# instance fields
.field private m_callback:Lics/com/runtime/ComTransportSkeletonCallback;

.field final synthetic this$0:Lics/com/runtime/ComTransportSomeipSkeleton;


# direct methods
.method public constructor <init>(Lics/com/runtime/ComTransportSomeipSkeleton;Lics/com/runtime/ComTransportSkeletonCallback;)V
    .registers 3

    .line 217
    iput-object p1, p0, Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;->this$0:Lics/com/runtime/ComTransportSomeipSkeleton;

    invoke-direct {p0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeletonCallback$Stub;-><init>()V

    const/4 p1, 0x0

    .line 215
    iput-object p1, p0, Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;->m_callback:Lics/com/runtime/ComTransportSkeletonCallback;

    .line 218
    iput-object p2, p0, Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;->m_callback:Lics/com/runtime/ComTransportSkeletonCallback;

    return-void
.end method


# virtual methods
.method public onFieldGetRequest(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")V"
        }
    .end annotation

    .line 272
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v4, v0, [B

    const/4 v0, 0x0

    .line 273
    :goto_7
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 274
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Byte;

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    aput-byte v1, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 276
    :cond_1c
    new-instance v5, Lics/com/runtime/ComTransportClientInfo;

    invoke-direct {v5}, Lics/com/runtime/ComTransportClientInfo;-><init>()V

    .line 277
    iget-short p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    iput-short p2, v5, Lics/com/runtime/ComTransportClientInfo;->family:S

    .line 278
    iget p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    iput p2, v5, Lics/com/runtime/ComTransportClientInfo;->ipv4:I

    .line 279
    iget p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    iput p2, v5, Lics/com/runtime/ComTransportClientInfo;->ipv6:I

    .line 280
    iget-short p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    iput-short p2, v5, Lics/com/runtime/ComTransportClientInfo;->port:S

    .line 281
    iget-short p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    iput-short p2, v5, Lics/com/runtime/ComTransportClientInfo;->protocol:S

    .line 282
    new-instance v6, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {v6, p4}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V

    .line 283
    iget-object v1, p0, Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;->m_callback:Lics/com/runtime/ComTransportSkeletonCallback;

    if-eqz v1, :cond_44

    const/4 v3, 0x0

    move v2, p1

    .line 284
    invoke-interface/range {v1 .. v6}, Lics/com/runtime/ComTransportSkeletonCallback;->onFieldGetRequest(II[BLics/com/runtime/ComTransportClientInfo;Lics/com/runtime/ComTransportSession;)V

    goto :goto_4d

    .line 286
    :cond_44
    invoke-static {}, Lics/com/runtime/ComTransportSomeipSkeleton;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, " ComTransportSomeipSkeleton onFieldSetRequest() no callback!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4d
    return-void
.end method

.method public onFieldSetRequest(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")V"
        }
    .end annotation

    .line 252
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v4, v0, [B

    const/4 v0, 0x0

    .line 253
    :goto_7
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 254
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Byte;

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    aput-byte v1, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 256
    :cond_1c
    new-instance v5, Lics/com/runtime/ComTransportClientInfo;

    invoke-direct {v5}, Lics/com/runtime/ComTransportClientInfo;-><init>()V

    .line 257
    iget-short p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    iput-short p2, v5, Lics/com/runtime/ComTransportClientInfo;->family:S

    .line 258
    iget p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    iput p2, v5, Lics/com/runtime/ComTransportClientInfo;->ipv4:I

    .line 259
    iget p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    iput p2, v5, Lics/com/runtime/ComTransportClientInfo;->ipv6:I

    .line 260
    iget-short p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    iput-short p2, v5, Lics/com/runtime/ComTransportClientInfo;->port:S

    .line 261
    iget-short p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    iput-short p2, v5, Lics/com/runtime/ComTransportClientInfo;->protocol:S

    .line 262
    new-instance v6, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {v6, p4}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V

    .line 263
    iget-object v1, p0, Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;->m_callback:Lics/com/runtime/ComTransportSkeletonCallback;

    if-eqz v1, :cond_44

    const/4 v3, 0x0

    move v2, p1

    .line 264
    invoke-interface/range {v1 .. v6}, Lics/com/runtime/ComTransportSkeletonCallback;->onFieldSetRequest(II[BLics/com/runtime/ComTransportClientInfo;Lics/com/runtime/ComTransportSession;)V

    goto :goto_4d

    .line 266
    :cond_44
    invoke-static {}, Lics/com/runtime/ComTransportSomeipSkeleton;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, " ComTransportSomeipSkeleton onFieldSetRequest() no callback!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4d
    return-void
.end method

.method public onMethodRequest(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")V"
        }
    .end annotation

    .line 232
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v4, v0, [B

    const/4 v0, 0x0

    .line 233
    :goto_7
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 234
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Byte;

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    aput-byte v1, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 236
    :cond_1c
    new-instance v5, Lics/com/runtime/ComTransportClientInfo;

    invoke-direct {v5}, Lics/com/runtime/ComTransportClientInfo;-><init>()V

    .line 237
    iget-short p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    iput-short p2, v5, Lics/com/runtime/ComTransportClientInfo;->family:S

    .line 238
    iget p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    iput p2, v5, Lics/com/runtime/ComTransportClientInfo;->ipv4:I

    .line 239
    iget p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    iput p2, v5, Lics/com/runtime/ComTransportClientInfo;->ipv6:I

    .line 240
    iget-short p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    iput-short p2, v5, Lics/com/runtime/ComTransportClientInfo;->port:S

    .line 241
    iget-short p2, p3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    iput-short p2, v5, Lics/com/runtime/ComTransportClientInfo;->protocol:S

    .line 242
    new-instance v6, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {v6, p4}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V

    .line 243
    iget-object v1, p0, Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;->m_callback:Lics/com/runtime/ComTransportSkeletonCallback;

    if-eqz v1, :cond_44

    const/4 v3, 0x0

    move v2, p1

    .line 244
    invoke-interface/range {v1 .. v6}, Lics/com/runtime/ComTransportSkeletonCallback;->onMethodRequest(II[BLics/com/runtime/ComTransportClientInfo;Lics/com/runtime/ComTransportSession;)V

    goto :goto_4d

    .line 246
    :cond_44
    invoke-static {}, Lics/com/runtime/ComTransportSomeipSkeleton;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, " ComTransportSomeipSkeleton onMethodRequest() no callback!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4d
    return-void
.end method

.method public onServiceStateChanged(I)V
    .registers 3

    .line 223
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSkeleton$ComTransportSomeipSkeletonCallback;->m_callback:Lics/com/runtime/ComTransportSkeletonCallback;

    if-eqz v0, :cond_8

    .line 224
    invoke-interface {v0, p1}, Lics/com/runtime/ComTransportSkeletonCallback;->onServiceStateChanged(I)V

    goto :goto_11

    .line 226
    :cond_8
    invoke-static {}, Lics/com/runtime/ComTransportSomeipSkeleton;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, " ComTransportSomeipSkeleton onServiceStateChanged() no callback!"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_11
    return-void
.end method
