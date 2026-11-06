.class Lcom/hozon/widget/TextInputLayout$2;
.super Ljava/lang/Object;
.source "TextInputLayout.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 74
    iput-object p1, p0, Lcom/hozon/widget/TextInputLayout$2;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "editable"
        }
    .end annotation

    .line 85
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$2;->this$0:Lcom/hozon/widget/TextInputLayout;

    iget-object p1, p1, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 86
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$2;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-static {p1}, Lcom/hozon/widget/TextInputLayout;->access$000(Lcom/hozon/widget/TextInputLayout;)Landroid/widget/ImageView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 87
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$2;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-virtual {p1}, Lcom/hozon/widget/TextInputLayout;->cleanErrorState()V

    .line 88
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$2;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-static {p1}, Lcom/hozon/widget/TextInputLayout;->access$100(Lcom/hozon/widget/TextInputLayout;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 89
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$2;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-static {p1}, Lcom/hozon/widget/TextInputLayout;->access$200(Lcom/hozon/widget/TextInputLayout;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 92
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$2;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-static {p1}, Lcom/hozon/widget/TextInputLayout;->access$100(Lcom/hozon/widget/TextInputLayout;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 93
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$2;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-static {p1}, Lcom/hozon/widget/TextInputLayout;->access$200(Lcom/hozon/widget/TextInputLayout;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 95
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$2;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-static {p1}, Lcom/hozon/widget/TextInputLayout;->access$000(Lcom/hozon/widget/TextInputLayout;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2
    :goto_0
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
