.class public interface abstract Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;
.super Ljava/lang/Object;
.source "CarLanServiceListener.java"


# virtual methods
.method public abstract onConnected()V
.end method

.method public abstract onDisconnected()V
.end method

.method public onNaviActionMessage(Lhozonauto/carlan/CommonMessage;)V
    .registers 2
    .param p1    # Lhozonauto/carlan/CommonMessage;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method
