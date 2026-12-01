.class Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;
.super Ljava/lang/Object;
.source "OemMetadataSnapshot.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->dispatchNative(Ljava/lang/Object;Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

.field final synthetic val$rawPlaying:Z

.field final synthetic val$realCallback:Ljava/lang/Object;

.field final synthetic val$realId:I

.field final synthetic val$realSequence:J

.field final synthetic val$realValue:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$realCallback:Ljava/lang/Object;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$realValue:Ljava/lang/Object;

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$realId:I

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$realSequence:J

    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iput-boolean p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$rawPlaying:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 108
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$realCallback:Ljava/lang/Object;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$realValue:Ljava/lang/Object;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$realId:I

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$realSequence:J

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-boolean v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;->val$rawPlaying:Z

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$800(Ljava/lang/Object;Ljava/lang/Object;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Z)V

    return-void
.end method
