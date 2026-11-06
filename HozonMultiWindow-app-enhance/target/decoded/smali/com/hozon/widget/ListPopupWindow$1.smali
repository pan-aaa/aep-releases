.class Lcom/hozon/widget/ListPopupWindow$1;
.super Landroid/widget/ForwardingListener;
.source "ListPopupWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/ListPopupWindow;->createDragToOpenListener(Landroid/view/View;)Landroid/view/View$OnTouchListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/ListPopupWindow;


# direct methods
.method constructor <init>(Lcom/hozon/widget/ListPopupWindow;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "src"
        }
    .end annotation

    .line 1132
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow$1;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-direct {p0, p2}, Landroid/widget/ForwardingListener;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getPopup()Lcom/android/internal/view/menu/ShowableListMenu;
    .locals 1

    .line 1135
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow$1;->this$0:Lcom/hozon/widget/ListPopupWindow;

    return-object v0
.end method
