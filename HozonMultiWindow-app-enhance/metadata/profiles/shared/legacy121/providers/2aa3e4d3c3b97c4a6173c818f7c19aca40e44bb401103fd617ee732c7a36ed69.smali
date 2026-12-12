.class public final Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;
.super Ljava/lang/Object;
.source "LaneRibbonShadow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field private final c:[[F

.field private final count:I

.field private final ids:[B

.field private final state:[B


# direct methods
.method private constructor <init>([B[B[[F)V
    .registers 4

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 184
    iput-object p1, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->state:[B

    iput-object p2, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->ids:[B

    iput-object p3, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->c:[[F

    array-length p1, p1

    iput p1, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->count:I

    .line 185
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;I)Z
    .registers 2

    .line 179
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->curveValid(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B
    .registers 1

    .line 179
    iget-object p0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->state:[B

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B
    .registers 1

    .line 179
    iget-object p0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->ids:[B

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)I
    .registers 1

    .line 179
    iget p0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->count:I

    return p0
.end method

.method static synthetic access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F
    .registers 1

    .line 179
    iget-object p0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->c:[[F

    return-object p0
.end method

.method public static copy([B[B[F[F[F[F)Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;
    .registers 9

    .line 187
    const/4 v0, 0x0

    if-eqz p0, :cond_58

    if-eqz p2, :cond_58

    if-eqz p3, :cond_58

    if-eqz p4, :cond_58

    if-nez p5, :cond_c

    goto :goto_58

    .line 188
    :cond_c
    array-length v1, p0

    .line 189
    if-eqz v1, :cond_57

    const/16 v2, 0x8

    if-gt v1, v2, :cond_57

    array-length v2, p2

    if-ne v2, v1, :cond_57

    array-length v2, p3

    if-ne v2, v1, :cond_57

    array-length v2, p4

    if-ne v2, v1, :cond_57

    array-length v2, p5

    if-ne v2, v1, :cond_57

    if-eqz p1, :cond_25

    array-length v2, p1

    if-eq v2, v1, :cond_25

    goto :goto_57

    .line 191
    :cond_25
    new-instance v1, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    if-nez p1, :cond_30

    goto :goto_37

    :cond_30
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, [B

    .line 192
    :goto_37
    invoke-virtual {p2}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    invoke-virtual {p3}, [F->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [F

    invoke-virtual {p4}, [F->clone()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [F

    invoke-virtual {p5}, [F->clone()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, [F

    filled-new-array {p1, p2, p3, p4}, [[F

    move-result-object p1

    invoke-direct {v1, p0, v0, p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;-><init>([B[B[[F)V

    .line 191
    return-object v1

    .line 190
    :cond_57
    :goto_57
    return-object v0

    .line 187
    :cond_58
    :goto_58
    return-object v0
.end method

.method private curveValid(I)Z
    .registers 5

    .line 195
    const/4 v0, 0x0

    if-ltz p1, :cond_1e

    iget v1, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->count:I

    if-lt p1, v1, :cond_8

    goto :goto_1e

    .line 196
    :cond_8
    move v1, v0

    :goto_9
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1c

    iget-object v2, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->c:[[F

    aget-object v2, v2, v1

    aget v2, v2, p1

    invoke-static {v2}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->access$800(F)Z

    move-result v2

    if-nez v2, :cond_19

    return v0

    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 197
    :cond_1c
    const/4 p1, 0x1

    return p1

    .line 195
    :cond_1e
    :goto_1e
    return v0
.end method
