.class Lcom/hozon/widget/TimePickerSpinnerDelegate$1;
.super Ljava/lang/Object;
.source "TimePickerSpinnerDelegate.java"

# interfaces
.implements Lcom/hozon/widget/NumberPicker$OnValueChangeListener;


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

    .line 92
    iput-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChange(Lcom/hozon/widget/NumberPicker;II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "picker",
            "oldVal",
            "newVal"
        }
    .end annotation

    .line 96
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$000(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    .line 97
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-virtual {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->is24Hour()Z

    move-result p1

    if-nez p1, :cond_2

    const/16 p1, 0xc

    const/16 v0, 0xb

    if-ne p2, v0, :cond_0

    if-eq p3, p1, :cond_1

    :cond_0
    if-ne p2, p1, :cond_2

    if-ne p3, v0, :cond_2

    .line 100
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    invoke-static {p1, p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$102(Lcom/hozon/widget/TimePickerSpinnerDelegate;Z)Z

    .line 101
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$200(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    .line 104
    :cond_2
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$300(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    return-void
.end method
