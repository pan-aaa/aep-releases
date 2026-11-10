.class Lics/com/runtime/FindInstance$1;
.super Ljava/lang/Object;
.source "FindInstance.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lics/com/runtime/FindInstance;->onChanged([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lics/com/runtime/FindInstance;

.field final synthetic val$instanceIds:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lics/com/runtime/FindInstance;[Ljava/lang/String;)V
    .registers 3

    .line 34
    iput-object p1, p0, Lics/com/runtime/FindInstance$1;->this$0:Lics/com/runtime/FindInstance;

    iput-object p2, p0, Lics/com/runtime/FindInstance$1;->val$instanceIds:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 37
    iget-object v0, p0, Lics/com/runtime/FindInstance$1;->this$0:Lics/com/runtime/FindInstance;

    invoke-static {v0}, Lics/com/runtime/FindInstance;->access$000(Lics/com/runtime/FindInstance;)Lics/com/runtime/FindHandleCallback;

    move-result-object v0

    iget-object v1, p0, Lics/com/runtime/FindInstance$1;->val$instanceIds:[Ljava/lang/String;

    invoke-interface {v0, v1}, Lics/com/runtime/FindHandleCallback;->onChanged([Ljava/lang/String;)V

    return-void
.end method
