.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;
.super Ljava/lang/Object;
.source "SourceDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Result"
.end annotation


# instance fields
.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;",
            ">;"
        }
    .end annotation
.end field

.field final reason:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;->items:Ljava/util/List;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;->reason:Ljava/lang/String;

    return-void
.end method
