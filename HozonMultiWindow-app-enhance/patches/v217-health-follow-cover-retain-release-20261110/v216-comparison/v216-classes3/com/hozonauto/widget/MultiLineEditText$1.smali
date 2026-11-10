.class Lcom/hozonauto/widget/MultiLineEditText$1;
.super Ljava/lang/Object;
.source "MultiLineEditText.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/MultiLineEditText;->initView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/MultiLineEditText;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/MultiLineEditText;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 144
    iput-object p1, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 161
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-static {v0}, Lcom/hozonauto/widget/MultiLineEditText;->access$000(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/text/TextWatcher;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 162
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-static {v0}, Lcom/hozonauto/widget/MultiLineEditText;->access$000(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/text/TextWatcher;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/text/TextWatcher;->afterTextChanged(Landroid/text/Editable;)V

    .line 164
    :cond_11
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 165
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_48

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v2, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-static {v2}, Lcom/hozonauto/widget/MultiLineEditText;->access$100(Lcom/hozonauto/widget/MultiLineEditText;)I

    move-result v2

    if-le v0, v2, :cond_48

    .line 166
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-static {v0}, Lcom/hozonauto/widget/MultiLineEditText;->access$100(Lcom/hozonauto/widget/MultiLineEditText;)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 167
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-static {v0}, Lcom/hozonauto/widget/MultiLineEditText;->access$200(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 168
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-static {v0}, Lcom/hozonauto/widget/MultiLineEditText;->access$200(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 171
    :cond_48
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_52

    .line 172
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 174
    :cond_52
    iget-object p1, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-static {p1}, Lcom/hozonauto/widget/MultiLineEditText;->access$300(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "count",
            "after"
        }
    .end annotation

    .line 147
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-static {v0}, Lcom/hozonauto/widget/MultiLineEditText;->access$000(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/text/TextWatcher;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 148
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-static {v0}, Lcom/hozonauto/widget/MultiLineEditText;->access$000(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/text/TextWatcher;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/text/TextWatcher;->beforeTextChanged(Ljava/lang/CharSequence;III)V

    :cond_11
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "before",
            "count"
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-static {v0}, Lcom/hozonauto/widget/MultiLineEditText;->access$000(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/text/TextWatcher;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 155
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText$1;->this$0:Lcom/hozonauto/widget/MultiLineEditText;

    invoke-static {v0}, Lcom/hozonauto/widget/MultiLineEditText;->access$000(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/text/TextWatcher;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/text/TextWatcher;->onTextChanged(Ljava/lang/CharSequence;III)V

    :cond_11
    return-void
.end method
