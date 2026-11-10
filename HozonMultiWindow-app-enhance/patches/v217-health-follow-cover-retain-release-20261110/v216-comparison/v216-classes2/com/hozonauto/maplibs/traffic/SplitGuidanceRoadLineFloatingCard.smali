.class public Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;
.super Landroid/widget/RelativeLayout;
.source "SplitGuidanceRoadLineFloatingCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private mLaneInfo:Lcom/hozonauto/maplibs/navinfo/LaneInfo;

.field private roadLinesView:Lcom/hozonauto/maplibs/traffic/SplitSkinTrafficLaneView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 36
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 40
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 41
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/hozonauto/maplibs/R$layout;->guidance_road_line_floating:I

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 42
    sget p1, Lcom/hozonauto/maplibs/R$id;->rg_line_info1:I

    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/maplibs/traffic/SplitSkinTrafficLaneView;

    iput-object p1, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->roadLinesView:Lcom/hozonauto/maplibs/traffic/SplitSkinTrafficLaneView;

    .line 43
    invoke-direct {p0}, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 53
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private initView()V
    .registers 3

    .line 47
    iget-object v0, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->roadLinesView:Lcom/hozonauto/maplibs/traffic/SplitSkinTrafficLaneView;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 48
    iget-object v0, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->roadLinesView:Lcom/hozonauto/maplibs/traffic/SplitSkinTrafficLaneView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->setIsShowLine(Z)V

    const/16 v0, 0x8

    .line 49
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 26
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 26
    invoke-super {p0}, Landroid/widget/RelativeLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string p1, "GuidanceRoadLineFloatingCard"

    const-string v0, "onClick"

    .line 58
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 78
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 79
    invoke-virtual {p0}, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->switchLaneViewShow()V

    return-void
.end method

.method public onUpdateLaneInfo(ZLcom/hozonauto/maplibs/navinfo/LaneInfo;)V
    .registers 3

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    goto :goto_6

    :cond_4
    const/16 p1, 0x8

    .line 62
    :goto_6
    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 63
    iput-object p2, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->mLaneInfo:Lcom/hozonauto/maplibs/navinfo/LaneInfo;

    .line 64
    invoke-virtual {p0}, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->switchLaneViewShow()V

    return-void
.end method

.method public switchLaneViewShow()V
    .registers 10

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "switchLaneViewShow  laneInfo: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->mLaneInfo:Lcom/hozonauto/maplibs/navinfo/LaneInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GuidanceRoadLineFloatingCard"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    iget-object v0, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->mLaneInfo:Lcom/hozonauto/maplibs/navinfo/LaneInfo;

    if-nez v0, :cond_1d

    return-void

    .line 72
    :cond_1d
    iget-object v0, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->roadLinesView:Lcom/hozonauto/maplibs/traffic/SplitSkinTrafficLaneView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 73
    iget-object v2, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->roadLinesView:Lcom/hozonauto/maplibs/traffic/SplitSkinTrafficLaneView;

    iget-object v0, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->mLaneInfo:Lcom/hozonauto/maplibs/navinfo/LaneInfo;

    iget-object v3, v0, Lcom/hozonauto/maplibs/navinfo/LaneInfo;->backLane:Ljava/util/ArrayList;

    iget-object v4, v0, Lcom/hozonauto/maplibs/navinfo/LaneInfo;->frontLane:Ljava/util/ArrayList;

    iget-object v5, v0, Lcom/hozonauto/maplibs/navinfo/LaneInfo;->optimalLane:Ljava/util/ArrayList;

    iget-object v6, v0, Lcom/hozonauto/maplibs/navinfo/LaneInfo;->backExtenLane:Ljava/util/ArrayList;

    iget-object v7, v0, Lcom/hozonauto/maplibs/navinfo/LaneInfo;->frontExtenLane:Ljava/util/ArrayList;

    const/4 v8, 0x1

    invoke-virtual/range {v2 .. v8}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->buildDriveWay(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Z)Z

    return-void
.end method
