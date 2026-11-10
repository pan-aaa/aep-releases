.class final Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;
.super Ljava/lang/Object;
.source "SrRoutingDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/SrRoutingDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Scope"
.end annotation


# instance fields
.field final call:I

.field final depth:I

.field final owner:I

.field final previous:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

.field final r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

.field final source:I


# direct methods
.method constructor <init>(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IIII)V
    .registers 7

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 268
    iput-object p1, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    iput-object p2, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->previous:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    iput p3, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->source:I

    iput p4, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->owner:I

    iput p5, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->call:I

    iput p6, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->depth:I

    .line 269
    return-void
.end method
