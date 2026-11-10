.class Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;
.super Ljava/lang/Object;
.source "SoftKeyBoardHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->onGlobalLayout()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

.field final synthetic val$keyboardHeight:I


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$1",
            "val$keyboardHeight"
        }
    .end annotation

    .line 174
    iput-object p1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    iput p2, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->val$keyboardHeight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 177
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    iget-object v0, v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$200(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Z

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    iget-object v1, v1, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v1}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$300(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Z

    move-result v1

    if-eq v0, v1, :cond_74

    .line 179
    invoke-static {}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dialogpop onGlobalLayout: mIsVisiableForLast="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    iget-object v2, v2, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v2}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$300(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    iget-object v0, v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$100(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 181
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    iget-object v0, v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$200(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$302(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;Z)Z

    .line 186
    :cond_4f
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    iget-object v0, v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$200(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 187
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    iget-object v0, v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$400(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->val$keyboardHeight:I

    invoke-interface {v0, v1}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;->keyBoardShow(I)V

    goto :goto_74

    .line 189
    :cond_67
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    iget-object v0, v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$400(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->val$keyboardHeight:I

    invoke-interface {v0, v1}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;->keyBoardHide(I)V

    .line 192
    :cond_74
    :goto_74
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    iget-object v0, v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$100(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_91

    .line 193
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;->this$1:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    iget-object v0, v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$200(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$302(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;Z)Z

    :cond_91
    return-void
.end method
