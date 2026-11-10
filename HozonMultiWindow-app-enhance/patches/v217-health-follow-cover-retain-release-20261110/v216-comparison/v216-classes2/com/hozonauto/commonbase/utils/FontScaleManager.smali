.class public Lcom/hozonauto/commonbase/utils/FontScaleManager;
.super Ljava/lang/Object;
.source "FontScaleManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;,
        Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleManagerHolder;
    }
.end annotation


# instance fields
.field private defaultFontScale:F

.field private final listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private uiMode:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 17
    iput v0, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->defaultFontScale:F

    const/4 v0, -0x1

    .line 19
    iput v0, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->uiMode:I

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->listeners:Ljava/util/ArrayList;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/commonbase/utils/FontScaleManager$1;)V
    .registers 2

    .line 15
    invoke-direct {p0}, Lcom/hozonauto/commonbase/utils/FontScaleManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/commonbase/utils/FontScaleManager;
    .registers 1

    .line 32
    invoke-static {}, Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleManagerHolder;->access$100()Lcom/hozonauto/commonbase/utils/FontScaleManager;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addFontScaleChangedListener(Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;)V
    .registers 3

    .line 56
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 57
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    return-void
.end method

.method public init()V
    .registers 2

    .line 36
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    iput v0, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->defaultFontScale:F

    .line 37
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    iput v0, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->uiMode:I

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4

    .line 41
    iget v0, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->defaultFontScale:F

    iget v1, p1, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_20

    .line 42
    iput v1, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->defaultFontScale:F

    .line 43
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;

    .line 44
    invoke-interface {v1}, Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;->fontScaleChanged()V

    goto :goto_10

    .line 47
    :cond_20
    iget v0, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->uiMode:I

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    if-eq v0, p1, :cond_3e

    .line 48
    iput p1, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->uiMode:I

    .line 49
    iget-object p1, p0, Lcom/hozonauto/commonbase/utils/FontScaleManager;->listeners:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;

    .line 50
    invoke-interface {v0}, Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;->themeChanged()V

    goto :goto_2e

    :cond_3e
    return-void
.end method

.method public varargs setTextSize(I[Landroid/widget/TextView;)V
    .registers 8
    .param p1    # I
        .annotation build Landroidx/annotation/DimenRes;
        .end annotation
    .end param

    .line 62
    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_1a

    aget-object v3, p2, v2

    .line 63
    invoke-virtual {v3}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_1a
    return-void
.end method
