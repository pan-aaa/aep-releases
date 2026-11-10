.class public Lcom/hozonauto/netahome/dockcard/app/DockLifecyclesImpl;
.super Ljava/lang/Object;
.source "DockLifecyclesImpl.java"

# interfaces
.implements Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public attachBaseContext(Landroid/content/Context;)V
    .registers 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method
