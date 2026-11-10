.class public interface abstract Lcom/hozonauto/maplibs/INavi;
.super Ljava/lang/Object;
.source "INavi.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/INavi$Stub;,
        Lcom/hozonauto/maplibs/INavi$Default;
    }
.end annotation


# virtual methods
.method public abstract getNaviService(Ljava/lang/String;)Landroid/os/IBinder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
