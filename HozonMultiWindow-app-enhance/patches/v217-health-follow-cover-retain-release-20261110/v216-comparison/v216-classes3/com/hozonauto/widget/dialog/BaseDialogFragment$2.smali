.class Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;
.super Ljava/lang/Object;
.source "BaseDialogFragment.java"

# interfaces
.implements Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/dialog/BaseDialogFragment;->registerSoftKeyBoardListener(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 383
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public keyBoardHide(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    const-string p1, "BaseDialogFragment"

    const-string v0, "dialogpop keyBoardHide is called: "

    .line 414
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$200(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "dialogpop keyBoardHide: keyBoardIsShowing=false"

    .line 416
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 420
    :cond_15
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$202(Lcom/hozonauto/widget/dialog/BaseDialogFragment;Z)Z

    .line 421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dialogpop keyBoardHide: scrollY = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$400(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget-object p1, p1, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    if-eqz p1, :cond_3e

    .line 423
    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    .line 425
    :cond_3e
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$400(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result p1

    if-lez p1, :cond_4b

    .line 426
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$700(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)V

    :cond_4b
    return-void
.end method

.method public keyBoardShow(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    const-string p1, "BaseDialogFragment"

    const-string v0, "dialogpop keyBoardShow is called: "

    .line 386
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$200(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "dialogpop keyBoardShow: keyBoardIsShowing=true"

    .line 388
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 391
    :cond_15
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$202(Lcom/hozonauto/widget/dialog/BaseDialogFragment;Z)Z

    .line 393
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget-object v0, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    if-eqz v0, :cond_24

    .line 394
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 397
    :cond_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dialogpop keyBoardShow: topMargin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mWindowDisplayHeight:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$300(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 400
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget-object v1, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    rsub-int v1, v1, 0x3d2

    div-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v2}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$402(Lcom/hozonauto/widget/dialog/BaseDialogFragment;I)I

    goto :goto_8a

    .line 402
    :cond_6f
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$300(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget-object v2, v2, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v2}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$402(Lcom/hozonauto/widget/dialog/BaseDialogFragment;I)I

    .line 405
    :goto_8a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dialogpop keyBoardShow: scrollY = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$400(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mKeyBoardShowCount:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$500(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$400(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result p1

    if-lez p1, :cond_c7

    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$500(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result p1

    if-lez p1, :cond_c7

    .line 407
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$600(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)V

    .line 409
    :cond_c7
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$508(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    return-void
.end method
