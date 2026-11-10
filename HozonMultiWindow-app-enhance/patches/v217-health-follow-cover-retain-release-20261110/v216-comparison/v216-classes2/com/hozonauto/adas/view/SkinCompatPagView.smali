.class public Lcom/hozonauto/adas/view/SkinCompatPagView;
.super Lorg/libpag/PAGImageView;
.source "SkinCompatPagView.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mFile:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 19
    invoke-direct {p0, p1}, Lorg/libpag/PAGImageView;-><init>(Landroid/content/Context;)V

    .line 20
    iput-object p1, p0, Lcom/hozonauto/adas/view/SkinCompatPagView;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Lorg/libpag/PAGImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 25
    iput-object p1, p0, Lcom/hozonauto/adas/view/SkinCompatPagView;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lorg/libpag/PAGImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 30
    iput-object p1, p0, Lcom/hozonauto/adas/view/SkinCompatPagView;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 35
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 36
    iget-object p1, p0, Lcom/hozonauto/adas/view/SkinCompatPagView;->mFile:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/SkinCompatPagView;->showPag(Ljava/lang/String;)V

    return-void
.end method

.method public showPag(Ljava/lang/String;)V
    .registers 4

    .line 40
    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string v0, ".pag"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_22

    .line 41
    iput-object p1, p0, Lcom/hozonauto/adas/view/SkinCompatPagView;->mFile:Ljava/lang/String;

    .line 45
    iget-object v0, p0, Lcom/hozonauto/adas/view/SkinCompatPagView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/libpag/PAGFile;->Load(Landroid/content/res/AssetManager;Ljava/lang/String;)Lorg/libpag/PAGFile;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/libpag/PAGImageView;->setComposition(Lorg/libpag/PAGComposition;)V

    const/4 p1, 0x0

    .line 46
    invoke-virtual {p0, p1}, Lorg/libpag/PAGImageView;->setRepeatCount(I)V

    :cond_22
    return-void
.end method

.method public stop()V
    .registers 1

    .line 51
    invoke-virtual {p0}, Lorg/libpag/PAGImageView;->pause()V

    return-void
.end method
