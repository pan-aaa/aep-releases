.class public Lcom/hozonauto/widget/utils/ConfigChangedUtils;
.super Ljava/lang/Object;
.source "ConfigChangedUtils.java"


# instance fields
.field private fontScale:F

.field private nightMode:I


# direct methods
.method public constructor <init>(Landroid/content/res/Configuration;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "configuration"
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iget v0, p1, Landroid/content/res/Configuration;->uiMode:I

    iput v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->nightMode:I

    .line 18
    iget p1, p1, Landroid/content/res/Configuration;->fontScale:F

    iput p1, p0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->fontScale:F

    return-void
.end method


# virtual methods
.method public isScaleChanged(Landroid/content/res/Configuration;)Z
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "configuration"
        }
    .end annotation

    .line 30
    iget v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->fontScale:F

    iget p1, p1, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_c

    .line 31
    iput p1, p0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->fontScale:F

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public isThemeChanged(Landroid/content/res/Configuration;)Z
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "configuration"
        }
    .end annotation

    .line 22
    iget v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->nightMode:I

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    if-eq v0, p1, :cond_a

    .line 23
    iput p1, p0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->nightMode:I

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method
