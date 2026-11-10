.class Lics/com/runtime/ComSkeletonInstance$4;
.super Ljava/lang/Object;
.source "ComSkeletonInstance.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lics/com/runtime/ComSkeletonInstance;->onFieldGetRequest(II[BLics/com/runtime/ComTransportClientInfo;Lics/com/runtime/ComTransportSession;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lics/com/runtime/ComSkeletonInstance;

.field final synthetic val$errorCode:I

.field final synthetic val$index:I

.field final synthetic val$mSessionTag:Lics/com/runtime/SessionTag;

.field final synthetic val$payload:[B


# direct methods
.method constructor <init>(Lics/com/runtime/ComSkeletonInstance;II[BLics/com/runtime/SessionTag;)V
    .registers 6

    .line 473
    iput-object p1, p0, Lics/com/runtime/ComSkeletonInstance$4;->this$0:Lics/com/runtime/ComSkeletonInstance;

    iput p2, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$index:I

    iput p3, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$errorCode:I

    iput-object p4, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$payload:[B

    iput-object p5, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$mSessionTag:Lics/com/runtime/SessionTag;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 476
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance$4;->this$0:Lics/com/runtime/ComSkeletonInstance;

    invoke-static {v0}, Lics/com/runtime/ComSkeletonInstance;->access$500(Lics/com/runtime/ComSkeletonInstance;)[Lics/com/runtime/ComSkeletonRequestCallback;

    move-result-object v0

    iget v1, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$index:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_5a

    .line 477
    iget v0, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$errorCode:I

    if-nez v0, :cond_22

    .line 478
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance$4;->this$0:Lics/com/runtime/ComSkeletonInstance;

    invoke-static {v0}, Lics/com/runtime/ComSkeletonInstance;->access$500(Lics/com/runtime/ComSkeletonInstance;)[Lics/com/runtime/ComSkeletonRequestCallback;

    move-result-object v0

    iget v1, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$index:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$payload:[B

    iget-object v2, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$mSessionTag:Lics/com/runtime/SessionTag;

    invoke-interface {v0, v1, v2}, Lics/com/runtime/ComSkeletonRequestCallback;->onCall([BLics/com/runtime/SessionTag;)V

    goto :goto_5a

    :cond_22
    const/4 v1, 0x1

    if-ne v1, v0, :cond_46

    .line 481
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance$4;->this$0:Lics/com/runtime/ComSkeletonInstance;

    invoke-static {v0}, Lics/com/runtime/ComSkeletonInstance;->access$200(Lics/com/runtime/ComSkeletonInstance;)Lics/com/serialization/someip/SomeIPStreamReader;

    move-result-object v0

    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$payload:[B

    invoke-virtual {v0, v1}, Lics/com/serialization/someip/SomeIPStreamReader;->fromBuffer([B)V

    .line 482
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance$4;->this$0:Lics/com/runtime/ComSkeletonInstance;

    invoke-static {v0}, Lics/com/runtime/ComSkeletonInstance;->access$500(Lics/com/runtime/ComSkeletonInstance;)[Lics/com/runtime/ComSkeletonRequestCallback;

    move-result-object v0

    iget v1, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$index:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance$4;->this$0:Lics/com/runtime/ComSkeletonInstance;

    invoke-static {v1}, Lics/com/runtime/ComSkeletonInstance;->access$300(Lics/com/runtime/ComSkeletonInstance;)Lics/com/runtime/ErrorCode;

    move-result-object v1

    iget-object v2, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$mSessionTag:Lics/com/runtime/SessionTag;

    invoke-interface {v0, v1, v2}, Lics/com/runtime/ComSkeletonRequestCallback;->onError(Lics/com/runtime/ErrorCode;Lics/com/runtime/SessionTag;)V

    goto :goto_5a

    :cond_46
    neg-int v0, v0

    .line 485
    invoke-static {v0}, Lics/com/runtime/ComError;->getErrorCode(I)Lics/com/runtime/ErrorCode;

    move-result-object v0

    .line 486
    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance$4;->this$0:Lics/com/runtime/ComSkeletonInstance;

    invoke-static {v1}, Lics/com/runtime/ComSkeletonInstance;->access$500(Lics/com/runtime/ComSkeletonInstance;)[Lics/com/runtime/ComSkeletonRequestCallback;

    move-result-object v1

    iget v2, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$index:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lics/com/runtime/ComSkeletonInstance$4;->val$mSessionTag:Lics/com/runtime/SessionTag;

    invoke-interface {v1, v0, v2}, Lics/com/runtime/ComSkeletonRequestCallback;->onError(Lics/com/runtime/ErrorCode;Lics/com/runtime/SessionTag;)V

    :cond_5a
    :goto_5a
    return-void
.end method
