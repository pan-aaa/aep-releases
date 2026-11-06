.class Lcom/hozon/widget/DropdownDialog$4;
.super Ljava/lang/Object;
.source "DropdownDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/DropdownDialog;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/DropdownDialog;


# direct methods
.method constructor <init>(Lcom/hozon/widget/DropdownDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 308
    iput-object p1, p0, Lcom/hozon/widget/DropdownDialog$4;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 311
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$4;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v0}, Lcom/hozon/widget/DropdownDialog;->access$300(Lcom/hozon/widget/DropdownDialog;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog$4;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v1}, Lcom/hozon/widget/DropdownDialog;->access$200(Lcom/hozon/widget/DropdownDialog;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 313
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog$4;->this$0:Lcom/hozon/widget/DropdownDialog;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/hozon/widget/DropdownDialog;->access$402(Lcom/hozon/widget/DropdownDialog;Z)Z

    .line 314
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog$4;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v1}, Lcom/hozon/widget/DropdownDialog;->access$500(Lcom/hozon/widget/DropdownDialog;)Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 315
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog$4;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v1}, Lcom/hozon/widget/DropdownDialog;->access$500(Lcom/hozon/widget/DropdownDialog;)Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    .line 317
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog$4;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v1}, Lcom/hozon/widget/DropdownDialog;->access$600(Lcom/hozon/widget/DropdownDialog;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/View;->getY()F

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    return-void
.end method
