.class Lcom/hozon/widget/TimePickerSpinnerDelegate$3;
.super Ljava/lang/Object;
.source "TimePickerSpinnerDelegate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/TimePickerSpinnerDelegate;-><init>(Lcom/hozon/widget/TimePicker;Landroid/content/Context;Landroid/util/AttributeSet;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;


# direct methods
.method constructor <init>(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 159
    iput-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$3;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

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
            "button"
        }
    .end annotation

    .line 162
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 163
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$3;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$102(Lcom/hozon/widget/TimePickerSpinnerDelegate;Z)Z

    .line 164
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$3;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$200(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    .line 165
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$3;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$300(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    return-void
.end method
