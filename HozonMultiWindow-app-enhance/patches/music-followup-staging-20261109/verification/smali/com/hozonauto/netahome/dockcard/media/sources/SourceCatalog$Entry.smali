.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
.super Ljava/lang/Object;
.source "SourceCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entry"
.end annotation


# instance fields
.field public final browserClass:Ljava/lang/String;

.field public final key:Ljava/lang/String;

.field public final label:Ljava/lang/String;

.field public final oemId:I

.field public final packageName:Ljava/lang/String;

.field public final signerSha256:Ljava/lang/String;

.field public final uiId:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->oemId:I

    .line 16
    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserClass:Ljava/lang/String;

    iput-object p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    .line 17
    return-void
.end method


# virtual methods
.method public browserComponent()Landroid/content/ComponentName;
    .registers 4

    .line 19
    new-instance v0, Landroid/content/ComponentName;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserClass:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public external()Z
    .registers 2

    .line 18
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->oemId:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
