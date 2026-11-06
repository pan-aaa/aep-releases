.class public interface abstract Lics/com/runtime/utils/concurrent/FutureListenerBase;
.super Ljava/lang/Object;
.source "FutureListenerBase.java"

# interfaces
.implements Ljava/util/EventListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<F::",
        "Lics/com/runtime/utils/concurrent/Future<",
        "*>;>",
        "Ljava/lang/Object;",
        "Ljava/util/EventListener;"
    }
.end annotation


# virtual methods
.method public abstract operationComplete(Lics/com/runtime/utils/concurrent/Future;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TF;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
