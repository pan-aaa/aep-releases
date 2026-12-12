.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;
.super Ljava/lang/Object;
.source "OemMetadataSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Result"
.end annotation


# instance fields
.field final failed:Z

.field final request:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

.field final value:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;Ljava/lang/Object;Z)V
    .registers 4

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;->request:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;->value:Ljava/lang/Object;

    iput-boolean p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;->failed:Z

    return-void
.end method
