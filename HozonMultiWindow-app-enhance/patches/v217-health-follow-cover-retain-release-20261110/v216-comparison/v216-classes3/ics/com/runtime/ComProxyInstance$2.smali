.class Lics/com/runtime/ComProxyInstance$2;
.super Ljava/lang/Object;
.source "ComProxyInstance.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lics/com/runtime/ComProxyInstance;->onFieldSetResponse(II[BLics/com/runtime/ComTransportSession;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lics/com/runtime/ComProxyInstance;

.field final synthetic val$errorCode:I

.field final synthetic val$finalTag:Lics/com/runtime/PromiseTag;

.field final synthetic val$index:I

.field final synthetic val$payload:[B


# direct methods
.method constructor <init>(Lics/com/runtime/ComProxyInstance;II[BLics/com/runtime/PromiseTag;)V
    .registers 6

    .line 552
    iput-object p1, p0, Lics/com/runtime/ComProxyInstance$2;->this$0:Lics/com/runtime/ComProxyInstance;

    iput p2, p0, Lics/com/runtime/ComProxyInstance$2;->val$index:I

    iput p3, p0, Lics/com/runtime/ComProxyInstance$2;->val$errorCode:I

    iput-object p4, p0, Lics/com/runtime/ComProxyInstance$2;->val$payload:[B

    iput-object p5, p0, Lics/com/runtime/ComProxyInstance$2;->val$finalTag:Lics/com/runtime/PromiseTag;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 555
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance$2;->this$0:Lics/com/runtime/ComProxyInstance;

    invoke-static {v0}, Lics/com/runtime/ComProxyInstance;->access$300(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxyResponseCallback;

    move-result-object v0

    iget v1, p0, Lics/com/runtime/ComProxyInstance$2;->val$index:I

    aget-object v0, v0, v1

    const-string v1, "ics_com_Proxy"

    if-eqz v0, :cond_7c

    .line 556
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onFieldSetResponse: callback idx="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lics/com/runtime/ComProxyInstance$2;->val$index:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " error="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lics/com/runtime/ComProxyInstance$2;->val$errorCode:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    iget v0, p0, Lics/com/runtime/ComProxyInstance$2;->val$errorCode:I

    if-nez v0, :cond_44

    .line 558
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance$2;->this$0:Lics/com/runtime/ComProxyInstance;

    invoke-static {v0}, Lics/com/runtime/ComProxyInstance;->access$300(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxyResponseCallback;

    move-result-object v0

    iget v2, p0, Lics/com/runtime/ComProxyInstance$2;->val$index:I

    aget-object v0, v0, v2

    iget-object v2, p0, Lics/com/runtime/ComProxyInstance$2;->val$payload:[B

    iget-object v3, p0, Lics/com/runtime/ComProxyInstance$2;->val$finalTag:Lics/com/runtime/PromiseTag;

    invoke-interface {v0, v2, v3}, Lics/com/runtime/ComProxyResponseCallback;->onCall([BLics/com/runtime/PromiseTag;)V

    goto :goto_7c

    :cond_44
    const/4 v2, 0x1

    if-ne v2, v0, :cond_68

    .line 561
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance$2;->this$0:Lics/com/runtime/ComProxyInstance;

    invoke-static {v0}, Lics/com/runtime/ComProxyInstance;->access$100(Lics/com/runtime/ComProxyInstance;)Lics/com/serialization/someip/SomeIPStreamReader;

    move-result-object v0

    iget-object v2, p0, Lics/com/runtime/ComProxyInstance$2;->val$payload:[B

    invoke-virtual {v0, v2}, Lics/com/serialization/someip/SomeIPStreamReader;->fromBuffer([B)V

    .line 562
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance$2;->this$0:Lics/com/runtime/ComProxyInstance;

    invoke-static {v0}, Lics/com/runtime/ComProxyInstance;->access$300(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxyResponseCallback;

    move-result-object v0

    iget v2, p0, Lics/com/runtime/ComProxyInstance$2;->val$index:I

    aget-object v0, v0, v2

    iget-object v2, p0, Lics/com/runtime/ComProxyInstance$2;->this$0:Lics/com/runtime/ComProxyInstance;

    invoke-static {v2}, Lics/com/runtime/ComProxyInstance;->access$200(Lics/com/runtime/ComProxyInstance;)Lics/com/runtime/ErrorCode;

    move-result-object v2

    iget-object v3, p0, Lics/com/runtime/ComProxyInstance$2;->val$finalTag:Lics/com/runtime/PromiseTag;

    invoke-interface {v0, v2, v3}, Lics/com/runtime/ComProxyResponseCallback;->onError(Lics/com/runtime/ErrorCode;Lics/com/runtime/PromiseTag;)V

    goto :goto_7c

    :cond_68
    neg-int v0, v0

    .line 565
    invoke-static {v0}, Lics/com/runtime/ComError;->getErrorCode(I)Lics/com/runtime/ErrorCode;

    move-result-object v0

    .line 566
    iget-object v2, p0, Lics/com/runtime/ComProxyInstance$2;->this$0:Lics/com/runtime/ComProxyInstance;

    invoke-static {v2}, Lics/com/runtime/ComProxyInstance;->access$300(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxyResponseCallback;

    move-result-object v2

    iget v3, p0, Lics/com/runtime/ComProxyInstance$2;->val$index:I

    aget-object v2, v2, v3

    iget-object v3, p0, Lics/com/runtime/ComProxyInstance$2;->val$finalTag:Lics/com/runtime/PromiseTag;

    invoke-interface {v2, v0, v3}, Lics/com/runtime/ComProxyResponseCallback;->onError(Lics/com/runtime/ErrorCode;Lics/com/runtime/PromiseTag;)V

    .line 569
    :cond_7c
    :goto_7c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onFieldSetResponse: run finish idx="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lics/com/runtime/ComProxyInstance$2;->val$index:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
