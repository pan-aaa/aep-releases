.class Lcom/hozonauto/netahome/dockcard/view/MediaCoverView$MyInterpolator;
.super Ljava/lang/Object;
.source "MediaCoverView.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MyInterpolator"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/view/MediaCoverView$1;)V
    .registers 2

    .line 154
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView$MyInterpolator;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .registers 6

    const v0, 0x461c4000    # 10000.0f

    mul-float/2addr p1, v0

    const/high16 v0, 0x40a00000    # 5.0f

    mul-float/2addr p1, v0

    float-to-long v0, p1

    const-wide/16 v2, 0x64

    .line 157
    div-long/2addr v0, v2

    long-to-float p1, v0

    const/high16 v0, 0x43fa0000    # 500.0f

    div-float/2addr p1, v0

    return p1
.end method
