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

.field final packageName:Ljava/lang/String;

.field final signer:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->browser:Ljava/lang/String;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->signer:Ljava/lang/String;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->evidence:Ljava/lang/String;

    .line 25
    return-void
.end method


# virtual methods
.method register()Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
    .registers 5

    .line 26
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->browser:Ljava/lang/String;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->signer:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    return-object v0
.end method
