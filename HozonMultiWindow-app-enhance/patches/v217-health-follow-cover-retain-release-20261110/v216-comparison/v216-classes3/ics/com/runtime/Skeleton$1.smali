.class Lics/com/runtime/Skeleton$1;
.super Ljava/lang/Object;
.source "Skeleton.java"

# interfaces
.implements Lics/com/runtime/utils/concurrent/FutureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lics/com/runtime/Skeleton;->sendMethodResponse(Lics/com/runtime/utils/concurrent/Future;ILics/com/runtime/ComSkeletonInstance;Lics/com/serialization/api/TransformProperty;Lics/com/runtime/SessionTag;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lics/com/runtime/utils/concurrent/FutureListener<",
        "Lics/com/serialization/common/Structure;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$idx:I

.field final synthetic val$instance:Lics/com/runtime/ComSkeletonInstance;

.field final synthetic val$props:Lics/com/serialization/api/TransformProperty;

.field final synthetic val$tag:Lics/com/runtime/SessionTag;


# direct methods
.method constructor <init>(Lics/com/serialization/api/TransformProperty;Lics/com/runtime/ComSkeletonInstance;ILics/com/runtime/SessionTag;)V
    .registers 5

    .line 29
    iput-object p1, p0, Lics/com/runtime/Skeleton$1;->val$props:Lics/com/serialization/api/TransformProperty;

    iput-object p2, p0, Lics/com/runtime/Skeleton$1;->val$instance:Lics/com/runtime/ComSkeletonInstance;

    iput p3, p0, Lics/com/runtime/Skeleton$1;->val$idx:I

    iput-object p4, p0, Lics/com/runtime/Skeleton$1;->val$tag:Lics/com/runtime/SessionTag;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public operationComplete(Lics/com/runtime/utils/concurrent/Future;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lics/com/runtime/utils/concurrent/Future<",
            "Lics/com/serialization/common/Structure;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    invoke-interface {p1}, Lics/com/runtime/utils/concurrent/Future;->isSuccess()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_40

    const/4 v0, 0x0

    new-array v1, v0, [B

    .line 35
    :try_start_a
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lics/com/serialization/common/Structure;

    if-eqz p1, :cond_21

    .line 37
    new-instance v1, Lics/com/serialization/someip/SomeIPSerialization;

    invoke-direct {v1}, Lics/com/serialization/someip/SomeIPSerialization;-><init>()V

    .line 38
    iget-object v2, p0, Lics/com/runtime/Skeleton$1;->val$props:Lics/com/serialization/api/TransformProperty;

    invoke-interface {v1, v2}, Lics/com/serialization/api/Serialization;->createSerializeFactory(Lics/com/serialization/api/TransformProperty;)Lics/com/serialization/api/ObjectOutput;

    move-result-object v1

    .line 39
    invoke-virtual {v1, p1}, Lics/com/serialization/api/ObjectOutput;->serialize(Ljava/lang/Object;)[B

    move-result-object v1

    .line 41
    :cond_21
    iget-object p1, p0, Lics/com/runtime/Skeleton$1;->val$instance:Lics/com/runtime/ComSkeletonInstance;

    iget v2, p0, Lics/com/runtime/Skeleton$1;->val$idx:I

    iget-object v3, p0, Lics/com/runtime/Skeleton$1;->val$tag:Lics/com/runtime/SessionTag;

    invoke-virtual {p1, v2, v0, v1, v3}, Lics/com/runtime/ComSkeletonInstance;->sendMethodResponse(II[BLics/com/runtime/SessionTag;)I
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_2a} :catch_2b

    goto :goto_5b

    :catch_2b
    move-exception p1

    .line 43
    invoke-virtual {p1}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    check-cast p1, Lics/com/runtime/ErrorException;

    .line 44
    iget-object v0, p0, Lics/com/runtime/Skeleton$1;->val$instance:Lics/com/runtime/ComSkeletonInstance;

    iget v1, p0, Lics/com/runtime/Skeleton$1;->val$idx:I

    invoke-virtual {p1}, Lics/com/runtime/ErrorException;->getErrorCode()Lics/com/runtime/ErrorCode;

    move-result-object p1

    iget-object v2, p0, Lics/com/runtime/Skeleton$1;->val$tag:Lics/com/runtime/SessionTag;

    invoke-virtual {v0, v1, p1, v2}, Lics/com/runtime/ComSkeletonInstance;->sendMethodErrorResponse(ILics/com/runtime/ErrorCode;Lics/com/runtime/SessionTag;)I

    goto :goto_5b

    .line 49
    :cond_40
    :try_start_40
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lics/com/serialization/common/Structure;
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_46} :catch_47

    goto :goto_5b

    :catch_47
    move-exception p1

    .line 51
    invoke-virtual {p1}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    check-cast p1, Lics/com/runtime/ErrorException;

    .line 52
    iget-object v0, p0, Lics/com/runtime/Skeleton$1;->val$instance:Lics/com/runtime/ComSkeletonInstance;

    iget v1, p0, Lics/com/runtime/Skeleton$1;->val$idx:I

    invoke-virtual {p1}, Lics/com/runtime/ErrorException;->getErrorCode()Lics/com/runtime/ErrorCode;

    move-result-object p1

    iget-object v2, p0, Lics/com/runtime/Skeleton$1;->val$tag:Lics/com/runtime/SessionTag;

    invoke-virtual {v0, v1, p1, v2}, Lics/com/runtime/ComSkeletonInstance;->sendMethodErrorResponse(ILics/com/runtime/ErrorCode;Lics/com/runtime/SessionTag;)I

    :goto_5b
    return-void
.end method
