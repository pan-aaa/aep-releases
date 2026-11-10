.class Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;
.super Ljava/lang/Object;
.source "CommonInputDialogFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->handleContentView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 227
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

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

    .line 252
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    const/4 v1, 0x0

    iput v1, v0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->chineseCharCount:I

    .line 253
    iput v1, v0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->singlecharCount:I

    .line 254
    iget-object v0, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTextWatcher:Landroid/text/TextWatcher;

    if-eqz v0, :cond_e

    .line 255
    invoke-interface {v0, p1}, Landroid/text/TextWatcher;->afterTextChanged(Landroid/text/Editable;)V

    .line 258
    :cond_e
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v2, 0x8

    if-nez v0, :cond_2d

    .line 259
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->access$300(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 260
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->access$400(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_50

    .line 262
    :cond_2d
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->access$500(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)[I

    move-result-object v0

    if-eqz v0, :cond_47

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->access$500(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)[I

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_47

    .line 263
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->access$300(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 265
    :cond_47
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->access$400(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 268
    :goto_50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "afterTextChanged: s="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CommonInputDialogFragment"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 7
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

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "beforeTextChanged: s="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "start="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "after="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CommonInputDialogFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_40

    .line 233
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->beforetext:Ljava/lang/String;

    .line 235
    :cond_40
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    iget-object v0, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTextWatcher:Landroid/text/TextWatcher;

    if-eqz v0, :cond_49

    .line 236
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/text/TextWatcher;->beforeTextChanged(Ljava/lang/CharSequence;III)V

    :cond_49
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 7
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

    .line 243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onTextChanged: s="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "start="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "before="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CommonInputDialogFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    iget-object v0, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTextWatcher:Landroid/text/TextWatcher;

    if-eqz v0, :cond_3b

    .line 246
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/text/TextWatcher;->onTextChanged(Ljava/lang/CharSequence;III)V

    :cond_3b
    return-void
.end method
