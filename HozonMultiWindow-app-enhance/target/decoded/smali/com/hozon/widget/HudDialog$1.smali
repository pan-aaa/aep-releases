.class Lcom/hozon/widget/HudDialog$1;
.super Ljava/lang/Object;
.source "HudDialog.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/HudDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/HudDialog;


# direct methods
.method constructor <init>(Lcom/hozon/widget/HudDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 369
    iput-object p1, p0, Lcom/hozon/widget/HudDialog$1;->this$0:Lcom/hozon/widget/HudDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "view",
            "motionEvent"
        }
    .end annotation

    .line 372
    iget-object v0, p0, Lcom/hozon/widget/HudDialog$1;->this$0:Lcom/hozon/widget/HudDialog;

    invoke-static {v0}, Lcom/hozon/widget/HudDialog;->access$000(Lcom/hozon/widget/HudDialog;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 373
    iget-object v0, p0, Lcom/hozon/widget/HudDialog$1;->this$0:Lcom/hozon/widget/HudDialog;

    invoke-static {v0}, Lcom/hozon/widget/HudDialog;->access$100(Lcom/hozon/widget/HudDialog;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 374
    iget-object p1, p0, Lcom/hozon/widget/HudDialog$1;->this$0:Lcom/hozon/widget/HudDialog;

    invoke-virtual {p1}, Lcom/hozon/widget/HudDialog;->dismiss()V

    return v1

    .line 376
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-lez p1, :cond_2

    .line 377
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/HudDialog$1;->this$0:Lcom/hozon/widget/HudDialog;

    invoke-virtual {p1}, Lcom/hozon/widget/HudDialog;->dismiss()V

    return v1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method
