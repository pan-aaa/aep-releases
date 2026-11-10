.class Lcom/hozonauto/widget/dialog/DialogView$2;
.super Ljava/lang/Object;
.source "DialogView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/dialog/DialogView;->setBackIconClickListener(Lcom/hozonauto/widget/interfaces/IIconClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/dialog/DialogView;

.field final synthetic val$listener:Lcom/hozonauto/widget/interfaces/IIconClickListener;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/dialog/DialogView;Lcom/hozonauto/widget/interfaces/IIconClickListener;)V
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

    .line 162
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView$2;->this$0:Lcom/hozonauto/widget/dialog/DialogView;

    iput-object p2, p0, Lcom/hozonauto/widget/dialog/DialogView$2;->val$listener:Lcom/hozonauto/widget/interfaces/IIconClickListener;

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

    .line 165
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView$2;->val$listener:Lcom/hozonauto/widget/interfaces/IIconClickListener;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/DialogView$2;->this$0:Lcom/hozonauto/widget/dialog/DialogView;

    invoke-static {v1}, Lcom/hozonauto/widget/dialog/DialogView;->access$200(Lcom/hozonauto/widget/dialog/DialogView;)I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/hozonauto/widget/interfaces/IIconClickListener;->onClick(Landroid/view/View;I)V

    return-void
.end method
