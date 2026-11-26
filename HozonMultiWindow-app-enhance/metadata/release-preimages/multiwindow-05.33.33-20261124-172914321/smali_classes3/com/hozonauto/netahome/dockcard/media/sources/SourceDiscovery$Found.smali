.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;
.super Ljava/lang/Object;
.source "SourceDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Found"
.end annotation


# instance fields
.field final browser:Ljava/lang/String;

.field final evidence:Ljava/lang/String;

.field final label:Ljava/lang/String;

.field final oem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

.field final packageName:Ljava/lang/String;

.field final signer:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const-string v0, ""

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->browser:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->signer:Ljava/lang/String;

    const-string v0, "\u539f\u5382\u97f3\u6e90"

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->evidence:Ljava/lang/String;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->oem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    .line 31
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->browser:Ljava/lang/String;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->signer:Ljava/lang/String;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->evidence:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->oem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    .line 28
    return-void
.end method


# virtual methods
.method register()Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
    .registers 5

    .line 32
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->oem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->browser:Ljava/lang/String;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->signer:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    goto :goto_13

    :cond_11
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->oem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    :goto_13
    return-object v0
.end method
