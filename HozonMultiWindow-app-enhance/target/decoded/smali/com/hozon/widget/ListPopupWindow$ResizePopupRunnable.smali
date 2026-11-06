.class Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;
.super Ljava/lang/Object;
.source "ListPopupWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/ListPopupWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ResizePopupRunnable"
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

    .line 1335
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/ListPopupWindow;Lcom/hozon/widget/ListPopupWindow$1;)V
    .locals 0

    .line 1335
    invoke-direct {p0, p1}, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;-><init>(Lcom/hozon/widget/ListPopupWindow;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1337
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {v0}, Lcom/hozon/widget/ListPopupWindow;->access$500(Lcom/hozon/widget/ListPopupWindow;)Landroid/widget/DropDownListView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {v0}, Lcom/hozon/widget/ListPopupWindow;->access$500(Lcom/hozon/widget/ListPopupWindow;)Landroid/widget/DropDownListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {v0}, Lcom/hozon/widget/ListPopupWindow;->access$500(Lcom/hozon/widget/ListPopupWindow;)Landroid/widget/DropDownListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->getCount()I

    move-result v0

    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {v1}, Lcom/hozon/widget/ListPopupWindow;->access$500(Lcom/hozon/widget/ListPopupWindow;)Landroid/widget/DropDownListView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/DropDownListView;->getChildCount()I

    move-result v1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-static {v0}, Lcom/hozon/widget/ListPopupWindow;->access$500(Lcom/hozon/widget/ListPopupWindow;)Landroid/widget/DropDownListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->getChildCount()I

    move-result v0

    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;->this$0:Lcom/hozon/widget/ListPopupWindow;

    iget v2, v1, Lcom/hozon/widget/ListPopupWindow;->mListItemExpandMaximum:I

    if-gt v0, v2, :cond_0

    .line 1338
    iget-object v0, v1, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/hozon/widget/PopupWindow;->setInputMethodMode(I)V

    .line 1339
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->show()V

    :cond_0
    return-void
.end method
