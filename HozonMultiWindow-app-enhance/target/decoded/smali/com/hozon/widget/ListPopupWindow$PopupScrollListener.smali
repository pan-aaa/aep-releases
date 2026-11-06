.class Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;
.super Ljava/lang/Object;
.source "ListPopupWindow.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/ListPopupWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PopupScrollListener"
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

    .line 1359
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/ListPopupWindow;Lcom/hozon/widget/ListPopupWindow$1;)V
    .locals 0

    .line 1359
    invoke-direct {p0, p1}, Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;-><init>(Lcom/hozon/widget/ListPopupWindow;)V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "firstVisibleItem",
            "visibleItemCount",
            "totalItemCount"
        }
    .end annotation

    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "view",
            "scrollState"
        }
    .end annotation

    const/4 p1, 0x1

    if-ne p2, p1, :cond_0

    .line 1365
    iget-object p1, p0, Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1}, Lcom/hozon/widget/ListPopupWindow;->isInputMethodNotNeeded()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;->this$0:Lcom/hozon/widget/ListPopupWindow;

    iget-object p1, p1, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {p1}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1366
    iget-object p1, p0, Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {p1}, Lcom/hozon/widget/ListPopupWindow;->access$700(Lcom/hozon/widget/ListPopupWindow;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {p2}, Lcom/hozon/widget/ListPopupWindow;->access$600(Lcom/hozon/widget/ListPopupWindow;)Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1367
    iget-object p1, p0, Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {p1}, Lcom/hozon/widget/ListPopupWindow;->access$600(Lcom/hozon/widget/ListPopupWindow;)Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;->run()V

    :cond_0
    return-void
.end method
