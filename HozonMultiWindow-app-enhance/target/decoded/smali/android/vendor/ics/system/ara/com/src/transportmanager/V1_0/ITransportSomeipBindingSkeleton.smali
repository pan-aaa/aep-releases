.class public interface abstract Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;
.super Ljava/lang/Object;
.source "ITransportSomeipBindingSkeleton.java"

# interfaces
.implements Landroid/hidl/base/V1_0/IBase;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton$Proxy;
    }
.end annotation


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "android.vendor.ics.system.ara.com.src.transportmanager@1.0::ITransportSomeipBindingSkeleton"

    .line 18
    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 20
    instance-of v3, v2, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    if-eqz v3, :cond_1

    .line 21
    check-cast v2, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    return-object v2

    .line 24
    :cond_1
    new-instance v2, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton$Proxy;

    invoke-direct {v2, p0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 27
    :try_start_0
    invoke-interface {v2}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 28
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_2

    return-object v2

    :catch_0
    :cond_3
    return-object v0
.end method


# virtual methods
.method public abstract createEventNotifySession(I)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract createFieldNotifySession(I)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract createResponseSession(ILandroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract interfaceChain()Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract sendEventNotify(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract sendFieldGetResponse(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;",
            "II",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract sendFieldNotify(ILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract sendFieldSetResponse(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;",
            "II",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract sendMethodResponse(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;IILjava/util/ArrayList;Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;",
            "II",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;",
            "Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract setCallback(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeletonCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract start()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract stop()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
