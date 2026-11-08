.class Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$1;
.super Ljava/lang/Object;
.source "SourceDiscovery.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery;->scan(Landroid/content/Context;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;)I
    .registers 5

    .line 65
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    iget-object v1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_12

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    :cond_12
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 64
    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    check-cast p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$1;->compare(Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;)I

    move-result p1

    return p1
.end method
