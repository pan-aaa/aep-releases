.class public Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;
.super Landroid/widget/RelativeLayout;
.source "SplitGuidanceRoadInfoView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private mArriveTime:Landroid/widget/TextView;

.field private mContext:Landroid/content/Context;

.field private mFontFamily:Ljava/lang/String;

.field private mRemainMileage:Landroid/widget/TextView;

.field private mRemainTime:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 33
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 34
    iput-object p1, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mContext:Landroid/content/Context;

    .line 35
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/hozonauto/maplibs/R$layout;->guidance_road_info_view:I

    invoke-virtual {p2, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 36
    sget v0, Lcom/hozonauto/maplibs/R$id;->road_remain_time:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mRemainTime:Landroid/widget/TextView;

    .line 37
    sget v0, Lcom/hozonauto/maplibs/R$id;->road_remain_mileage:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mRemainMileage:Landroid/widget/TextView;

    .line 38
    sget v0, Lcom/hozonauto/maplibs/R$id;->road_arrive_time:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mArriveTime:Landroid/widget/TextView;

    .line 39
    sget p2, Lcom/hozonauto/maplibs/R$string;->font_family_number_en:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mFontFamily:Ljava/lang/String;

    return-void
.end method

.method private getTbtDistanceColor()I
    .registers 3

    .line 61
    iget-object v0, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozonauto/maplibs/R$color;->function_color_link_default:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    return v0
.end method


# virtual methods
.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 17
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 17
    invoke-super {p0}, Landroid/widget/RelativeLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 7

    .line 66
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 67
    iget-object p1, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mRemainTime:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->getTbtDistanceColor()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mFontFamily:Ljava/lang/String;

    const-string v2, "0123456789:."

    invoke-static {p1, v2, v0, v1}, Lcom/hozonauto/maplibs/utils/Utils;->getColorText(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    .line 68
    iget-object v0, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mRemainMileage:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->getTbtDistanceColor()I

    move-result v1

    iget-object v3, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mFontFamily:Ljava/lang/String;

    invoke-static {v0, v2, v1, v3}, Lcom/hozonauto/maplibs/utils/Utils;->getColorText(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    .line 69
    iget-object v1, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mArriveTime:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->getTbtDistanceColor()I

    move-result v3

    iget-object v4, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mFontFamily:Ljava/lang/String;

    invoke-static {v1, v2, v3, v4}, Lcom/hozonauto/maplibs/utils/Utils;->getColorText(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/text/SpannableStringBuilder;

    move-result-object v1

    .line 70
    invoke-virtual {p0, p1, v0, v1}, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->updateData(Landroid/text/SpannableStringBuilder;Landroid/text/SpannableStringBuilder;Landroid/text/SpannableStringBuilder;)V

    return-void
.end method

.method public updateData(Landroid/text/SpannableStringBuilder;Landroid/text/SpannableStringBuilder;Landroid/text/SpannableStringBuilder;)V
    .registers 5

    .line 44
    iget-object v0, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mRemainTime:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 45
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    :cond_7
    iget-object p1, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mRemainMileage:Landroid/widget/TextView;

    if-eqz p1, :cond_e

    .line 48
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    :cond_e
    iget-object p1, p0, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->mArriveTime:Landroid/widget/TextView;

    if-eqz p1, :cond_15

    .line 51
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_15
    return-void
.end method
