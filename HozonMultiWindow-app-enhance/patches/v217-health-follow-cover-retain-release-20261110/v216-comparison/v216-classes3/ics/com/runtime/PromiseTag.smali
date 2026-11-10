.class public Lics/com/runtime/PromiseTag;
.super Ljava/lang/Object;
.source "PromiseTag.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public promise:Lics/com/runtime/utils/concurrent/Promise;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lics/com/runtime/utils/concurrent/Promise<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance v0, Lics/com/runtime/utils/concurrent/Promise;

    invoke-direct {v0}, Lics/com/runtime/utils/concurrent/Promise;-><init>()V

    iput-object v0, p0, Lics/com/runtime/PromiseTag;->promise:Lics/com/runtime/utils/concurrent/Promise;

    return-void
.end method
