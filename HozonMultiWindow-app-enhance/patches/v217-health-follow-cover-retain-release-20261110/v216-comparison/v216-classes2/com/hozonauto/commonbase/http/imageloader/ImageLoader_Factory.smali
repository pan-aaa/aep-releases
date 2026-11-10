.class public final Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_Factory;
.super Ljava/lang/Object;
.source "ImageLoader_Factory.java"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;",
        ">;"
    }
.end annotation


# instance fields
.field private final mStrategyProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;",
            ">;)V"
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_Factory;->mStrategyProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_Factory;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;",
            ">;)",
            "Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_Factory;"
        }
    .end annotation

    .line 26
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_Factory;

    invoke-direct {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_Factory;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance()Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;
    .registers 1

    .line 30
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;-><init>()V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;
    .registers 3

    .line 20
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;-><init>()V

    .line 21
    iget-object v1, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_Factory;->mStrategyProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_MembersInjector;->injectMStrategy(Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .registers 2

    .line 7
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_Factory;->get()Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;

    move-result-object v0

    return-object v0
.end method
