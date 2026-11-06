.class Lcom/hozon/widget/TextInputView$2;
.super Ljava/lang/Object;
.source "TextInputView.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/TextInputView;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/TextInputView;


# direct methods
.method constructor <init>(Lcom/hozon/widget/TextInputView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "editable"
        }
    .end annotation

    .line 164
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    iget-object p1, p1, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_3

    .line 165
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-static {p1}, Lcom/hozon/widget/TextInputView;->access$000(Lcom/hozon/widget/TextInputView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 166
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-virtual {p1}, Lcom/hozon/widget/TextInputView;->cleanErrorState()V

    .line 167
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-static {p1}, Lcom/hozon/widget/TextInputView;->access$100(Lcom/hozon/widget/TextInputView;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 168
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-static {p1}, Lcom/hozon/widget/TextInputView;->access$000(Lcom/hozon/widget/TextInputView;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v2, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-static {v2}, Lcom/hozon/widget/TextInputView;->access$100(Lcom/hozon/widget/TextInputView;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 170
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-static {p1}, Lcom/hozon/widget/TextInputView;->access$200(Lcom/hozon/widget/TextInputView;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 171
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-static {p1}, Lcom/hozon/widget/TextInputView;->access$300(Lcom/hozon/widget/TextInputView;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v2, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    iget-object v2, v2, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->isFocused()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 173
    :cond_2
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-static {p1}, Lcom/hozon/widget/TextInputView;->access$000(Lcom/hozon/widget/TextInputView;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-static {v0}, Lcom/hozon/widget/TextInputView;->access$400(Lcom/hozon/widget/TextInputView;)Landroid/view/View$OnClickListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 175
    :cond_3
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-static {p1}, Lcom/hozon/widget/TextInputView;->access$000(Lcom/hozon/widget/TextInputView;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v2, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-static {v2}, Lcom/hozon/widget/TextInputView;->access$500(Lcom/hozon/widget/TextInputView;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    iget-object v2, v2, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->isFocused()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    :cond_4
    move v0, v1

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 177
    :goto_2
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$2;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-static {p1}, Lcom/hozon/widget/TextInputView;->access$600(Lcom/hozon/widget/TextInputView;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "charSequence",
            "i",
            "i1",
            "i2"
        }
    .end annotation

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "charSequence",
            "i",
            "i1",
            "i2"
        }
    .end annotation

    return-void
.end method
