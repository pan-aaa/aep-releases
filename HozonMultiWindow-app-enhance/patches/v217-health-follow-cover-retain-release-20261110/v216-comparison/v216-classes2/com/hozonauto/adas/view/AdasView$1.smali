.class Lcom/hozonauto/adas/view/AdasView$1;
.super Ljava/lang/Object;
.source "AdasView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasView;)V
    .registers 2

    .line 76
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasView$1;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 79
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_59

    .line 81
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$1;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$000(Lcom/hozonauto/adas/view/AdasView;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 82
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$1;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$dimen;->px_29:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    goto :goto_27

    .line 84
    :cond_1b
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$1;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$dimen;->px_81:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    .line 86
    :goto_27
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView$1;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v1}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/NavLaneBinding;->accDistance:Lcom/hozonauto/adas/view/AccDistanceCardView;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    float-to-int v2, v0

    .line 87
    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 88
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5237\u65b0bottom margin: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Intelli_AdasView"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$1;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->accDistance:Lcom/hozonauto/adas/view/AccDistanceCardView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_59
    return-void
.end method
