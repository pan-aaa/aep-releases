.class public interface abstract Lcom/hozonauto/commonbase/integration/cache/Cache$Factory;
.super Ljava/lang/Object;
.source "Cache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/integration/cache/Cache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Factory"
.end annotation


# virtual methods
.method public abstract build(Lcom/hozonauto/commonbase/integration/cache/CacheType;)Lcom/hozonauto/commonbase/integration/cache/Cache;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end method
