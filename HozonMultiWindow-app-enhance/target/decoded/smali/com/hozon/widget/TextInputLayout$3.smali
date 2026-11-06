.class Lcom/hozon/widget/TextInputLayout$3;
.super Ljava/lang/Object;
.source "TextInputLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/TextInputLayout;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/TextInputLayout;


# direct methods
.method constructor <init>(Lcom/hozon/widget/TextInputLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcom/hozon/widget/TextInputLayout$3;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 102
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$3;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-static {p1}, Lcom/hozon/widget/TextInputLayout;->access$200(Lcom/hozon/widget/TextInputLayout;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout$3;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-static {v0}, Lcom/hozon/widget/TextInputLayout;->access$200(Lcom/hozon/widget/TextInputLayout;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->isSelected()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 103
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$3;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-static {p1}, Lcom/hozon/widget/TextInputLayout;->access$200(Lcom/hozon/widget/TextInputLayout;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->isSelected()Z

    move-result v0

    invoke-static {p1, v0}, Lcom/hozon/widget/TextInputLayout;->access$300(Lcom/hozon/widget/TextInputLayout;Z)V

    .line 104
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$3;->this$0:Lcom/hozon/widget/TextInputLayout;

    iget-object p1, p1, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method
