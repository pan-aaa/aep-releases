.class public Lcom/hozon/utils/CustomDensityUtil;
.super Ljava/lang/Object;
.source "CustomDensityUtil.java"


# static fields
.field private static designWidth:F = 1440.0f

.field private static sNoncompatDensity:F

.field private static sNoncompatScaledDensity:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(F)F
    .locals 0

    .line 10
    sput p0, Lcom/hozon/utils/CustomDensityUtil;->sNoncompatScaledDensity:F

    return p0
.end method

.method public static setCustomDensity(Landroid/app/Activity;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "activity"
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    .line 29
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    .line 30
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 31
    sget v2, Lcom/hozon/utils/CustomDensityUtil;->sNoncompatDensity:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-nez v2, :cond_1

    .line 33
    iget v2, v1, Landroid/util/DisplayMetrics;->density:F

    sput v2, Lcom/hozon/utils/CustomDensityUtil;->sNoncompatDensity:F

    .line 35
    iget v2, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    sput v2, Lcom/hozon/utils/CustomDensityUtil;->sNoncompatScaledDensity:F

    .line 37
    new-instance v2, Lcom/hozon/utils/CustomDensityUtil$1;

    invoke-direct {v2, v0}, Lcom/hozon/utils/CustomDensityUtil$1;-><init>(Landroid/app/Application;)V

    invoke-virtual {v0, v2}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 54
    :cond_1
    iget v0, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    sget v2, Lcom/hozon/utils/CustomDensityUtil;->designWidth:F

    div-float/2addr v0, v2

    .line 56
    sget v2, Lcom/hozon/utils/CustomDensityUtil;->sNoncompatScaledDensity:F

    sget v3, Lcom/hozon/utils/CustomDensityUtil;->sNoncompatDensity:F

    div-float/2addr v2, v3

    mul-float/2addr v2, v0

    const/high16 v3, 0x43200000    # 160.0f

    mul-float/2addr v3, v0

    float-to-int v3, v3

    .line 60
    iput v0, v1, Landroid/util/DisplayMetrics;->density:F

    .line 62
    iput v2, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 64
    iput v3, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 67
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 69
    iput v0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 71
    iput v2, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 73
    iput v3, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    return-void
.end method

.method public static setDesignWidth(F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "designWidth"
        }
    .end annotation

    .line 16
    sput p0, Lcom/hozon/utils/CustomDensityUtil;->designWidth:F

    return-void
.end method
