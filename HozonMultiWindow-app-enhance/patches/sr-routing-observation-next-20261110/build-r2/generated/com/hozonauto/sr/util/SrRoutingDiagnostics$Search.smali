.class final Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;
.super Ljava/lang/Object;
.source "SrRoutingDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/SrRoutingDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Search"
.end annotation


# instance fields
.field final deadline:J

.field flags:I

.field visited:I


# direct methods
.method constructor <init>(J)V
    .registers 3

    .line 283
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->deadline:J

    return-void
.end method
