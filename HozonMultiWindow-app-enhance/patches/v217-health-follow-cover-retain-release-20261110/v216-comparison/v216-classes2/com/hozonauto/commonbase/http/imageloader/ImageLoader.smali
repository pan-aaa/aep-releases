.class public final Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;
.super Ljava/lang/Object;
.source "ImageLoader.java"


# instance fields
.field mStrategy:Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clear(Landroid/content/Context;Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;",
            ">(",
            "Landroid/content/Context;",
            "TT;)V"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;->mStrategy:Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;

    const-string v1, "Please implement BaseImageLoaderStrategy and call GlobalConfigModule.Builder#imageLoaderStrategy(BaseImageLoaderStrategy) in the applyOptions method of ConfigModule"

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;->mStrategy:Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;

    invoke-interface {v0, p1, p2}, Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;->clear(Landroid/content/Context;Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;)V

    return-void
.end method

.method public getLoadImgStrategy()Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;
    .registers 2
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;->mStrategy:Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;

    return-object v0
.end method

.method public loadImage(Landroid/content/Context;Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;",
            ">(",
            "Landroid/content/Context;",
            "TT;)V"
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;->mStrategy:Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;

    const-string v1, "Please implement BaseImageLoaderStrategy and call GlobalConfigModule.Builder#imageLoaderStrategy(BaseImageLoaderStrategy) in the applyOptions method of ConfigModule"

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;->mStrategy:Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;

    invoke-interface {v0, p1, p2}, Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;->loadImage(Landroid/content/Context;Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;)V

    return-void
.end method

.method public setLoadImgStrategy(Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;)V
    .registers 3

    const-string v0, "strategy == null"

    .line 81
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;->mStrategy:Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;

    return-void
.end method
