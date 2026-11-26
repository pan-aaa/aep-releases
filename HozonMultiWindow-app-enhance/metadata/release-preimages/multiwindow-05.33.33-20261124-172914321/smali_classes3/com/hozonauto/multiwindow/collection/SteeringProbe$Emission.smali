.class public final Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;
.super Ljava/lang/Object;
.source "SteeringProbe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/collection/SteeringProbe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Emission"
.end annotation


# instance fields
.field final ep:J

.field final gen:J

.field final health:J

.field final revision:J

.field final seqs:[J

.field public final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;JJJJ[J)V
    .registers 11

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->text:Ljava/lang/String;

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->gen:J

    iput-wide p4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->ep:J

    iput-wide p6, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->revision:J

    iput-wide p8, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->health:J

    iput-object p10, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->seqs:[J

    return-void
.end method
