.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;
.super Ljava/lang/Object;
.source "SourceCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Facts"
.end annotation


# instance fields
.field controls:Ljava/lang/String;

.field lyrics:Ljava/lang/String;

.field media:Ljava/lang/String;

.field nativeField:Z

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 3

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, "\u5f85\u9009\u62e9\u9a8c\u8bc1"

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->media:Ljava/lang/String;

    const-string v0, "\u5f85\u8fde\u63a5"

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->controls:Ljava/lang/String;

    const-string v0, "\u7ecf\u9a8c\u5339\u914d\uff1a\u5f85\u8fde\u63a5"

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyrics:Ljava/lang/String;

    .line 16
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-void
.end method
