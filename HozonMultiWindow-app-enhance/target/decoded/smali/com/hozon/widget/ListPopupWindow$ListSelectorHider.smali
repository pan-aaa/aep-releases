.class Lcom/hozon/widget/ListPopupWindow$ListSelectorHider;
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
    name = "ListSelectorHider"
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

    .line 1329
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow$ListSelectorHider;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/ListPopupWindow;Lcom/hozon/widget/ListPopupWindow$1;)V
    .locals 0

    .line 1329
    invoke-direct {p0, p1}, Lcom/hozon/widget/ListPopupWindow$ListSelectorHider;-><init>(Lcom/hozon/widget/ListPopupWindow;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1331
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow$ListSelectorHider;->this$0:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->clearListSelection()V

    return-void
.end method
