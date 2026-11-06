.class public Lcom/hozon/widget/DateTimePicker;
.super Landroid/widget/LinearLayout;
.source "DateTimePicker.java"


# instance fields
.field private mDatePicker:Lcom/hozon/widget/DatePicker;

.field private mHour:I

.field private mTimeChangedListener:Lcom/hozon/widget/TimePicker$OnTimeChangedListener;

.field private mTimePicker:Lcom/hozon/widget/TimePicker;

.field private onDateChangedListener:Lcom/hozon/widget/DatePicker$OnDateChangedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/DateTimePicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs"
        }
    .end annotation

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/DateTimePicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr"
        }
    .end annotation

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/DateTimePicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr",
            "defStyleRes"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 34
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/hozon/R$layout;->view_date_time_picker:I

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 35
    sget p1, Lcom/hozon/R$id;->v_date:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozon/widget/DatePicker;

    iput-object p1, p0, Lcom/hozon/widget/DateTimePicker;->mDatePicker:Lcom/hozon/widget/DatePicker;

    .line 36
    sget p1, Lcom/hozon/R$id;->v_time:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozon/widget/TimePicker;

    iput-object p1, p0, Lcom/hozon/widget/DateTimePicker;->mTimePicker:Lcom/hozon/widget/TimePicker;

    .line 37
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/hozon/widget/TimePicker;->setIs24HourView(Ljava/lang/Boolean;)V

    .line 38
    iget-object p1, p0, Lcom/hozon/widget/DateTimePicker;->mDatePicker:Lcom/hozon/widget/DatePicker;

    invoke-virtual {p1}, Lcom/hozon/widget/DatePicker;->hideYear()V

    .line 39
    iget-object p1, p0, Lcom/hozon/widget/DateTimePicker;->mTimePicker:Lcom/hozon/widget/TimePicker;

    invoke-virtual {p1}, Lcom/hozon/widget/TimePicker;->getHour()I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/DateTimePicker;->mHour:I

    .line 40
    iget-object p1, p0, Lcom/hozon/widget/DateTimePicker;->mTimePicker:Lcom/hozon/widget/TimePicker;

    new-instance p2, Lcom/hozon/widget/DateTimePicker$1;

    invoke-direct {p2, p0}, Lcom/hozon/widget/DateTimePicker$1;-><init>(Lcom/hozon/widget/DateTimePicker;)V

    invoke-virtual {p1, p2}, Lcom/hozon/widget/TimePicker;->setOnTimeChangedListener(Lcom/hozon/widget/TimePicker$OnTimeChangedListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/DateTimePicker;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/hozon/widget/DateTimePicker;->mHour:I

    return p0
.end method

.method static synthetic access$002(Lcom/hozon/widget/DateTimePicker;I)I
    .locals 0

    .line 12
    iput p1, p0, Lcom/hozon/widget/DateTimePicker;->mHour:I

    return p1
.end method

.method static synthetic access$100(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/DatePicker;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/hozon/widget/DateTimePicker;->mDatePicker:Lcom/hozon/widget/DatePicker;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozon/widget/DateTimePicker;)Lcom/hozon/widget/TimePicker$OnTimeChangedListener;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/hozon/widget/DateTimePicker;->mTimeChangedListener:Lcom/hozon/widget/TimePicker$OnTimeChangedListener;

    return-object p0
.end method


# virtual methods
.method public getDatePicker()Lcom/hozon/widget/DatePicker;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/hozon/widget/DateTimePicker;->mDatePicker:Lcom/hozon/widget/DatePicker;

    return-object v0
.end method

.method public getTimePicker()Lcom/hozon/widget/TimePicker;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/hozon/widget/DateTimePicker;->mTimePicker:Lcom/hozon/widget/TimePicker;

    return-object v0
.end method

.method public setOnDateChangedListener(Lcom/hozon/widget/DatePicker$OnDateChangedListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onDateChangedListener"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/hozon/widget/DateTimePicker;->mDatePicker:Lcom/hozon/widget/DatePicker;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePicker;->setOnDateChangedListener(Lcom/hozon/widget/DatePicker$OnDateChangedListener;)V

    return-void
.end method

.method public setOnTimeChangedListener(Lcom/hozon/widget/TimePicker$OnTimeChangedListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onTimeChangedListener"
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/hozon/widget/DateTimePicker;->mTimeChangedListener:Lcom/hozon/widget/TimePicker$OnTimeChangedListener;

    return-void
.end method
