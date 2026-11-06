.class Lcom/hozon/widget/DropdownDialog$DropdownAdapter$1;
.super Ljava/lang/Object;
.source "DropdownDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->onBindViewHolder(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;


# direct methods
.method constructor <init>(Lcom/hozon/widget/DropdownDialog$DropdownAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$1"
        }
    .end annotation

    .line 444
    iput-object p1, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$1;->this$1:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 447
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$1;->this$1:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    iget-object v0, v0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v0}, Lcom/hozon/widget/DropdownDialog;->access$1200(Lcom/hozon/widget/DropdownDialog;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 448
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$1;->this$1:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    iget-object v0, v0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v0}, Lcom/hozon/widget/DropdownDialog;->access$300(Lcom/hozon/widget/DropdownDialog;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$1;->this$1:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    iget-object v1, v1, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v1}, Lcom/hozon/widget/DropdownDialog;->access$1200(Lcom/hozon/widget/DropdownDialog;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 450
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$1;->this$1:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    iget-object v0, v0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/DropdownDialog;->setCurrentSelectedPosition(I)V

    .line 451
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$1;->this$1:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    iget-object v0, v0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v0}, Lcom/hozon/widget/DropdownDialog;->access$000(Lcom/hozon/widget/DropdownDialog;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x66

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 452
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$1;->this$1:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    iget-object v0, v0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v0}, Lcom/hozon/widget/DropdownDialog;->access$1600(Lcom/hozon/widget/DropdownDialog;)Lcom/hozon/widget/DropdownDialog$OnItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 453
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$1;->this$1:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    iget-object v0, v0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v0}, Lcom/hozon/widget/DropdownDialog;->access$1600(Lcom/hozon/widget/DropdownDialog;)Lcom/hozon/widget/DropdownDialog$OnItemClickListener;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/hozon/widget/DropdownDialog$OnItemClickListener;->onItemClick(Landroid/view/View;I)V

    :cond_1
    return-void
.end method
