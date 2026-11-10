.class Lics/com/runtime/ComSkeletonInstance$1;
.super Ljava/lang/Object;
.source "ComSkeletonInstance.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lics/com/runtime/ComSkeletonInstance;->onServiceStateChanged(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lics/com/runtime/ComSkeletonInstance;

.field final synthetic val$state:I


# direct methods
.method constructor <init>(Lics/com/runtime/ComSkeletonInstance;I)V
    .registers 3

    .line 390
    iput-object p1, p0, Lics/com/runtime/ComSkeletonInstance$1;->this$0:Lics/com/runtime/ComSkeletonInstance;

    iput p2, p0, Lics/com/runtime/ComSkeletonInstance$1;->val$state:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 393
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance$1;->this$0:Lics/com/runtime/ComSkeletonInstance;

    invoke-static {v0}, Lics/com/runtime/ComSkeletonInstance;->access$000(Lics/com/runtime/ComSkeletonInstance;)Lics/com/runtime/ComSkeletonStateChangedCallback;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 394
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance$1;->this$0:Lics/com/runtime/ComSkeletonInstance;

    invoke-static {v0}, Lics/com/runtime/ComSkeletonInstance;->access$000(Lics/com/runtime/ComSkeletonInstance;)Lics/com/runtime/ComSkeletonStateChangedCallback;

    move-result-object v0

    iget v1, p0, Lics/com/runtime/ComSkeletonInstance$1;->val$state:I

    invoke-interface {v0, v1}, Lics/com/runtime/ComSkeletonStateChangedCallback;->onStateChanged(I)V

    :cond_13
    return-void
.end method
