.class Lcom/hozon/widget/NumberPicker$3;
.super Ljava/lang/Object;
.source "NumberPicker.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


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

    .line 756
    iput-object p1, p0, Lcom/hozon/widget/NumberPicker$3;->this$0:Lcom/hozon/widget/NumberPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "v",
            "hasFocus"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 759
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker$3;->this$0:Lcom/hozon/widget/NumberPicker;

    invoke-static {p1}, Lcom/hozon/widget/NumberPicker;->access$100(Lcom/hozon/widget/NumberPicker;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->selectAll()V

    goto :goto_0

    .line 761
    :cond_0
    iget-object p2, p0, Lcom/hozon/widget/NumberPicker$3;->this$0:Lcom/hozon/widget/NumberPicker;

    invoke-static {p2}, Lcom/hozon/widget/NumberPicker;->access$100(Lcom/hozon/widget/NumberPicker;)Landroid/widget/EditText;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0, v0}, Landroid/widget/EditText;->setSelection(II)V

    .line 762
    iget-object p2, p0, Lcom/hozon/widget/NumberPicker$3;->this$0:Lcom/hozon/widget/NumberPicker;

    invoke-static {p2, p1}, Lcom/hozon/widget/NumberPicker;->access$400(Lcom/hozon/widget/NumberPicker;Landroid/view/View;)V

    :goto_0
    return-void
.end method
