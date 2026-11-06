.class Lcom/hozon/widget/DatePickerSpinnerDelegate$1;
.super Ljava/lang/Object;
.source "DatePickerSpinnerDelegate.java"

# interfaces
.implements Lcom/hozon/widget/NumberPicker$OnValueChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/DatePickerSpinnerDelegate;-><init>(Lcom/hozon/widget/DatePicker;Landroid/content/Context;Landroid/util/AttributeSet;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;


# direct methods
.method constructor <init>(Lcom/hozon/widget/DatePickerSpinnerDelegate;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 121
    iput-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChange(Lcom/hozon/widget/NumberPicker;II)V
    .locals 5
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

    .line 124
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$000(Lcom/hozon/widget/DatePickerSpinnerDelegate;)V

    .line 125
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object v0

    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    iget-object v1, v1, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v1}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 127
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$200(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, 0x2

    const/4 v3, 0x5

    const/4 v4, 0x1

    if-ne p1, v0, :cond_2

    .line 128
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/icu/util/Calendar;->getActualMaximum(I)I

    move-result p1

    if-ne p2, p1, :cond_0

    if-ne p3, v4, :cond_0

    .line 130
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Landroid/icu/util/Calendar;->add(II)V

    goto :goto_0

    :cond_0
    if-ne p2, v4, :cond_1

    if-ne p3, p1, :cond_1

    .line 132
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object p1

    invoke-virtual {p1, v3, v1}, Landroid/icu/util/Calendar;->add(II)V

    goto :goto_0

    .line 134
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object p1

    sub-int/2addr p3, p2

    invoke-virtual {p1, v3, p3}, Landroid/icu/util/Calendar;->add(II)V

    goto :goto_0

    .line 136
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$300(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;

    move-result-object v0

    if-ne p1, v0, :cond_5

    const/16 p1, 0xb

    if-ne p2, p1, :cond_3

    if-nez p3, :cond_3

    .line 138
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object p1

    invoke-virtual {p1, v2, v4}, Landroid/icu/util/Calendar;->add(II)V

    goto :goto_0

    :cond_3
    if-nez p2, :cond_4

    if-ne p3, p1, :cond_4

    .line 140
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object p1

    invoke-virtual {p1, v2, v1}, Landroid/icu/util/Calendar;->add(II)V

    goto :goto_0

    .line 142
    :cond_4
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object p1

    sub-int/2addr p3, p2

    invoke-virtual {p1, v2, p3}, Landroid/icu/util/Calendar;->add(II)V

    goto :goto_0

    .line 144
    :cond_5
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$400(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;

    move-result-object p2

    if-ne p1, p2, :cond_6

    .line 145
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object p1

    invoke-virtual {p1, v4, p3}, Landroid/icu/util/Calendar;->set(II)V

    .line 150
    :goto_0
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object p2

    invoke-virtual {p2, v4}, Landroid/icu/util/Calendar;->get(I)I

    move-result p2

    iget-object p3, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p3}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/icu/util/Calendar;->get(I)I

    move-result p3

    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    invoke-static {p1, p2, p3, v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$500(Lcom/hozon/widget/DatePickerSpinnerDelegate;III)V

    .line 151
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$600(Lcom/hozon/widget/DatePickerSpinnerDelegate;)V

    .line 152
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$700(Lcom/hozon/widget/DatePickerSpinnerDelegate;)V

    .line 153
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;->this$0:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-static {p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->access$800(Lcom/hozon/widget/DatePickerSpinnerDelegate;)V

    return-void

    .line 147
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method
