.class public interface abstract Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;
.super Ljava/lang/Object;
.source "BaseImageLoaderStrategy.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract clear(Landroid/content/Context;Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;)V
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "TT;)V"
        }
    .end annotation
.end method

.method public abstract loadImage(Landroid/content/Context;Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;)V
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "TT;)V"
        }
    .end annotation
.end method
