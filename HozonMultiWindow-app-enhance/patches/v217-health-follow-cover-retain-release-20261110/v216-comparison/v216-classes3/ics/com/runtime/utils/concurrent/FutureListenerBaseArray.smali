.class final Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;
.super Ljava/lang/Object;
.source "FutureListenerBaseArray.java"


# instance fields
.field private listeners:[Lics/com/runtime/utils/concurrent/FutureListenerBase;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lics/com/runtime/utils/concurrent/FutureListenerBase<",
            "+",
            "Lics/com/runtime/utils/concurrent/Future<",
            "*>;>;"
        }
    .end annotation
.end field

.field private size:I


# direct methods
.method constructor <init>(Lics/com/runtime/utils/concurrent/FutureListenerBase;Lics/com/runtime/utils/concurrent/FutureListenerBase;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lics/com/runtime/utils/concurrent/FutureListenerBase<",
            "+",
            "Lics/com/runtime/utils/concurrent/Future<",
            "*>;>;",
            "Lics/com/runtime/utils/concurrent/FutureListenerBase<",
            "+",
            "Lics/com/runtime/utils/concurrent/Future<",
            "*>;>;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [Lics/com/runtime/utils/concurrent/FutureListenerBase;

    .line 13
    iput-object v1, p0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->listeners:[Lics/com/runtime/utils/concurrent/FutureListenerBase;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 16
    iput v0, p0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->size:I

    return-void
.end method


# virtual methods
.method public add(Lics/com/runtime/utils/concurrent/FutureListenerBase;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lics/com/runtime/utils/concurrent/FutureListenerBase<",
            "+",
            "Lics/com/runtime/utils/concurrent/Future<",
            "*>;>;)V"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->listeners:[Lics/com/runtime/utils/concurrent/FutureListenerBase;

    .line 21
    iget v1, p0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->size:I

    .line 22
    array-length v2, v0

    if-ne v1, v2, :cond_11

    shl-int/lit8 v2, v1, 0x1

    .line 23
    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lics/com/runtime/utils/concurrent/FutureListenerBase;

    iput-object v0, p0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->listeners:[Lics/com/runtime/utils/concurrent/FutureListenerBase;

    .line 25
    :cond_11
    aput-object p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 26
    iput v1, p0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->size:I

    return-void
.end method

.method public listeners()[Lics/com/runtime/utils/concurrent/FutureListenerBase;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lics/com/runtime/utils/concurrent/FutureListenerBase<",
            "+",
            "Lics/com/runtime/utils/concurrent/Future<",
            "*>;>;"
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->listeners:[Lics/com/runtime/utils/concurrent/FutureListenerBase;

    return-object v0
.end method

.method public size()I
    .registers 2

    .line 51
    iget v0, p0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->size:I

    return v0
.end method
