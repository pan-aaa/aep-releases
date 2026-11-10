.class Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;
.super Ljava/lang/Object;
.source "BaseDialogFragment.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/dialog/BaseDialogFragment;->setDialogLocation()V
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

    .line 327
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 6

    const-string v0, "BaseDialogFragment"

    const-string v1, "dialogpop onGlobalLayout: setDialogLocation is called"

    .line 330
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 331
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget-object v1, v1, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mWindow:Landroid/view/Window;

    invoke-static {v1}, Lcom/hozonauto/widget/utils/ScreenUtils;->getWindowVisibleDiplayHeight(Landroid/view/Window;)I

    move-result v1

    .line 332
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v2}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$000(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 333
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 334
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dialogpop onGlobalLayout: NavigationBarHeight="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/widget/utils/ScreenUtils;->getNavigationBarHeight(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " StatusBarHeight:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    .line 335
    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/widget/utils/ScreenUtils;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " rootViewVisibleHeight:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " BotCardHeight:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    .line 336
    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/widget/utils/ScreenUtils;->getEp36BotCardHeight(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " KeyboardHeight:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/widget/utils/ScreenUtils;->getKeyboardHeight(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " StandardDialogHeight:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget-object v4, v4, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    .line 337
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 334
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    iget-object v3, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_b5

    .line 341
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    .line 342
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/widget/utils/ScreenUtils;->getKeyboardHeight(Landroid/content/Context;)I

    move-result v3

    rsub-int v3, v3, 0x3a2

    iget-object v4, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget-object v4, v4, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    .line 341
    invoke-static {v1, v3}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$102(Lcom/hozonauto/widget/dialog/BaseDialogFragment;I)I

    goto :goto_de

    .line 345
    :cond_b5
    iget-object v3, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/widget/utils/ScreenUtils;->getEp36BotCardHeight(Landroid/content/Context;)I

    move-result v4

    add-int/2addr v1, v4

    invoke-static {}, Lcom/hozonauto/widget/utils/ScreenUtils;->getBotDockHeight()I

    move-result v4

    add-int/2addr v1, v4

    iget-object v4, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    .line 346
    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/widget/utils/ScreenUtils;->getKeyboardHeight(Landroid/content/Context;)I

    move-result v4

    sub-int/2addr v1, v4

    iget-object v4, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget-object v4, v4, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v4

    sub-int/2addr v1, v4

    div-int/lit8 v1, v1, 0x2

    .line 345
    invoke-static {v3, v1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$102(Lcom/hozonauto/widget/dialog/BaseDialogFragment;I)I

    .line 349
    :goto_de
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dialogpop setDialogLocation() onGlobalLayout: mTopMargin= "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v3}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I

    move-result v0

    iput v0, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const/16 v0, 0xe

    .line 351
    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 352
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->access$000(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 353
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iget-object v1, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->showSoftKeyBoard(Landroid/widget/EditText;)V

    return-void
.end method
