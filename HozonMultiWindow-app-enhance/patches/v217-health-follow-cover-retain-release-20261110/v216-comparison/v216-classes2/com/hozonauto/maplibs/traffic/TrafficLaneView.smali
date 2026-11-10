.class public Lcom/hozonauto/maplibs/traffic/TrafficLaneView;
.super Landroid/widget/LinearLayout;
.source "TrafficLaneView.java"


# static fields
.field protected static night:Z


# instance fields
.field private guideImages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private imageViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field layoutParams:Landroid/widget/LinearLayout$LayoutParams;

.field private mFloatTrafficNightWrapper:Landroid/view/ContextThemeWrapper;

.field private mFloatTrafficWrapper:Landroid/view/ContextThemeWrapper;

.field private mHasDivider:Z

.field private mImageBgHeight:I

.field private mImageBgRes:I

.field private mImageBgWidth:I

.field private mImageMarginH:I

.field private mImagePaddingH:I

.field private mImagePaddingV:I

.field private mIsShowLine:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 58
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 45
    iput-boolean v0, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mIsShowLine:Z

    .line 166
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x4d

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 63
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    .line 45
    iput-boolean v0, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mIsShowLine:Z

    .line 166
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x4d

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 68
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x1

    .line 45
    iput-boolean p3, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mIsShowLine:Z

    .line 166
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v0, 0x4d

    invoke-direct {p3, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object p3, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    .line 69
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private addArrowDivider()V
    .registers 4

    .line 169
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/hozonauto/maplibs/R$layout;->traffic_lane_divide:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 170
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addDriveWayArrow(Landroid/graphics/drawable/Drawable;ZZZ)V
    .registers 5

    .line 177
    new-instance p3, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p3, p4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 178
    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 179
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 180
    iget p1, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImageBgRes:I

    if-lez p1, :cond_1a

    if-eqz p2, :cond_1a

    .line 181
    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 183
    :cond_1a
    iget p1, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImageMarginH:I

    if-lez p1, :cond_22

    .line 184
    iget-object p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 186
    :cond_22
    iget p1, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImageBgWidth:I

    if-lez p1, :cond_30

    iget p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImageBgHeight:I

    if-lez p2, :cond_30

    .line 187
    iget-object p4, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    iput p1, p4, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 188
    iput p2, p4, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 190
    :cond_30
    iget p1, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImagePaddingH:I

    if-lez p1, :cond_39

    .line 191
    iget p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImagePaddingV:I

    invoke-virtual {p3, p2, p1, p2, p1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 193
    :cond_39
    iget-object p1, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    iget-object p1, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->imageViews:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 195
    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public static getGuidImg(II)I
    .registers 3

    .line 224
    invoke-static {p0}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->isComplexLane(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 225
    invoke-static {p0, p1}, Lcom/hozonauto/maplibs/traffic/TrafficLaneConstanst;->complexGuide(II)I

    move-result p0

    return p0

    .line 227
    :cond_b
    invoke-static {p1}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->isLoadLaneSelectInfo(I)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 228
    sget-object p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneConstanst;->DRIVE_WAY_FRONT_ID:[I

    aget p0, p0, p1

    return p0

    :cond_16
    const/4 p0, -0x1

    return p0
.end method

.method protected static getLaneIconId(IIZ)I
    .registers 5

    const/4 v0, -0x1

    if-eqz p2, :cond_1e

    const/16 p2, 0xff

    if-eq p1, p2, :cond_d

    .line 208
    sget-object p2, Lcom/hozonauto/maplibs/traffic/TrafficLaneConstanst;->DRIVE_WAY_FRONT_ID:[I

    array-length p2, p2

    if-lt p1, p2, :cond_d

    return v0

    .line 211
    :cond_d
    invoke-static {p0, p1}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->getGuidImg(II)I

    move-result p1

    .line 212
    sget-object p2, Lcom/hozonauto/maplibs/traffic/TrafficLaneConstanst;->DRIVE_WAY_GRAY_BG_ID:[I

    array-length v1, p2

    if-ge p0, v1, :cond_1c

    if-ne p1, v0, :cond_1c

    .line 213
    aget p0, p2, p0

    move v0, p0

    goto :goto_25

    :cond_1c
    move v0, p1

    goto :goto_25

    .line 216
    :cond_1e
    sget-object p1, Lcom/hozonauto/maplibs/traffic/TrafficLaneConstanst;->DRIVE_WAY_FRONT_ID:[I

    array-length p2, p1

    if-ge p0, p2, :cond_25

    .line 217
    aget v0, p1, p0

    :cond_25
    :goto_25
    return v0
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 73
    sget-object v0, Lcom/hozonauto/maplibs/R$styleable;->TrafficLaneView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 74
    sget p2, Lcom/hozonauto/maplibs/R$styleable;->TrafficLaneView_lane_image_bg:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImageBgRes:I

    .line 75
    sget p2, Lcom/hozonauto/maplibs/R$styleable;->TrafficLaneView_lane_image_width:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImageBgWidth:I

    .line 76
    sget p2, Lcom/hozonauto/maplibs/R$styleable;->TrafficLaneView_lane_image_height:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImageBgHeight:I

    .line 77
    sget p2, Lcom/hozonauto/maplibs/R$styleable;->TrafficLaneView_lane_image_marginH:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImageMarginH:I

    .line 78
    sget p2, Lcom/hozonauto/maplibs/R$styleable;->TrafficLaneView_lane_image_paddingH:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImagePaddingH:I

    .line 79
    sget p2, Lcom/hozonauto/maplibs/R$styleable;->TrafficLaneView_lane_image_paddingV:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mImagePaddingV:I

    const/4 p2, 0x1

    .line 80
    iput-boolean p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mHasDivider:Z

    .line 82
    new-instance p2, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozonauto/maplibs/R$style;->NormalTrafficColor:I

    invoke-direct {p2, v0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mFloatTrafficWrapper:Landroid/view/ContextThemeWrapper;

    .line 83
    new-instance p2, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozonauto/maplibs/R$style;->NormalTrafficNightColor:I

    invoke-direct {p2, v0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mFloatTrafficNightWrapper:Landroid/view/ContextThemeWrapper;

    .line 84
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public static isComplexLane(I)Z
    .registers 2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_33

    const/4 v0, 0x4

    if-eq p0, v0, :cond_33

    const/4 v0, 0x6

    if-eq p0, v0, :cond_33

    const/4 v0, 0x7

    if-eq p0, v0, :cond_33

    const/16 v0, 0x9

    if-eq p0, v0, :cond_33

    const/16 v0, 0xa

    if-eq p0, v0, :cond_33

    const/16 v0, 0xb

    if-eq p0, v0, :cond_33

    const/16 v0, 0xc

    if-eq p0, v0, :cond_33

    const/16 v0, 0x10

    if-eq p0, v0, :cond_33

    const/16 v0, 0x11

    if-eq p0, v0, :cond_33

    const/16 v0, 0x12

    if-eq p0, v0, :cond_33

    const/16 v0, 0x13

    if-eq p0, v0, :cond_33

    const/16 v0, 0x14

    if-ne p0, v0, :cond_31

    goto :goto_33

    :cond_31
    const/4 p0, 0x0

    goto :goto_34

    :cond_33
    :goto_33
    const/4 p0, 0x1

    :goto_34
    return p0
.end method

.method public static isLoadLaneSelectInfo(I)Z
    .registers 2

    const/16 v0, 0xff

    if-eq p0, v0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method private judgeImageWrapper(I)Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 163
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-boolean v1, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->night:Z

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mFloatTrafficNightWrapper:Landroid/view/ContextThemeWrapper;

    goto :goto_d

    :cond_b
    iget-object v1, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mFloatTrafficWrapper:Landroid/view/ContextThemeWrapper;

    :goto_d
    invoke-virtual {v1}, Landroid/view/ContextThemeWrapper;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    invoke-static {v0, p1, v1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public buildDriveWay(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Z)Z
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;Z)Z"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    .line 102
    invoke-static {}, Lcom/hozonauto/maplibs/utils/ThemeUtils;->isNight()Z

    move-result v6

    sput-boolean v6, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->night:Z

    const/4 v6, 0x0

    if-eqz v1, :cond_125

    if-nez v2, :cond_19

    goto/16 :goto_125

    .line 106
    :cond_19
    invoke-virtual/range {p0 .. p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 107
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v7

    const-string v8, "TrafficLaneView"

    if-nez v7, :cond_2a

    const-string v1, "buildDriveWay laneBackInfo size = 0"

    .line 109
    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    .line 117
    :cond_2a
    iget-object v9, v0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->imageViews:Ljava/util/List;

    if-nez v9, :cond_35

    .line 118
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    iput-object v9, v0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->imageViews:Ljava/util/List;

    .line 120
    :cond_35
    iget-object v9, v0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->guideImages:Ljava/util/List;

    if-nez v9, :cond_40

    .line 121
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    iput-object v9, v0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->guideImages:Ljava/util/List;

    .line 123
    :cond_40
    iget-object v9, v0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->guideImages:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->clear()V

    .line 124
    iget-object v9, v0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->imageViews:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->clear()V

    move v10, v6

    const/16 v11, 0xff

    :goto_4d
    if-ge v10, v7, :cond_123

    .line 127
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    .line 128
    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    if-eqz v3, :cond_6f

    .line 130
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    :cond_6f
    const/16 v15, 0x18

    if-eq v13, v15, :cond_77

    const/16 v15, 0x19

    if-ne v13, v15, :cond_93

    .line 133
    :cond_77
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "backInfo :"

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "-||||-selectInfo:"

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_93
    move/from16 v6, p6

    .line 135
    invoke-static {v13, v14, v6}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->getLaneIconId(IIZ)I

    move-result v15

    .line 136
    invoke-direct {v0, v15}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->judgeImageWrapper(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    const/4 v12, -0x1

    if-ne v15, v12, :cond_bf

    .line 138
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "backInfo:"

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ",selectInfo:"

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v13, 0xff

    goto :goto_11e

    .line 141
    :cond_bf
    iget-object v12, v0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->guideImages:Ljava/util/List;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v4, :cond_db

    .line 143
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_db

    .line 144
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_dc

    :cond_db
    const/4 v12, 0x0

    :goto_dc
    if-eqz v5, :cond_ef

    .line 147
    invoke-virtual/range {p5 .. p5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_ef

    .line 148
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    goto :goto_f0

    :cond_ef
    const/4 v13, 0x0

    :goto_f0
    const/4 v14, 0x1

    if-eq v12, v14, :cond_f8

    if-ne v13, v14, :cond_f6

    goto :goto_f8

    :cond_f6
    const/4 v14, 0x0

    goto :goto_f9

    :cond_f8
    :goto_f8
    const/4 v14, 0x1

    :goto_f9
    const/4 v15, 0x2

    if-eq v12, v15, :cond_101

    if-ne v13, v15, :cond_ff

    goto :goto_101

    :cond_ff
    const/4 v12, 0x0

    goto :goto_102

    :cond_101
    :goto_101
    const/4 v12, 0x1

    :goto_102
    const/16 v13, 0xff

    if-eq v11, v13, :cond_108

    const/4 v15, 0x1

    goto :goto_109

    :cond_108
    const/4 v15, 0x0

    .line 154
    :goto_109
    invoke-direct {v0, v9, v15, v14, v12}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->addDriveWayArrow(Landroid/graphics/drawable/Drawable;ZZZ)V

    .line 155
    iget-boolean v9, v0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mHasDivider:Z

    if-eqz v9, :cond_11e

    const/4 v9, 0x1

    if-le v7, v9, :cond_11e

    add-int/lit8 v9, v7, -0x1

    if-ge v10, v9, :cond_11e

    iget-boolean v9, v0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mIsShowLine:Z

    if-eqz v9, :cond_11e

    .line 156
    invoke-direct/range {p0 .. p0}, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->addArrowDivider()V

    :cond_11e
    :goto_11e
    add-int/lit8 v10, v10, 0x1

    const/4 v6, 0x0

    goto/16 :goto_4d

    :cond_123
    const/4 v9, 0x1

    return v9

    :cond_125
    :goto_125
    move v1, v6

    return v1
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 29
    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 29
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 29
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 29
    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public setIsShowLine(Z)V
    .registers 2

    .line 260
    iput-boolean p1, p0, Lcom/hozonauto/maplibs/traffic/TrafficLaneView;->mIsShowLine:Z

    return-void
.end method
