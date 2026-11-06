.class Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;
.super Ljava/lang/Object;
.source "ListPopupWindow.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/ListPopupWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PopupTouchInterceptor"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/ListPopupWindow;


# direct methods
.method private constructor <init>(Lcom/hozon/widget/ListPopupWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 1344
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/ListPopupWindow;Lcom/hozon/widget/ListPopupWindow$1;)V
    .locals 0

    .line 1344
    invoke-direct {p0, p1}, Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;-><init>(Lcom/hozon/widget/ListPopupWindow;)V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "v",
            "event"
        }
    .end annotation

    .line 1346
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    .line 1347
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 1348
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    if-nez p1, :cond_0

    .line 1350
    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;->this$0:Lcom/hozon/widget/ListPopupWindow;

    iget-object v1, v1, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;->this$0:Lcom/hozon/widget/ListPopupWindow;

    iget-object v1, v1, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v1}, Lcom/hozon/widget/PopupWindow;->getWidth()I

    move-result v1

    if-ge v0, v1, :cond_0

    if-ltz p2, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;->this$0:Lcom/hozon/widget/ListPopupWindow;

    iget-object v0, v0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getHeight()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 1351
    iget-object p1, p0, Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {p1}, Lcom/hozon/widget/ListPopupWindow;->access$700(Lcom/hozon/widget/ListPopupWindow;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {p2}, Lcom/hozon/widget/ListPopupWindow;->access$600(Lcom/hozon/widget/ListPopupWindow;)Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;

    move-result-object p2

    const-wide/16 v0, 0xfa

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    if-ne p1, p2, :cond_1

    .line 1353
    iget-object p1, p0, Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {p1}, Lcom/hozon/widget/ListPopupWindow;->access$700(Lcom/hozon/widget/ListPopupWindow;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {p2}, Lcom/hozon/widget/ListPopupWindow;->access$600(Lcom/hozon/widget/ListPopupWindow;)Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
