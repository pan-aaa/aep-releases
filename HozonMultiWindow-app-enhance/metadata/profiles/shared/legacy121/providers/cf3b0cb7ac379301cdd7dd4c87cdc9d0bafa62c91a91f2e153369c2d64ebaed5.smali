.class public final Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;
.super Ljava/lang/Object;
.source "LaneRibbonShadow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Curve"
.end annotation


# instance fields
.field private final x:[F

.field private final y:[F


# direct methods
.method private constructor <init>([F[F)V
    .registers 3

    .line 204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->x:[F

    iput-object p2, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->y:[F

    return-void
.end method

.method synthetic constructor <init>([F[FLcom/hozonauto/multiwindow/sr/LaneRibbonShadow$1;)V
    .registers 4

    .line 202
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;-><init>([F[F)V

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->x:[F

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->y:[F

    return-object p0
.end method


# virtual methods
.method public x()[F
    .registers 2

    .line 205
    iget-object v0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->x:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    return-object v0
.end method

.method public y()[F
    .registers 2

    .line 206
    iget-object v0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->y:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    return-object v0
.end method
