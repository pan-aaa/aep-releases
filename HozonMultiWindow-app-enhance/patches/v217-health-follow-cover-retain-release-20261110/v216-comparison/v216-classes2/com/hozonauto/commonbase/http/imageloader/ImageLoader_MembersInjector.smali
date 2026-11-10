.class public final Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_MembersInjector;
.super Ljava/lang/Object;
.source "ImageLoader_MembersInjector.java"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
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
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_MembersInjector;->mStrategyProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;",
            ">;"
        }
    .end annotation

    .line 20
    new-instance v0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_MembersInjector;

    invoke-direct {v0, p0}, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_MembersInjector;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectMStrategy(Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;)V
    .registers 2

    .line 28
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;->mStrategy:Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;)V
    .registers 3

    .line 24
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_MembersInjector;->mStrategyProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_MembersInjector;->injectMStrategy(Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;Lcom/hozonauto/commonbase/http/imageloader/BaseImageLoaderStrategy;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .registers 2

    .line 7
    check-cast p1, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;

    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/imageloader/ImageLoader_MembersInjector;->injectMembers(Lcom/hozonauto/commonbase/http/imageloader/ImageLoader;)V

    return-void
.end method
