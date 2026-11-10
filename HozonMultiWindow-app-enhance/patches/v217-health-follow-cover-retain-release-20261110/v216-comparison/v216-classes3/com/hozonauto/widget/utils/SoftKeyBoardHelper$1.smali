.class Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;
.super Ljava/lang/Object;
.source "SoftKeyBoardHelper.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 11

    .line 127
    invoke-static {}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "dialogpop onGlobalLayout:is called "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 130
    iget-object v1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v1}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$100(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 132
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 134
    iget-object v1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v1}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$100(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 136
    iget-object v2, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v2}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$100(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_38

    const/16 v1, 0xa00

    goto :goto_4a

    .line 138
    :cond_38
    iget-object v2, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v2}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$100(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4a

    const/16 v1, 0x438

    .line 142
    :cond_4a
    :goto_4a
    iget-object v2, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v2}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$100(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->getKeyBoardHeight(Landroid/content/Context;)I

    move-result v2

    .line 144
    iget-object v3, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$202(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;Z)Z

    .line 145
    invoke-static {}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dialogpop onGlobalLayout: displayHight="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " hight:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " displayHight / hight="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-double v6, v0

    int-to-double v0, v1

    div-double/2addr v6, v0

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$100(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_aa

    .line 148
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    const-wide v8, 0x3fdc28f5c28f5c29L    # 0.44

    cmpg-double v3, v6, v8

    if-gez v3, :cond_a6

    move v4, v1

    :cond_a6
    invoke-static {v0, v4}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$202(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;Z)Z

    goto :goto_c9

    .line 149
    :cond_aa
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$100(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_c9

    .line 150
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    const-wide v8, 0x3fe999999999999aL    # 0.8

    cmpg-double v3, v6, v8

    if-gez v3, :cond_c6

    move v4, v1

    :cond_c6
    invoke-static {v0, v4}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$202(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;Z)Z

    .line 160
    :cond_c9
    :goto_c9
    invoke-static {}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dialogpop onGlobalLayout: keyboardIsVisible="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-static {v3}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->access$200(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;->this$0:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    iget-object v0, v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;

    invoke-direct {v1, p0, v2}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1$1;-><init>(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;I)V

    const-wide/16 v2, 0x14

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
