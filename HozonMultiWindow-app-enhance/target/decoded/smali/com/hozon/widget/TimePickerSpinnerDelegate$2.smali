.class Lcom/hozon/widget/TimePickerSpinnerDelegate$2;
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

    .line 123
    iput-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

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
            "spinner",
            "oldVal",
            "newVal"
        }
    .end annotation

    .line 126
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$000(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    .line 127
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$400(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozon/widget/NumberPicker;->getMinValue()I

    move-result p1

    .line 128
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {v0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$400(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozon/widget/NumberPicker;->getMaxValue()I

    move-result v0

    if-ne p2, v0, :cond_1

    if-ne p3, p1, :cond_1

    .line 130
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$500(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozon/widget/NumberPicker;->getValue()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    .line 131
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-virtual {p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->is24Hour()Z

    move-result p2

    if-nez p2, :cond_0

    const/16 p2, 0xc

    if-ne p1, p2, :cond_0

    .line 132
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Z

    move-result p3

    xor-int/lit8 p3, p3, 0x1

    invoke-static {p2, p3}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$102(Lcom/hozon/widget/TimePickerSpinnerDelegate;Z)Z

    .line 133
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$200(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    .line 135
    :cond_0
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$500(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/hozon/widget/NumberPicker;->setValue(I)V

    goto :goto_0

    :cond_1
    if-ne p2, p1, :cond_3

    if-ne p3, v0, :cond_3

    .line 137
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$500(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozon/widget/NumberPicker;->getValue()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 138
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-virtual {p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->is24Hour()Z

    move-result p2

    if-nez p2, :cond_2

    const/16 p2, 0xb

    if-ne p1, p2, :cond_2

    .line 139
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Z

    move-result p3

    xor-int/lit8 p3, p3, 0x1

    invoke-static {p2, p3}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$102(Lcom/hozon/widget/TimePickerSpinnerDelegate;Z)Z

    .line 140
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$200(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    .line 142
    :cond_2
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$500(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/hozon/widget/NumberPicker;->setValue(I)V

    .line 144
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;->this$0:Lcom/hozon/widget/TimePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->access$300(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    return-void
.end method
