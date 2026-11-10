.class public final Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
.super Lcom/bumptech/glide/request/RequestOptions;
.source "GlideOptions.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field private static centerCropTransform2:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

.field private static centerInsideTransform1:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

.field private static circleCropTransform3:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

.field private static fitCenterTransform0:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

.field private static noAnimation5:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

.field private static noTransformation4:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    return-void
.end method

.method public static bitmapTransform(Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/Transformation<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .line 198
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->transform(Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static centerCropTransform()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 1
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 172
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->centerCropTransform2:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    if-nez v0, :cond_13

    .line 173
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    .line 174
    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->centerCrop()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->autoClone()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->centerCropTransform2:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    .line 176
    :cond_13
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->centerCropTransform2:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public static centerInsideTransform()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 1
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 159
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->centerInsideTransform1:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    if-nez v0, :cond_13

    .line 160
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    .line 161
    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->centerInside()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->autoClone()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->centerInsideTransform1:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    .line 163
    :cond_13
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->centerInsideTransform1:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public static circleCropTransform()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 1
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 185
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->circleCropTransform3:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    if-nez v0, :cond_13

    .line 186
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    .line 187
    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->circleCrop()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->autoClone()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->circleCropTransform3:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    .line 189
    :cond_13
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->circleCropTransform3:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public static decodeTypeOf(Ljava/lang/Class;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # Ljava/lang/Class;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .line 229
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->decode(Ljava/lang/Class;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static diskCacheStrategyOf(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 56
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static downsampleOf(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 256
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->downsample(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static encodeFormatOf(Landroid/graphics/Bitmap$CompressFormat;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # Landroid/graphics/Bitmap$CompressFormat;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 283
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->encodeFormat(Landroid/graphics/Bitmap$CompressFormat;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static encodeQualityOf(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # I
        .annotation build Landroidx/annotation/IntRange;
            from = 0x0L
            to = 0x64L
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 274
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->encodeQuality(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static errorOf(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # I
        .annotation build Landroidx/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 101
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->error(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static errorOf(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 92
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->error(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static fitCenterTransform()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 1
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 146
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->fitCenterTransform0:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    if-nez v0, :cond_13

    .line 147
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    .line 148
    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->fitCenter()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->autoClone()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->fitCenterTransform0:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    .line 150
    :cond_13
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->fitCenterTransform0:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public static formatOf(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # Lcom/bumptech/glide/load/DecodeFormat;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 238
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->format(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static frameOf(J)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 3
    .param p0    # J
        .annotation build Landroidx/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 247
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->frame(J)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static noAnimation()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 1
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 292
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->noAnimation5:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    if-nez v0, :cond_13

    .line 293
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    .line 294
    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->dontAnimate()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->autoClone()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->noAnimation5:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    .line 296
    :cond_13
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->noAnimation5:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public static noTransformation()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 1
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 207
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->noTransformation4:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    if-nez v0, :cond_13

    .line 208
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    .line 209
    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->dontTransform()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->autoClone()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->noTransformation4:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    .line 211
    :cond_13
    sget-object v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->noTransformation4:Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public static option(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 3
    .param p0    # Lcom/bumptech/glide/load/Option;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/bumptech/glide/load/Option<",
            "TT;>;TT;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .line 220
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static overrideOf(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 128
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->override(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static overrideOf(II)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 3
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 119
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->override(II)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static placeholderOf(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # I
        .annotation build Landroidx/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 83
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->placeholder(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static placeholderOf(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 74
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->placeholder(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static priorityOf(Lcom/bumptech/glide/Priority;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # Lcom/bumptech/glide/Priority;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 65
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->priority(Lcom/bumptech/glide/Priority;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static signatureOf(Lcom/bumptech/glide/load/Key;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # Lcom/bumptech/glide/load/Key;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 137
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->signature(Lcom/bumptech/glide/load/Key;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static sizeMultiplierOf(F)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # F
        .annotation build Landroidx/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 47
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->sizeMultiplier(F)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static skipMemoryCacheOf(Z)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 110
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->skipMemoryCache(Z)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method

.method public static timeoutOf(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p0    # I
        .annotation build Landroidx/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 265
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;-><init>()V

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->timeout(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/request/BaseRequestOptions;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/request/BaseRequestOptions;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/request/BaseRequestOptions<",
            "*>;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .line 610
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic autoClone()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->autoClone()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public autoClone()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 622
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->autoClone()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->centerCrop()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public centerCrop()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 498
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic centerInside()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->centerInside()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public centerInside()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 526
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->centerInside()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic circleCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->circleCrop()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public circleCrop()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 540
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->circleCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->clone()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .line 421
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->clone()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic decode(Ljava/lang/Class;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Ljava/lang/Class;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->decode(Ljava/lang/Class;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public decode(Ljava/lang/Class;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Ljava/lang/Class;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .line 435
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->decode(Ljava/lang/Class;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic disallowHardwareConfig()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->disallowHardwareConfig()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public disallowHardwareConfig()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 470
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->disallowHardwareConfig()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 331
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic dontAnimate()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->dontAnimate()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public dontAnimate()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 603
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->dontAnimate()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic dontTransform()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->dontTransform()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public dontTransform()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 596
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->dontTransform()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic downsample(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->downsample(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public downsample(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 477
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->downsample(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic encodeFormat(Landroid/graphics/Bitmap$CompressFormat;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Landroid/graphics/Bitmap$CompressFormat;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->encodeFormat(Landroid/graphics/Bitmap$CompressFormat;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public encodeFormat(Landroid/graphics/Bitmap$CompressFormat;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Landroid/graphics/Bitmap$CompressFormat;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 442
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->encodeFormat(Landroid/graphics/Bitmap$CompressFormat;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic encodeQuality(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/IntRange;
            from = 0x0L
            to = 0x64L
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->encodeQuality(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public encodeQuality(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/IntRange;
            from = 0x0L
            to = 0x64L
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 449
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->encodeQuality(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->error(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic error(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->error(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public error(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 380
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public error(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 373
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->error(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic fallback(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->fallback(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic fallback(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->fallback(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public fallback(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 366
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->fallback(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public fallback(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 359
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->fallback(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic fitCenter()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->fitCenter()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public fitCenter()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 512
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->fitCenter()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic format(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/DecodeFormat;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->format(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public format(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/DecodeFormat;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 463
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->format(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic frame(J)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 3
    .param p1    # J
        .annotation build Landroidx/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->frame(J)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public frame(J)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 3
    .param p1    # J
        .annotation build Landroidx/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 456
    invoke-super {p0, p1, p2}, Lcom/bumptech/glide/request/BaseRequestOptions;->frame(J)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic lock()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->lock()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public lock()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 616
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->lock()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic onlyRetrieveFromCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->onlyRetrieveFromCache(Z)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public onlyRetrieveFromCache(Z)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 324
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->onlyRetrieveFromCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic optionalCenterCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->optionalCenterCrop()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public optionalCenterCrop()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 491
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalCenterCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic optionalCenterInside()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->optionalCenterInside()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public optionalCenterInside()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 519
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalCenterInside()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic optionalCircleCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->optionalCircleCrop()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public optionalCircleCrop()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 533
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalCircleCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic optionalFitCenter()Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->optionalFitCenter()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object v0

    return-object v0
.end method

.method public optionalFitCenter()Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 505
    invoke-super {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalFitCenter()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object v0
.end method

.method public bridge synthetic optionalTransform(Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->optionalTransform(Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic optionalTransform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 3
    .param p1    # Ljava/lang/Class;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->optionalTransform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public optionalTransform(Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/Transformation<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .line 573
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalTransform(Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public optionalTransform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 3
    .param p1    # Ljava/lang/Class;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Y:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TY;>;",
            "Lcom/bumptech/glide/load/Transformation<",
            "TY;>;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .line 581
    invoke-super {p0, p1, p2}, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalTransform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic override(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->override(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic override(II)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 3
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->override(II)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public override(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 408
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->override(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public override(II)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 3
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 401
    invoke-super {p0, p1, p2}, Lcom/bumptech/glide/request/BaseRequestOptions;->override(II)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->placeholder(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic placeholder(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->placeholder(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public placeholder(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 352
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public placeholder(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 345
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholder(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic priority(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/Priority;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->priority(Lcom/bumptech/glide/Priority;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public priority(Lcom/bumptech/glide/Priority;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/Priority;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 338
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->priority(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 3
    .param p1    # Lcom/bumptech/glide/load/Option;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 3
    .param p1    # Lcom/bumptech/glide/load/Option;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Y:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/bumptech/glide/load/Option<",
            "TY;>;TY;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .line 428
    invoke-super {p0, p1, p2}, Lcom/bumptech/glide/request/BaseRequestOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic signature(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/Key;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->signature(Lcom/bumptech/glide/load/Key;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public signature(Lcom/bumptech/glide/load/Key;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/Key;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 415
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->signature(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic sizeMultiplier(F)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # F
        .annotation build Landroidx/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->sizeMultiplier(F)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public sizeMultiplier(F)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # F
        .annotation build Landroidx/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 303
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->sizeMultiplier(F)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->skipMemoryCache(Z)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public skipMemoryCache(Z)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 394
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic theme(Landroid/content/res/Resources$Theme;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Landroid/content/res/Resources$Theme;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->theme(Landroid/content/res/Resources$Theme;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public theme(Landroid/content/res/Resources$Theme;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Landroid/content/res/Resources$Theme;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 387
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->theme(Landroid/content/res/Resources$Theme;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic timeout(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->timeout(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public timeout(I)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 484
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->timeout(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic transform(Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->transform(Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 3
    .param p1    # Ljava/lang/Class;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic transform([Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # [Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->transform([Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public transform(Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/Transformation<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .line 547
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 3
    .param p1    # Ljava/lang/Class;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Y:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TY;>;",
            "Lcom/bumptech/glide/load/Transformation<",
            "TY;>;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .line 589
    invoke-super {p0, p1, p2}, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public final varargs transform([Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # [Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/bumptech/glide/load/Transformation<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 556
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->transform([Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic transforms([Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .param p1    # [Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->transforms([Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public final varargs transforms([Lcom/bumptech/glide/load/Transformation;)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .param p1    # [Lcom/bumptech/glide/load/Transformation;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/bumptech/glide/load/Transformation<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 566
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->transforms([Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic useAnimationPool(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->useAnimationPool(Z)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public useAnimationPool(Z)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 317
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->useAnimationPool(Z)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method

.method public bridge synthetic useUnlimitedSourceGeneratorsPool(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;->useUnlimitedSourceGeneratorsPool(Z)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    move-result-object p1

    return-object p1
.end method

.method public useUnlimitedSourceGeneratorsPool(Z)Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;
    .registers 2
    .annotation build Landroidx/annotation/CheckResult;
    .end annotation

    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 310
    invoke-super {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->useUnlimitedSourceGeneratorsPool(Z)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/glide/GlideOptions;

    return-object p1
.end method
