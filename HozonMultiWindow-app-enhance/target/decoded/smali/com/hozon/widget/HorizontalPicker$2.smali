.class Lcom/hozon/widget/HorizontalPicker$2;
.super Ljava/lang/Object;
.source "HorizontalPicker.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/HorizontalPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/HorizontalPicker;


# direct methods
.method constructor <init>(Lcom/hozon/widget/HorizontalPicker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 654
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$2;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 656
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$2;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$000(Lcom/hozon/widget/HorizontalPicker;)V

    .line 657
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$2;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 658
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sget v0, Lcom/hozon/R$id;->increment:I

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    if-ne p1, v0, :cond_0

    .line 659
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$2;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1, v1, v2, v3}, Lcom/hozon/widget/HorizontalPicker;->access$300(Lcom/hozon/widget/HorizontalPicker;ZJ)V

    goto :goto_0

    .line 661
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$2;->this$0:Lcom/hozon/widget/HorizontalPicker;

    const/4 v0, 0x0

    invoke-static {p1, v0, v2, v3}, Lcom/hozon/widget/HorizontalPicker;->access$300(Lcom/hozon/widget/HorizontalPicker;ZJ)V

    :goto_0
    return v1
.end method
