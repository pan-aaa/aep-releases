.class public Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "SystemWarnTipsIcon.java"


# instance fields
.field private dayBitmap:Landroid/graphics/Bitmap;

.field private mPackageName:Ljava/lang/String;

.field private mResName:Ljava/lang/String;

.field private nightBitmap:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs"
        }
    .end annotation

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private getImageDrawable()Landroid/graphics/drawable/Drawable;
    .registers 6

    const/4 v0, 0x0

    .line 74
    :try_start_1
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->mPackageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v1

    .line 75
    iget-object v2, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->mResName:Ljava/lang/String;

    const-string v3, "drawable"

    iget-object v4, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->mPackageName:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 76
    invoke-static {v1, v2, v0}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_1d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1d} :catch_1e

    return-object v0

    :catch_1e
    move-exception v1

    .line 78
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getImageDrawable exception:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SystemWarnTipsIcon"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method


# virtual methods
.method public setBitmaps([Landroid/graphics/Bitmap;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bitmaps"
        }
    .end annotation

    .line 46
    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 47
    iput-object v1, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->dayBitmap:Landroid/graphics/Bitmap;

    .line 48
    iput-object v1, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->nightBitmap:Landroid/graphics/Bitmap;

    .line 50
    :cond_8
    array-length v0, p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_14

    .line 51
    aget-object p1, p1, v2

    iput-object p1, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->dayBitmap:Landroid/graphics/Bitmap;

    .line 52
    iput-object v1, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->nightBitmap:Landroid/graphics/Bitmap;

    goto :goto_20

    .line 53
    :cond_14
    array-length v0, p1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_20

    .line 54
    aget-object v0, p1, v2

    iput-object v0, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->dayBitmap:Landroid/graphics/Bitmap;

    .line 55
    aget-object p1, p1, v3

    iput-object p1, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->nightBitmap:Landroid/graphics/Bitmap;

    :cond_20
    :goto_20
    return-void
.end method

.method public updateTheme(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isNight"
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->mResName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 61
    invoke-direct {p0}, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->getImageDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2b

    .line 63
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->dayBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->nightBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_19

    return-void

    .line 64
    :cond_19
    iget-object v0, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->nightBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_26

    if-eqz p1, :cond_20

    goto :goto_22

    .line 65
    :cond_20
    iget-object v0, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->dayBitmap:Landroid/graphics/Bitmap;

    :goto_22
    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_2b

    .line 67
    :cond_26
    iget-object p1, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->dayBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_2b
    return-void
.end method
