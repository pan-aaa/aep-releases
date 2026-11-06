.class public Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;
.super Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxyCallback$Stub;
.source "ComTransportSomeipProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lics/com/runtime/ComTransportSomeipProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ComTransportSomeipProxyCallback"
.end annotation


# instance fields
.field private m_callback:Lics/com/runtime/ComTransportProxyCallback;

.field final synthetic this$0:Lics/com/runtime/ComTransportSomeipProxy;


# direct methods
.method public constructor <init>(Lics/com/runtime/ComTransportSomeipProxy;Lics/com/runtime/ComTransportProxyCallback;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;->this$0:Lics/com/runtime/ComTransportSomeipProxy;

    invoke-direct {p0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxyCallback$Stub;-><init>()V

    const/4 p1, 0x0

    .line 202
    iput-object p1, p0, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;->m_callback:Lics/com/runtime/ComTransportProxyCallback;

    .line 205
    iput-object p2, p0, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;->m_callback:Lics/com/runtime/ComTransportProxyCallback;

    return-void
.end method


# virtual methods
.method public onEventNotify(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")V"
        }
    .end annotation

    .line 257
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 258
    :goto_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 259
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 261
    :cond_0
    new-instance p2, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {p2, p3}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V

    .line 262
    iget-object p3, p0, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;->m_callback:Lics/com/runtime/ComTransportProxyCallback;

    if-eqz p3, :cond_1

    .line 263
    invoke-interface {p3, p1, v0, p2}, Lics/com/runtime/ComTransportProxyCallback;->onEventNotify(I[BLics/com/runtime/ComTransportSession;)V

    goto :goto_1

    .line 265
    :cond_1
    invoke-static {}, Lics/com/runtime/ComTransportSomeipProxy;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, " ComTransportSomeipProxy onEventNotify() no callback!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public onEventSubscribedStateChanged(II)V
    .locals 1

    .line 285
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;->m_callback:Lics/com/runtime/ComTransportProxyCallback;

    if-eqz v0, :cond_0

    .line 286
    invoke-interface {v0, p1, p2}, Lics/com/runtime/ComTransportProxyCallback;->onEventSubscribedStateChanged(II)V

    goto :goto_0

    .line 288
    :cond_0
    invoke-static {}, Lics/com/runtime/ComTransportSomeipProxy;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, " ComTransportSomeipProxy onEventSubscribedStateChanged() no callback!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public onFieldGetResponse(IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")V"
        }
    .end annotation

    .line 243
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 244
    :goto_0
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 245
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 247
    :cond_0
    new-instance p3, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {p3, p4}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V

    .line 248
    iget-object p4, p0, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;->m_callback:Lics/com/runtime/ComTransportProxyCallback;

    if-eqz p4, :cond_1

    .line 249
    invoke-interface {p4, p1, p2, v0, p3}, Lics/com/runtime/ComTransportProxyCallback;->onFieldGetResponse(II[BLics/com/runtime/ComTransportSession;)V

    goto :goto_1

    .line 251
    :cond_1
    invoke-static {}, Lics/com/runtime/ComTransportSomeipProxy;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, " ComTransportSomeipProxy onFieldGetResponse() no callback!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public onFieldNotify(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")V"
        }
    .end annotation

    .line 271
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 272
    :goto_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 273
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 275
    :cond_0
    new-instance p2, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {p2, p3}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V

    .line 276
    iget-object p3, p0, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;->m_callback:Lics/com/runtime/ComTransportProxyCallback;

    if-eqz p3, :cond_1

    .line 277
    invoke-interface {p3, p1, v0, p2}, Lics/com/runtime/ComTransportProxyCallback;->onFieldNotify(I[BLics/com/runtime/ComTransportSession;)V

    goto :goto_1

    .line 279
    :cond_1
    invoke-static {}, Lics/com/runtime/ComTransportSomeipProxy;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, " ComTransportSomeipProxy onFieldNotify() no callback!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public onFieldSetResponse(IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")V"
        }
    .end annotation

    .line 229
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 230
    :goto_0
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 231
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 233
    :cond_0
    new-instance p3, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {p3, p4}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V

    .line 234
    iget-object p4, p0, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;->m_callback:Lics/com/runtime/ComTransportProxyCallback;

    if-eqz p4, :cond_1

    .line 235
    invoke-interface {p4, p1, p2, v0, p3}, Lics/com/runtime/ComTransportProxyCallback;->onFieldSetResponse(II[BLics/com/runtime/ComTransportSession;)V

    goto :goto_1

    .line 237
    :cond_1
    invoke-static {}, Lics/com/runtime/ComTransportSomeipProxy;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, " ComTransportSomeipProxy onFieldSetResponse() no callback!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public onFieldSubscribedStateChanged(II)V
    .locals 1

    .line 294
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;->m_callback:Lics/com/runtime/ComTransportProxyCallback;

    if-eqz v0, :cond_0

    .line 295
    invoke-interface {v0, p1, p2}, Lics/com/runtime/ComTransportProxyCallback;->onFieldSubscribedStateChanged(II)V

    goto :goto_0

    .line 297
    :cond_0
    invoke-static {}, Lics/com/runtime/ComTransportSomeipProxy;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, " ComTransportSomeipProxy onFieldSubscribedStateChanged() no callback!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public onMethodResponse(IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")V"
        }
    .end annotation

    .line 215
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 216
    :goto_0
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 217
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 219
    :cond_0
    new-instance p3, Lics/com/runtime/ComTransportSomeipSession;

    invoke-direct {p3, p4}, Lics/com/runtime/ComTransportSomeipSession;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V

    .line 220
    iget-object p4, p0, Lics/com/runtime/ComTransportSomeipProxy$ComTransportSomeipProxyCallback;->m_callback:Lics/com/runtime/ComTransportProxyCallback;

    if-eqz p4, :cond_1

    .line 221
    invoke-interface {p4, p1, p2, v0, p3}, Lics/com/runtime/ComTransportProxyCallback;->onMethodResponse(II[BLics/com/runtime/ComTransportSession;)V

    goto :goto_1

    .line 223
    :cond_1
    invoke-static {}, Lics/com/runtime/ComTransportSomeipProxy;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, " ComTransportSomeipProxy onMethodResponse() no callback!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public onServiceStateChanged(I)V
    .locals 0

    return-void
.end method
