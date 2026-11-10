.class Lcom/hozonauto/adas/view/AdasView$AdasSpdLayoutRunnable;
.super Ljava/lang/Object;
.source "AdasView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AdasSpdLayoutRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasView;


# direct methods
.method private constructor <init>(Lcom/hozonauto/adas/view/AdasView;)V
    .registers 2

    .line 132
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasView$AdasSpdLayoutRunnable;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/adas/view/AdasView;Lcom/hozonauto/adas/view/AdasView$1;)V
    .registers 3

    .line 132
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasView$AdasSpdLayoutRunnable;-><init>(Lcom/hozonauto/adas/view/AdasView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 137
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$AdasSpdLayoutRunnable;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$000(Lcom/hozonauto/adas/view/AdasView;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 138
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$AdasSpdLayoutRunnable;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$dimen;->px_26:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    goto :goto_21

    .line 140
    :cond_15
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$AdasSpdLayoutRunnable;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$dimen;->px_83:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    .line 142
    :goto_21
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView$AdasSpdLayoutRunnable;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v1}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasSpeed:Lcom/hozonauto/adas/view/AdasSpeedView;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    float-to-int v0, v0

    .line 143
    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 144
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$AdasSpdLayoutRunnable;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasSpeed:Lcom/hozonauto/adas/view/AdasSpeedView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
