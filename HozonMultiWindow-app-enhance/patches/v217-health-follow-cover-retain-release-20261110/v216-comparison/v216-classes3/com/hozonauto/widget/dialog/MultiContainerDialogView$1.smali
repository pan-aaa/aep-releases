.class Lcom/hozonauto/widget/dialog/MultiContainerDialogView$1;
.super Ljava/lang/Object;
.source "MultiContainerDialogView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->setBackIconClickListener(Lcom/hozonauto/widget/interfaces/IIconClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/dialog/MultiContainerDialogView;

.field final synthetic val$listener:Lcom/hozonauto/widget/interfaces/IIconClickListener;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/dialog/MultiContainerDialogView;Lcom/hozonauto/widget/interfaces/IIconClickListener;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$listener"
        }
    .end annotation

    .line 166
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/MultiContainerDialogView;

    iput-object p2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView$1;->val$listener:Lcom/hozonauto/widget/interfaces/IIconClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 169
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView$1;->val$listener:Lcom/hozonauto/widget/interfaces/IIconClickListener;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/MultiContainerDialogView;

    invoke-static {v1}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->access$000(Lcom/hozonauto/widget/dialog/MultiContainerDialogView;)I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/hozonauto/widget/interfaces/IIconClickListener;->onClick(Landroid/view/View;I)V

    return-void
.end method
