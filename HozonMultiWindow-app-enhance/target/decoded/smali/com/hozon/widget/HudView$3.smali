.class Lcom/hozon/widget/HudView$3;
.super Ljava/lang/Object;
.source "HudView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/HudView;->setMessage(Ljava/lang/CharSequence;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/HudView;


# direct methods
.method constructor <init>(Lcom/hozon/widget/HudView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 326
    iput-object p1, p0, Lcom/hozon/widget/HudView$3;->this$0:Lcom/hozon/widget/HudView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 3

    .line 329
    iget-object v0, p0, Lcom/hozon/widget/HudView$3;->this$0:Lcom/hozon/widget/HudView;

    invoke-static {v0}, Lcom/hozon/widget/HudView;->access$200(Lcom/hozon/widget/HudView;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 330
    iget-object v0, p0, Lcom/hozon/widget/HudView$3;->this$0:Lcom/hozon/widget/HudView;

    invoke-static {v0}, Lcom/hozon/widget/HudView;->access$200(Lcom/hozon/widget/HudView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getLineCount()I

    move-result v0

    .line 331
    iget-object v1, p0, Lcom/hozon/widget/HudView$3;->this$0:Lcom/hozon/widget/HudView;

    invoke-static {v1}, Lcom/hozon/widget/HudView;->access$200(Lcom/hozon/widget/HudView;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x1

    if-le v0, v2, :cond_0

    const v0, 0x800003

    goto :goto_0

    :cond_0
    const/16 v0, 0x11

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    :cond_1
    return-void
.end method
