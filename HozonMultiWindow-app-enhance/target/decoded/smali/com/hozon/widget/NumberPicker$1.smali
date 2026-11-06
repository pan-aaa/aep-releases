.class Lcom/hozon/widget/NumberPicker$1;
.super Ljava/lang/Object;
.source "NumberPicker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/NumberPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/NumberPicker;


# direct methods
.method constructor <init>(Lcom/hozon/widget/NumberPicker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 711
    iput-object p1, p0, Lcom/hozon/widget/NumberPicker$1;->this$0:Lcom/hozon/widget/NumberPicker;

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

    .line 713
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker$1;->this$0:Lcom/hozon/widget/NumberPicker;

    invoke-static {v0}, Lcom/hozon/widget/NumberPicker;->access$000(Lcom/hozon/widget/NumberPicker;)V

    .line 714
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker$1;->this$0:Lcom/hozon/widget/NumberPicker;

    invoke-static {v0}, Lcom/hozon/widget/NumberPicker;->access$100(Lcom/hozon/widget/NumberPicker;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 715
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sget v0, Lcom/hozon/R$id;->increment:I

    if-ne p1, v0, :cond_0

    .line 716
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker$1;->this$0:Lcom/hozon/widget/NumberPicker;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/hozon/widget/NumberPicker;->access$200(Lcom/hozon/widget/NumberPicker;Z)V

    goto :goto_0

    .line 718
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker$1;->this$0:Lcom/hozon/widget/NumberPicker;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozon/widget/NumberPicker;->access$200(Lcom/hozon/widget/NumberPicker;Z)V

    :goto_0
    return-void
.end method
