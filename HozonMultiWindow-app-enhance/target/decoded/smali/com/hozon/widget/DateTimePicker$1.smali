.class Lcom/hozon/widget/DateTimePicker$1;
.super Ljava/lang/Object;
.source "DateTimePicker.java"

# interfaces
.implements Lcom/hozon/widget/TimePicker$OnTimeChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/DateTimePicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/DateTimePicker;


# direct methods
.method constructor <init>(Lcom/hozon/widget/DateTimePicker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimeChanged(Lcom/hozon/widget/TimePicker;II)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "hourOfDay",
            "minute"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v0}, Lcom/hozon/widget/DateTimePicker;->access$000(Lcom/hozon/widget/DateTimePicker;)I

    move-result v0

    const/16 v1, 0x17

    if-nez v0, :cond_0

    if-ne p2, v1, :cond_0

    .line 44
    iget-object v0, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v0}, Lcom/hozon/widget/DateTimePicker;->access$100(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/DatePicker;

    move-result-object v0

    iget-object v1, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v1}, Lcom/hozon/widget/DateTimePicker;->access$100(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/DatePicker;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozon/widget/DatePicker;->getYear()I

    move-result v1

    iget-object v2, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v2}, Lcom/hozon/widget/DateTimePicker;->access$100(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/DatePicker;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozon/widget/DatePicker;->getMonth()I

    move-result v2

    iget-object v3, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v3}, Lcom/hozon/widget/DateTimePicker;->access$100(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/DatePicker;

    move-result-object v3

    invoke-virtual {v3}, Lcom/hozon/widget/DatePicker;->getDayOfMonth()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/hozon/widget/DatePicker;->updateDate(III)V

    goto :goto_0

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v0}, Lcom/hozon/widget/DateTimePicker;->access$000(Lcom/hozon/widget/DateTimePicker;)I

    move-result v0

    if-ne v0, v1, :cond_1

    if-nez p2, :cond_1

    .line 46
    iget-object v0, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v0}, Lcom/hozon/widget/DateTimePicker;->access$100(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/DatePicker;

    move-result-object v0

    iget-object v1, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v1}, Lcom/hozon/widget/DateTimePicker;->access$100(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/DatePicker;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozon/widget/DatePicker;->getYear()I

    move-result v1

    iget-object v2, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v2}, Lcom/hozon/widget/DateTimePicker;->access$100(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/DatePicker;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozon/widget/DatePicker;->getMonth()I

    move-result v2

    iget-object v3, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v3}, Lcom/hozon/widget/DateTimePicker;->access$100(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/DatePicker;

    move-result-object v3

    invoke-virtual {v3}, Lcom/hozon/widget/DatePicker;->getDayOfMonth()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/hozon/widget/DatePicker;->updateDate(III)V

    .line 48
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v0, p2}, Lcom/hozon/widget/DateTimePicker;->access$002(Lcom/hozon/widget/DateTimePicker;I)I

    .line 49
    iget-object v0, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v0}, Lcom/hozon/widget/DateTimePicker;->access$200(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/TimePicker$OnTimeChangedListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 50
    iget-object v0, p0, Lcom/hozon/widget/DateTimePicker$1;->this$0:Lcom/hozon/widget/DateTimePicker;

    invoke-static {v0}, Lcom/hozon/widget/DateTimePicker;->access$200(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/TimePicker$OnTimeChangedListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/hozon/widget/TimePicker$OnTimeChangedListener;->onTimeChanged(Lcom/hozon/widget/TimePicker;II)V

    :cond_2
    return-void
.end method
