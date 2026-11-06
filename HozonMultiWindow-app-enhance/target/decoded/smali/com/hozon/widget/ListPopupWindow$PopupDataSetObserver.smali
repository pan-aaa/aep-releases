.class Lcom/hozon/widget/ListPopupWindow$PopupDataSetObserver;
.super Landroid/database/DataSetObserver;
.source "ListPopupWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/ListPopupWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PopupDataSetObserver"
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

    .line 1314
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow$PopupDataSetObserver;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/ListPopupWindow;Lcom/hozon/widget/ListPopupWindow$1;)V
    .locals 0

    .line 1314
    invoke-direct {p0, p1}, Lcom/hozon/widget/ListPopupWindow$PopupDataSetObserver;-><init>(Lcom/hozon/widget/ListPopupWindow;)V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 1317
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow$PopupDataSetObserver;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1319
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow$PopupDataSetObserver;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->show()V

    :cond_0
    return-void
.end method

.method public onInvalidated()V
    .locals 1

    .line 1325
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow$PopupDataSetObserver;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->dismiss()V

    return-void
.end method
