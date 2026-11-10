.class Lcom/hozonauto/widget/dialog/BaseDialogFragment$4;
.super Ljava/lang/Object;
.source "BaseDialogFragment.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/dialog/BaseDialogFragment;->registerEnterKeyListener()V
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

    .line 597
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$4;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "v",
            "keyCode",
            "event"
        }
    .end annotation

    const/16 p1, 0x42

    if-ne p2, p1, :cond_4e

    .line 600
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_4e

    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$4;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget p2, p1, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnIndexEnterKeyEqualsWith:I

    if-ltz p2, :cond_4e

    .line 601
    invoke-static {p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$800(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$4;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget p2, p2, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnIndexEnterKeyEqualsWith:I

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 602
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$4;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {p2}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$900(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

    move-result-object p2

    if-eqz p2, :cond_32

    .line 603
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$4;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {p2}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$900(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

    move-result-object p2

    iget-object p3, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$4;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget p3, p3, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnIndexEnterKeyEqualsWith:I

    invoke-interface {p2, p3, p1}, Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;->onClick(ILandroid/view/View;)V

    goto :goto_4e

    .line 605
    :cond_32
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$4;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget p3, p2, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnIndexEnterKeyEqualsWith:I

    if-nez p3, :cond_40

    iget-object p2, p2, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mPrimaryBtnListener:Landroid/view/View$OnClickListener;

    if-eqz p2, :cond_40

    .line 606
    invoke-interface {p2, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    goto :goto_4e

    .line 607
    :cond_40
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$4;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget p3, p2, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnIndexEnterKeyEqualsWith:I

    const/4 v0, 0x1

    if-ne p3, v0, :cond_4e

    iget-object p2, p2, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSecondaryBtnListener:Landroid/view/View$OnClickListener;

    if-eqz p2, :cond_4e

    .line 608
    invoke-interface {p2, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_4e
    :goto_4e
    const/4 p1, 0x0

    return p1
.end method
