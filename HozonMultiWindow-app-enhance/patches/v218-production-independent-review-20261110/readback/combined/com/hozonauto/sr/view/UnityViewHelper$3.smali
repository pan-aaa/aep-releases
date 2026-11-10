.class Lcom/hozonauto/sr/view/UnityViewHelper$3;
.super Ljava/lang/Object;
.source "UnityViewHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/sr/view/UnityViewHelper;->hideUnityFrameBg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/sr/view/UnityViewHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/sr/view/UnityViewHelper;)V
    .registers 2

    .line 261
    iput-object p1, p0, Lcom/hozonauto/sr/view/UnityViewHelper$3;->this$0:Lcom/hozonauto/sr/view/UnityViewHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 264
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 266
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper$3;->this$0:Lcom/hozonauto/sr/view/UnityViewHelper;

    invoke-static {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->access$100(Lcom/hozonauto/sr/view/UnityViewHelper;)Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 267
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper$3;->this$0:Lcom/hozonauto/sr/view/UnityViewHelper;

    invoke-static {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->access$100(Lcom/hozonauto/sr/view/UnityViewHelper;)Landroid/widget/FrameLayout;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;

    invoke-direct {v1}, Lcom/hozonauto/sr/view/RoundCornerDrawable;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2a

    .line 269
    :cond_1f
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper$3;->this$0:Lcom/hozonauto/sr/view/UnityViewHelper;

    invoke-static {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->access$100(Lcom/hozonauto/sr/view/UnityViewHelper;)Landroid/widget/FrameLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :goto_2a
    const-string v0, "multiwindow-Unity"

    const-string v1, "hideUnityFrameBg"

    .line 271
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
