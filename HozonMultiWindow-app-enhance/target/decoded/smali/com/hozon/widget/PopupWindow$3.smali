.class Lcom/hozon/widget/PopupWindow$3;
.super Ljava/lang/Object;
.source "PopupWindow.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnScrollChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/PopupWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/PopupWindow;


# direct methods
.method constructor <init>(Lcom/hozon/widget/PopupWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 214
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow$3;->this$0:Lcom/hozon/widget/PopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChanged()V
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow$3;->this$0:Lcom/hozon/widget/PopupWindow;

    invoke-static {v0}, Lcom/hozon/widget/PopupWindow;->access$000(Lcom/hozon/widget/PopupWindow;)V

    return-void
.end method
