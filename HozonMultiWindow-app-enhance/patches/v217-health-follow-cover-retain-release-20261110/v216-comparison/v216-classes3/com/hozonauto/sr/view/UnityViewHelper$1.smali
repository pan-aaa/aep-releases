.class Lcom/hozonauto/sr/view/UnityViewHelper$1;
.super Ljava/lang/Object;
.source "UnityViewHelper.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/sr/view/UnityViewHelper;->clipUnitySurfaceView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/sr/view/UnityViewHelper;

.field final synthetic val$surfaceView:Landroid/view/SurfaceView;


# direct methods
.method constructor <init>(Lcom/hozonauto/sr/view/UnityViewHelper;Landroid/view/SurfaceView;)V
    .registers 3

    .line 161
    iput-object p1, p0, Lcom/hozonauto/sr/view/UnityViewHelper$1;->this$0:Lcom/hozonauto/sr/view/UnityViewHelper;

    iput-object p2, p0, Lcom/hozonauto/sr/view/UnityViewHelper$1;->val$surfaceView:Landroid/view/SurfaceView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5
    .param p1    # Landroid/view/SurfaceHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 4
    .param p1    # Landroid/view/SurfaceHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 164
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "clipUnitySurfaceView current theme: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->shouldLoadNightMode(Landroid/content/Context;)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "multiwindow-Unity"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->shouldLoadNightMode(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_36

    .line 167
    iget-object p1, p0, Lcom/hozonauto/sr/view/UnityViewHelper$1;->this$0:Lcom/hozonauto/sr/view/UnityViewHelper;

    const-string v0, "#151923"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/sr/view/UnityViewHelper$1;->val$surfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/sr/view/UnityViewHelper;->setResizeBackgroundColor(ILandroid/view/SurfaceView;)V

    goto :goto_43

    .line 170
    :cond_36
    iget-object p1, p0, Lcom/hozonauto/sr/view/UnityViewHelper$1;->this$0:Lcom/hozonauto/sr/view/UnityViewHelper;

    const-string v0, "#E9EAEF"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/sr/view/UnityViewHelper$1;->val$surfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/sr/view/UnityViewHelper;->setResizeBackgroundColor(ILandroid/view/SurfaceView;)V

    :goto_43
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 2
    .param p1    # Landroid/view/SurfaceHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method
