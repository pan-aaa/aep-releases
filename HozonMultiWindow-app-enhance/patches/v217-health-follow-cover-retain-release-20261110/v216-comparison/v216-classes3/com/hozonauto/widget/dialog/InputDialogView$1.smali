.class Lcom/hozonauto/widget/dialog/InputDialogView$1;
.super Ljava/lang/Object;
.source "InputDialogView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/dialog/InputDialogView;->initView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/dialog/InputDialogView;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/dialog/InputDialogView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 101
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 6

    .line 105
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$000(Lcom/hozonauto/widget/dialog/InputDialogView;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 106
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$000(Lcom/hozonauto/widget/dialog/InputDialogView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v1}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$000(Lcom/hozonauto/widget/dialog/InputDialogView;)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$100(Lcom/hozonauto/widget/dialog/InputDialogView;Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$000(Lcom/hozonauto/widget/dialog/InputDialogView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 109
    :cond_28
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$200(Lcom/hozonauto/widget/dialog/InputDialogView;)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object v0

    if-eqz v0, :cond_eb

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$300(Lcom/hozonauto/widget/dialog/InputDialogView;)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object v0

    if-eqz v0, :cond_eb

    .line 110
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    .line 111
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_56:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    int-to-float v2, v0

    sub-float v1, v2, v1

    float-to-int v1, v1

    .line 115
    div-int/lit8 v1, v1, 0x2

    .line 116
    iget-object v3, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v3}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$200(Lcom/hozonauto/widget/dialog/InputDialogView;)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    const/4 v4, -0x2

    if-nez v3, :cond_ab

    iget-object v3, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v3}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$300(Lcom/hozonauto/widget/dialog/InputDialogView;)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    if-nez v3, :cond_ab

    .line 117
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onGlobalLayout: width ="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "InputDialogView"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 119
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v2}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$200(Lcom/hozonauto/widget/dialog/InputDialogView;)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 121
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 122
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v1}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$300(Lcom/hozonauto/widget/dialog/InputDialogView;)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_eb

    .line 123
    :cond_ab
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$300(Lcom/hozonauto/widget/dialog/InputDialogView;)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_eb

    .line 124
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_48:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    .line 125
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v1}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$400(Lcom/hozonauto/widget/dialog/InputDialogView;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_db

    .line 126
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_32:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    :cond_db
    sub-float/2addr v2, v0

    float-to-int v0, v2

    .line 129
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 130
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView$1;->this$0:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->access$200(Lcom/hozonauto/widget/dialog/InputDialogView;)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_eb
    :goto_eb
    return-void
.end method
