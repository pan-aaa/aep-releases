.class Lcom/hozon/widget/HorizontalPicker$3;
.super Ljava/lang/Object;
.source "HorizontalPicker.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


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

    .line 687
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$3;->this$0:Lcom/hozon/widget/HorizontalPicker;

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

    .line 690
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$3;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->selectAll()V

    goto :goto_0

    .line 692
    :cond_0
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$3;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p2}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0, v0}, Landroid/widget/EditText;->setSelection(II)V

    .line 693
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$3;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p2, p1}, Lcom/hozon/widget/HorizontalPicker;->access$400(Lcom/hozon/widget/HorizontalPicker;Landroid/view/View;)V

    :goto_0
    return-void
.end method
