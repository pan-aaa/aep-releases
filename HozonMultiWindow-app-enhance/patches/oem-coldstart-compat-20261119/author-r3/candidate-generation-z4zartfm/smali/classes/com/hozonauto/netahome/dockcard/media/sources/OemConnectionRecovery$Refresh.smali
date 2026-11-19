.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Refresh;
.super Ljava/lang/Object;
.source "OemConnectionRecovery.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Refresh"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$1;)V
    .registers 2

    .line 197
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Refresh;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 198
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->access$400()V

    return-void
.end method
