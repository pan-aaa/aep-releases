.class Lcom/hozon/widget/HorizontalPicker$1;
.super Ljava/lang/Object;
.source "HorizontalPicker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 642
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$1;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 644
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$1;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$000(Lcom/hozon/widget/HorizontalPicker;)V

    .line 645
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$1;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 646
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sget v0, Lcom/hozon/R$id;->increment:I

    if-ne p1, v0, :cond_0

    .line 647
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$1;->this$0:Lcom/hozon/widget/HorizontalPicker;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/hozon/widget/HorizontalPicker;->access$200(Lcom/hozon/widget/HorizontalPicker;Z)V

    goto :goto_0

    .line 649
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$1;->this$0:Lcom/hozon/widget/HorizontalPicker;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozon/widget/HorizontalPicker;->access$200(Lcom/hozon/widget/HorizontalPicker;Z)V

    :goto_0
    return-void
.end method
