.class public interface abstract Lics/com/runtime/utils/concurrent/Future;
.super Ljava/lang/Object;
.source "Future.java"

# interfaces
.implements Ljava/util/concurrent/Future;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Future<",
        "TV;>;"
    }
.end annotation


# virtual methods
.method public abstract addListener(Lics/com/runtime/utils/concurrent/FutureListenerBase;)Lics/com/runtime/utils/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lics/com/runtime/utils/concurrent/FutureListenerBase<",
            "+",
            "Lics/com/runtime/utils/concurrent/Future<",
            "-TV;>;>;)",
            "Lics/com/runtime/utils/concurrent/Future<",
            "TV;>;"
        }
    .end annotation
.end method

.method public abstract isSuccess()Z
.end method
