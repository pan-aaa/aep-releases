.class Lcom/hozon/widget/DatePickerSpinnerDelegate;
.super Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;
.source "DatePickerSpinnerDelegate.java"


# static fields
.field private static final DATE_FORMAT:Ljava/lang/String; = "MM/dd/yyyy"

.field private static final DEFAULT_CALENDAR_VIEW_SHOWN:Z = false

.field private static final DEFAULT_ENABLED_STATE:Z = true

.field private static final DEFAULT_END_YEAR:I = 0x834

.field private static final DEFAULT_SPINNERS_SHOWN:Z = true

.field private static final DEFAULT_START_YEAR:I = 0x76c


# instance fields
.field private final mCalendarView:Landroid/widget/CalendarView;

.field private final mDateFormat:Ljava/text/DateFormat;

.field private final mDaySpinner:Lcom/hozon/widget/NumberPicker;

.field private final mDaySpinnerInput:Landroid/widget/TextView;

.field private final mFlDay:Landroid/widget/FrameLayout;

.field private final mFlMonth:Landroid/widget/FrameLayout;

.field private final mFlYear:Landroid/widget/FrameLayout;

.field private mIsEnabled:Z

.field private mMaxDate:Landroid/icu/util/Calendar;

.field private mMinDate:Landroid/icu/util/Calendar;

.field private final mMonthSpinner:Lcom/hozon/widget/NumberPicker;

.field private final mMonthSpinnerInput:Landroid/widget/TextView;

.field private mNumberOfMonths:I

.field private mShortMonths:[Ljava/lang/String;

.field private final mSpinners:Landroid/widget/LinearLayout;

.field private mTempDate:Landroid/icu/util/Calendar;

.field private final mYearSpinner:Lcom/hozon/widget/NumberPicker;

.field private final mYearSpinnerInput:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/hozon/widget/DatePicker;Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "delegator",
            "context",
            "attrs",
            "defStyleAttr",
            "defStyleRes"
        }
    .end annotation

    .line 100
    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;-><init>(Lcom/hozon/widget/DatePicker;Landroid/content/Context;)V

    .line 84
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM/dd/yyyy"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDateFormat:Ljava/text/DateFormat;

    const/4 v0, 0x1

    .line 94
    iput-boolean v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mIsEnabled:Z

    .line 101
    iput-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    .line 102
    iput-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mContext:Landroid/content/Context;

    .line 105
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setCurrentLocale(Ljava/util/Locale;)V

    .line 107
    sget-object p1, Lcom/hozon/R$styleable;->DatePicker:[I

    invoke-virtual {p2, p3, p1, p4, p5}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 108
    sget p3, Lcom/hozon/R$styleable;->DatePicker_spinnersShown:I

    invoke-virtual {p1, p3, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    .line 109
    sget p4, Lcom/hozon/R$styleable;->DatePicker_calendarViewShown:I

    const/4 p5, 0x0

    invoke-virtual {p1, p4, p5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p4

    .line 110
    sget v1, Lcom/hozon/R$styleable;->DatePicker_startYear:I

    const/16 v2, 0x76c

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    .line 111
    sget v2, Lcom/hozon/R$styleable;->DatePicker_endYear:I

    const/16 v3, 0x834

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    .line 112
    sget v3, Lcom/hozon/R$styleable;->DatePicker_minDate:I

    invoke-virtual {p1, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 113
    sget v4, Lcom/hozon/R$styleable;->DatePicker_maxDate:I

    invoke-virtual {p1, v4}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 114
    sget v5, Lcom/hozon/R$layout;->view_date_picker:I

    .line 115
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    const-string p1, "layout_inflater"

    .line 117
    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    .line 118
    iget-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    invoke-virtual {p1, v5, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 119
    invoke-virtual {p1, p5}, Landroid/view/View;->setSaveFromParentEnabled(Z)V

    .line 121
    new-instance p1, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;

    invoke-direct {p1, p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate$1;-><init>(Lcom/hozon/widget/DatePickerSpinnerDelegate;)V

    .line 157
    iget-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    sget v5, Lcom/hozon/R$id;->pickers:I

    invoke-virtual {p2, v5}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mSpinners:Landroid/widget/LinearLayout;

    .line 160
    iget-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    sget v5, Lcom/hozon/R$id;->calendar_view:I

    invoke-virtual {p2, v5}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CalendarView;

    iput-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    .line 161
    new-instance v5, Lcom/hozon/widget/DatePickerSpinnerDelegate$2;

    invoke-direct {v5, p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate$2;-><init>(Lcom/hozon/widget/DatePickerSpinnerDelegate;)V

    invoke-virtual {p2, v5}, Landroid/widget/CalendarView;->setOnDateChangeListener(Landroid/widget/CalendarView$OnDateChangeListener;)V

    .line 171
    iget-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    sget v5, Lcom/hozon/R$id;->day:I

    invoke-virtual {p2, v5}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/hozon/widget/NumberPicker;

    iput-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    .line 172
    iget-object v5, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    iget v5, v5, Lcom/hozon/widget/DatePicker;->mDateCount:I

    invoke-virtual {p2, v5}, Lcom/hozon/widget/NumberPicker;->setItemCount(I)V

    .line 173
    iget-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    sget v5, Lcom/hozon/R$id;->fl_day:I

    invoke-virtual {p2, v5}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mFlDay:Landroid/widget/FrameLayout;

    .line 174
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    invoke-static {}, Lcom/hozon/widget/NumberPicker;->getTwoDigitFormatter()Lcom/hozon/widget/NumberPicker$Formatter;

    move-result-object v5

    invoke-virtual {p2, v5}, Lcom/hozon/widget/NumberPicker;->setFormatter(Lcom/hozon/widget/NumberPicker$Formatter;)V

    .line 175
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    const-wide/16 v5, 0x64

    invoke-virtual {p2, v5, v6}, Lcom/hozon/widget/NumberPicker;->setOnLongPressUpdateInterval(J)V

    .line 176
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {p2, p1}, Lcom/hozon/widget/NumberPicker;->setOnValueChangedListener(Lcom/hozon/widget/NumberPicker$OnValueChangeListener;)V

    .line 177
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    sget v7, Lcom/hozon/R$id;->numberpicker_input:I

    invoke-virtual {p2, v7}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinnerInput:Landroid/widget/TextView;

    .line 180
    iget-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    sget v7, Lcom/hozon/R$id;->month:I

    invoke-virtual {p2, v7}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/hozon/widget/NumberPicker;

    iput-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    .line 181
    iget-object v7, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    iget v7, v7, Lcom/hozon/widget/DatePicker;->mDateCount:I

    invoke-virtual {p2, v7}, Lcom/hozon/widget/NumberPicker;->setItemCount(I)V

    .line 182
    iget-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    sget v7, Lcom/hozon/R$id;->fl_month:I

    invoke-virtual {p2, v7}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mFlMonth:Landroid/widget/FrameLayout;

    .line 183
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {p2, p5}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 184
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    iget v7, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mNumberOfMonths:I

    sub-int/2addr v7, v0

    invoke-virtual {p2, v7}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    .line 185
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v7, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mShortMonths:[Ljava/lang/String;

    invoke-virtual {p2, v7}, Lcom/hozon/widget/NumberPicker;->setDisplayedValues([Ljava/lang/String;)V

    .line 186
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    const-wide/16 v7, 0xc8

    invoke-virtual {p2, v7, v8}, Lcom/hozon/widget/NumberPicker;->setOnLongPressUpdateInterval(J)V

    .line 187
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {p2, p1}, Lcom/hozon/widget/NumberPicker;->setOnValueChangedListener(Lcom/hozon/widget/NumberPicker$OnValueChangeListener;)V

    .line 188
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    sget v7, Lcom/hozon/R$id;->numberpicker_input:I

    invoke-virtual {p2, v7}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinnerInput:Landroid/widget/TextView;

    .line 191
    iget-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    sget v7, Lcom/hozon/R$id;->year:I

    invoke-virtual {p2, v7}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/hozon/widget/NumberPicker;

    iput-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    .line 192
    iget-object v7, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    iget v7, v7, Lcom/hozon/widget/DatePicker;->mDateCount:I

    invoke-virtual {p2, v7}, Lcom/hozon/widget/NumberPicker;->setItemCount(I)V

    .line 193
    iget-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    sget v7, Lcom/hozon/R$id;->fl_year:I

    invoke-virtual {p2, v7}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mFlYear:Landroid/widget/FrameLayout;

    .line 194
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {p2, v5, v6}, Lcom/hozon/widget/NumberPicker;->setOnLongPressUpdateInterval(J)V

    .line 195
    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {p2, p1}, Lcom/hozon/widget/NumberPicker;->setOnValueChangedListener(Lcom/hozon/widget/NumberPicker$OnValueChangeListener;)V

    .line 196
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    sget p2, Lcom/hozon/R$id;->numberpicker_input:I

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinnerInput:Landroid/widget/TextView;

    if-nez p3, :cond_0

    if-nez p4, :cond_0

    .line 201
    invoke-virtual {p0, v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setSpinnersShown(Z)V

    goto :goto_0

    .line 203
    :cond_0
    invoke-virtual {p0, p3}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setSpinnersShown(Z)V

    .line 204
    invoke-virtual {p0, p4}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setCalendarViewShown(Z)V

    .line 208
    :goto_0
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1}, Landroid/icu/util/Calendar;->clear()V

    .line 209
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 210
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-direct {p0, v3, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->parseDate(Ljava/lang/String;Landroid/icu/util/Calendar;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 211
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1, v1, p5, v0}, Landroid/icu/util/Calendar;->set(III)V

    goto :goto_1

    .line 214
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1, v1, p5, v0}, Landroid/icu/util/Calendar;->set(III)V

    .line 216
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setMinDate(J)V

    .line 219
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1}, Landroid/icu/util/Calendar;->clear()V

    .line 220
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/16 p2, 0x1f

    const/16 p3, 0xb

    if-nez p1, :cond_3

    .line 221
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-direct {p0, v4, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->parseDate(Ljava/lang/String;Landroid/icu/util/Calendar;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 222
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1, v2, p3, p2}, Landroid/icu/util/Calendar;->set(III)V

    goto :goto_2

    .line 225
    :cond_3
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1, v2, p3, p2}, Landroid/icu/util/Calendar;->set(III)V

    .line 227
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setMaxDate(J)V

    .line 230
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 231
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result p1

    iget-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    const/4 p3, 0x2

    invoke-virtual {p2, p3}, Landroid/icu/util/Calendar;->get(I)I

    move-result p2

    iget-object p3, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    const/4 p4, 0x5

    invoke-virtual {p3, p4}, Landroid/icu/util/Calendar;->get(I)I

    move-result p3

    const/4 p4, 0x0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->init(IIILcom/hozon/widget/DatePicker$OnDateChangedListener;)V

    .line 234
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->reorderSpinners()V

    .line 237
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setContentDescriptions()V

    .line 240
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getImportantForAccessibility()I

    move-result p1

    if-nez p1, :cond_5

    .line 241
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setImportantForAccessibility(I)V

    .line 243
    :cond_5
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->requestLayout()V

    .line 244
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->invalidate()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/DatePickerSpinnerDelegate;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateInputState()V

    return-void
.end method

.method static synthetic access$100(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Landroid/icu/util/Calendar;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozon/widget/DatePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozon/widget/DatePickerSpinnerDelegate;III)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setDate(III)V

    return-void
.end method

.method static synthetic access$600(Lcom/hozon/widget/DatePickerSpinnerDelegate;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateSpinners()V

    return-void
.end method

.method static synthetic access$700(Lcom/hozon/widget/DatePickerSpinnerDelegate;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateCalendarView()V

    return-void
.end method

.method static synthetic access$800(Lcom/hozon/widget/DatePickerSpinnerDelegate;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->notifyDateChanged()V

    return-void
.end method

.method private getCalendarForLocale(Landroid/icu/util/Calendar;Ljava/util/Locale;)Landroid/icu/util/Calendar;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oldCalendar",
            "locale"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 458
    invoke-static {p2}, Landroid/icu/util/Calendar;->getInstance(Ljava/util/Locale;)Landroid/icu/util/Calendar;

    move-result-object p1

    return-object p1

    .line 460
    :cond_0
    invoke-virtual {p1}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    .line 461
    invoke-static {p2}, Landroid/icu/util/Calendar;->getInstance(Ljava/util/Locale;)Landroid/icu/util/Calendar;

    move-result-object p1

    .line 462
    invoke-virtual {p1, v0, v1}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    return-object p1
.end method

.method private isNewDate(III)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "year",
            "month",
            "dayOfMonth"
        }
    .end annotation

    .line 516
    iget-object v0, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-ne v0, p1, :cond_1

    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result p1

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Landroid/icu/util/Calendar;->get(I)I

    move-result p1

    if-eq p1, p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method private notifyDateChanged()V
    .locals 5

    .line 589
    iget-object v0, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->sendAccessibilityEvent(I)V

    .line 590
    iget-object v0, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mOnDateChangedListener:Lcom/hozon/widget/DatePicker$OnDateChangedListener;

    if-eqz v0, :cond_0

    .line 591
    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    invoke-virtual {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getYear()I

    move-result v2

    invoke-virtual {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getMonth()I

    move-result v3

    invoke-virtual {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getDayOfMonth()I

    move-result v4

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/hozon/widget/DatePicker$OnDateChangedListener;->onDateChanged(Lcom/hozon/widget/DatePicker;III)V

    .line 593
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mAutoFillChangeListener:Lcom/hozon/widget/DatePicker$OnDateChangedListener;

    if-eqz v0, :cond_1

    .line 594
    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    invoke-virtual {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getYear()I

    move-result v2

    invoke-virtual {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getMonth()I

    move-result v3

    invoke-virtual {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getDayOfMonth()I

    move-result v4

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/hozon/widget/DatePicker$OnDateChangedListener;->onDateChanged(Lcom/hozon/widget/DatePicker;III)V

    :cond_1
    return-void
.end method

.method private parseDate(Ljava/lang/String;Landroid/icu/util/Calendar;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "date",
            "outDate"
        }
    .end annotation

    .line 507
    :try_start_0
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDateFormat:Ljava/text/DateFormat;

    invoke-virtual {v0, p1}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/icu/util/Calendar;->setTime(Ljava/util/Date;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 510
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method private reorderSpinners()V
    .locals 5

    .line 473
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mSpinners:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 476
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "yyyyMMMdd"

    invoke-static {v0, v1}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 477
    invoke-static {v0}, Llibcore/icu/ICU;->getDateFormatOrder(Ljava/lang/String;)[C

    move-result-object v0

    .line 478
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 480
    aget-char v3, v0, v2

    const/16 v4, 0x4d

    if-eq v3, v4, :cond_2

    const/16 v4, 0x64

    if-eq v3, v4, :cond_1

    const/16 v4, 0x79

    if-ne v3, v4, :cond_0

    .line 490
    iget-object v3, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mSpinners:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mFlYear:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 491
    iget-object v3, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-direct {p0, v3, v1, v2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setImeOptions(Lcom/hozon/widget/NumberPicker;II)V

    goto :goto_1

    .line 494
    :cond_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {v0}, Ljava/util/Arrays;->toString([C)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 482
    :cond_1
    iget-object v3, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mSpinners:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mFlDay:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 483
    iget-object v3, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    invoke-direct {p0, v3, v1, v2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setImeOptions(Lcom/hozon/widget/NumberPicker;II)V

    goto :goto_1

    .line 486
    :cond_2
    iget-object v3, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mSpinners:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mFlMonth:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 487
    iget-object v3, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-direct {p0, v3, v1, v2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setImeOptions(Lcom/hozon/widget/NumberPicker;II)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private setContentDescriptions()V
    .locals 3

    .line 618
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->increment:I

    sget v2, Lcom/hozon/R$string;->date_picker_increment_day_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    .line 619
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->decrement:I

    sget v2, Lcom/hozon/R$string;->date_picker_decrement_day_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    .line 621
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->increment:I

    sget v2, Lcom/hozon/R$string;->date_picker_increment_month_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    .line 622
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->decrement:I

    sget v2, Lcom/hozon/R$string;->date_picker_decrement_month_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    .line 624
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->increment:I

    sget v2, Lcom/hozon/R$string;->date_picker_increment_year_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    .line 625
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->decrement:I

    sget v2, Lcom/hozon/R$string;->date_picker_decrement_year_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    return-void
.end method

.method private setDate(III)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "year",
            "month",
            "dayOfMonth"
        }
    .end annotation

    .line 520
    iget-object v0, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v0, p1, p2, p3}, Landroid/icu/util/Calendar;->set(III)V

    .line 521
    invoke-virtual {p0}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->resetAutofilledValue()V

    .line 522
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMinDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1, p2}, Landroid/icu/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 523
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMinDate:Landroid/icu/util/Calendar;

    invoke-virtual {p2}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    goto :goto_0

    .line 524
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMaxDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1, p2}, Landroid/icu/util/Calendar;->after(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 525
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMaxDate:Landroid/icu/util/Calendar;

    invoke-virtual {p2}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    :cond_1
    :goto_0
    return-void
.end method

.method private setImeOptions(Lcom/hozon/widget/NumberPicker;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "spinner",
            "spinnerCount",
            "spinnerIndex"
        }
    .end annotation

    add-int/lit8 p2, p2, -0x1

    if-ge p3, p2, :cond_0

    const/4 p2, 0x5

    goto :goto_0

    :cond_0
    const/4 p2, 0x6

    .line 612
    :goto_0
    sget p3, Lcom/hozon/R$id;->numberpicker_input:I

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 613
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setImeOptions(I)V

    return-void
.end method

.method private trySetContentDescription(Landroid/view/View;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "root",
            "viewId",
            "contDescResId"
        }
    .end annotation

    .line 629
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 631
    iget-object p2, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mContext:Landroid/content/Context;

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private updateCalendarView()V
    .locals 4

    .line 581
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v1}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Landroid/widget/CalendarView;->setDate(JZZ)V

    return-void
.end method

.method private updateInputState()V
    .locals 3

    .line 641
    invoke-static {}, Landroid/view/inputmethod/InputMethodManager;->peekInstance()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 643
    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 644
    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->clearFocus()V

    .line 645
    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_0

    .line 646
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 647
    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->clearFocus()V

    .line 648
    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_0

    .line 649
    :cond_1
    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 650
    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->clearFocus()V

    .line 651
    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mDelegator:Lcom/hozon/widget/DatePicker;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private updateSpinners()V
    .locals 7

    .line 531
    iget-object v0, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMinDate:Landroid/icu/util/Calendar;

    invoke-virtual {v0, v1}, Landroid/icu/util/Calendar;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x1

    if-eqz v0, :cond_0

    .line 532
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v6, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v6, v4}, Landroid/icu/util/Calendar;->get(I)I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 533
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v6, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v6, v4}, Landroid/icu/util/Calendar;->getActualMaximum(I)I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    .line 534
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v3}, Lcom/hozon/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    .line 535
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setDisplayedValues([Ljava/lang/String;)V

    .line 536
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v2}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 537
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v2}, Landroid/icu/util/Calendar;->getActualMaximum(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    .line 538
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v3}, Lcom/hozon/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    goto :goto_0

    .line 539
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    iget-object v6, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMaxDate:Landroid/icu/util/Calendar;

    invoke-virtual {v0, v6}, Landroid/icu/util/Calendar;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 540
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v6, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v6, v4}, Landroid/icu/util/Calendar;->getActualMinimum(I)I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 541
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v6, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v6, v4}, Landroid/icu/util/Calendar;->get(I)I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    .line 542
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v3}, Lcom/hozon/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    .line 543
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setDisplayedValues([Ljava/lang/String;)V

    .line 544
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v2}, Landroid/icu/util/Calendar;->getActualMinimum(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 545
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v2}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    .line 546
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v3}, Lcom/hozon/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    goto :goto_0

    .line 548
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v5}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 549
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v6, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v6, v4}, Landroid/icu/util/Calendar;->getActualMaximum(I)I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    .line 550
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v5}, Lcom/hozon/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    .line 551
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setDisplayedValues([Ljava/lang/String;)V

    .line 552
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v3}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 553
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    .line 554
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v5}, Lcom/hozon/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    .line 559
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mShortMonths:[Ljava/lang/String;

    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v1}, Lcom/hozon/widget/NumberPicker;->getMinValue()I

    move-result v1

    iget-object v6, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v6}, Lcom/hozon/widget/NumberPicker;->getMaxValue()I

    move-result v6

    add-int/2addr v6, v5

    invoke-static {v0, v1, v6}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 560
    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v1, v0}, Lcom/hozon/widget/NumberPicker;->setDisplayedValues([Ljava/lang/String;)V

    .line 563
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMinDate:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v5}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 564
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMaxDate:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v5}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    .line 565
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v3}, Lcom/hozon/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    .line 568
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v5}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setValue(I)V

    .line 569
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v2}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setValue(I)V

    .line 570
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    iget-object v1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v4}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setValue(I)V

    .line 572
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->usingNumericMonths()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 573
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setRawInputType(I)V

    :cond_2
    return-void
.end method

.method private usingNumericMonths()Z
    .locals 2

    .line 447
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mShortMonths:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 411
    invoke-virtual {p0, p1}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->onPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    const/4 p1, 0x1

    return p1
.end method

.method public getCalendarView()Landroid/widget/CalendarView;
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    return-object v0
.end method

.method public getCalendarViewShown()Z
    .locals 1

    .line 376
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    invoke-virtual {v0}, Landroid/widget/CalendarView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getDayOfMonth()I
    .locals 2

    .line 291
    iget-object v0, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    return v0
.end method

.method public getFirstDayOfWeek()I
    .locals 1

    .line 301
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    invoke-virtual {v0}, Landroid/widget/CalendarView;->getFirstDayOfWeek()I

    move-result v0

    return v0
.end method

.method public getMaxDate()Landroid/icu/util/Calendar;
    .locals 3

    .line 345
    invoke-static {}, Landroid/icu/util/Calendar;->getInstance()Landroid/icu/util/Calendar;

    move-result-object v0

    .line 346
    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    invoke-virtual {v1}, Landroid/widget/CalendarView;->getMaxDate()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    return-object v0
.end method

.method public getMinDate()Landroid/icu/util/Calendar;
    .locals 3

    .line 322
    invoke-static {}, Landroid/icu/util/Calendar;->getInstance()Landroid/icu/util/Calendar;

    move-result-object v0

    .line 323
    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    invoke-virtual {v1}, Landroid/widget/CalendarView;->getMinDate()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    return-object v0
.end method

.method public getMonth()I
    .locals 2

    .line 286
    iget-object v0, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    return v0
.end method

.method public getSpinnersShown()Z
    .locals 1

    .line 386
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mSpinners:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isShown()Z

    move-result v0

    return v0
.end method

.method public getYear()I
    .locals 2

    .line 281
    iget-object v0, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    return v0
.end method

.method public hideYear()V
    .locals 3

    .line 256
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mFlYear:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 257
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mSpinners:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mFlYear:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mFlMonth:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    .line 260
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 261
    instance-of v1, v0, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_1

    .line 262
    move-object v1, v0

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 263
    iget-object v1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mFlMonth:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method public init(IIILcom/hozon/widget/DatePicker$OnDateChangedListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "year",
            "monthOfYear",
            "dayOfMonth",
            "onDateChangedListener"
        }
    .end annotation

    .line 249
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setDate(III)V

    .line 250
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateSpinners()V

    .line 251
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateCalendarView()V

    .line 252
    iput-object p4, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mOnDateChangedListener:Lcom/hozon/widget/DatePicker$OnDateChangedListener;

    return-void
.end method

.method public isEnabled()Z
    .locals 1

    .line 361
    iget-boolean v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mIsEnabled:Z

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 391
    iget-object p1, p1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setCurrentLocale(Ljava/util/Locale;)V

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "state"
        }
    .end annotation

    .line 401
    instance-of v0, p1, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate$SavedState;

    if-eqz v0, :cond_0

    .line 402
    check-cast p1, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate$SavedState;

    .line 403
    invoke-virtual {p1}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate$SavedState;->getSelectedYear()I

    move-result v0

    invoke-virtual {p1}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate$SavedState;->getSelectedMonth()I

    move-result v1

    invoke-virtual {p1}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate$SavedState;->getSelectedDay()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setDate(III)V

    .line 404
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateSpinners()V

    .line 405
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateCalendarView()V

    :cond_0
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Parcelable;)Landroid/os/Parcelable;
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "superState"
        }
    .end annotation

    .line 396
    new-instance v9, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate$SavedState;

    invoke-virtual {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getYear()I

    move-result v2

    invoke-virtual {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getMonth()I

    move-result v3

    invoke-virtual {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getDayOfMonth()I

    move-result v4

    invoke-virtual {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getMinDate()Landroid/icu/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v5

    invoke-virtual {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getMaxDate()Landroid/icu/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    move-object v0, v9

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate$SavedState;-><init>(Landroid/os/Parcelable;IIIJJ)V

    return-object v9
.end method

.method public setCalendarViewShown(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "shown"
        }
    .end annotation

    .line 371
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/CalendarView;->setVisibility(I)V

    return-void
.end method

.method protected setCurrentLocale(Ljava/util/Locale;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "locale"
        }
    .end annotation

    .line 422
    invoke-super {p0, p1}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->setCurrentLocale(Ljava/util/Locale;)V

    .line 424
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-direct {p0, v0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getCalendarForLocale(Landroid/icu/util/Calendar;Ljava/util/Locale;)Landroid/icu/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    .line 425
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMinDate:Landroid/icu/util/Calendar;

    invoke-direct {p0, v0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getCalendarForLocale(Landroid/icu/util/Calendar;Ljava/util/Locale;)Landroid/icu/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMinDate:Landroid/icu/util/Calendar;

    .line 426
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMaxDate:Landroid/icu/util/Calendar;

    invoke-direct {p0, v0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getCalendarForLocale(Landroid/icu/util/Calendar;Ljava/util/Locale;)Landroid/icu/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMaxDate:Landroid/icu/util/Calendar;

    .line 427
    iget-object v0, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    invoke-direct {p0, v0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getCalendarForLocale(Landroid/icu/util/Calendar;Ljava/util/Locale;)Landroid/icu/util/Calendar;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    .line 429
    iget-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->getActualMaximum(I)I

    move-result p1

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mNumberOfMonths:I

    .line 430
    new-instance p1, Ljava/text/DateFormatSymbols;

    invoke-direct {p1}, Ljava/text/DateFormatSymbols;-><init>()V

    invoke-virtual {p1}, Ljava/text/DateFormatSymbols;->getShortMonths()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mShortMonths:[Ljava/lang/String;

    .line 432
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->usingNumericMonths()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 435
    iget p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mNumberOfMonths:I

    new-array p1, p1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mShortMonths:[Ljava/lang/String;

    const/4 p1, 0x0

    move v1, p1

    .line 436
    :goto_0
    iget v2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mNumberOfMonths:I

    if-ge v1, v2, :cond_0

    .line 437
    iget-object v2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mShortMonths:[Ljava/lang/String;

    new-array v3, v0, [Ljava/lang/Object;

    add-int/lit8 v4, v1, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, p1

    const-string v5, "%d"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    move v1, v4

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 352
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mDaySpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/NumberPicker;->setEnabled(Z)V

    .line 353
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMonthSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/NumberPicker;->setEnabled(Z)V

    .line 354
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mYearSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/NumberPicker;->setEnabled(Z)V

    .line 355
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    invoke-virtual {v0, p1}, Landroid/widget/CalendarView;->setEnabled(Z)V

    .line 356
    iput-boolean p1, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mIsEnabled:Z

    return-void
.end method

.method public setFirstDayOfWeek(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "firstDayOfWeek"
        }
    .end annotation

    .line 296
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    invoke-virtual {v0, p1}, Landroid/widget/CalendarView;->setFirstDayOfWeek(I)V

    return-void
.end method

.method public setMaxDate(J)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxDate"
        }
    .end annotation

    .line 329
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-virtual {v0, p1, p2}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 330
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    iget-object v2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMaxDate:Landroid/icu/util/Calendar;

    invoke-virtual {v2, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    iget-object v2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMaxDate:Landroid/icu/util/Calendar;

    invoke-virtual {v2, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    if-ne v0, v1, :cond_0

    return-void

    .line 334
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMaxDate:Landroid/icu/util/Calendar;

    invoke-virtual {v0, p1, p2}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 335
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    invoke-virtual {v0, p1, p2}, Landroid/widget/CalendarView;->setMaxDate(J)V

    .line 336
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMaxDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1, p2}, Landroid/icu/util/Calendar;->after(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 337
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMaxDate:Landroid/icu/util/Calendar;

    invoke-virtual {p2}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 338
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateCalendarView()V

    .line 340
    :cond_1
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateSpinners()V

    return-void
.end method

.method public setMinDate(J)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minDate"
        }
    .end annotation

    .line 306
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    invoke-virtual {v0, p1, p2}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 307
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    iget-object v2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMinDate:Landroid/icu/util/Calendar;

    invoke-virtual {v2, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mTempDate:Landroid/icu/util/Calendar;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    iget-object v2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMinDate:Landroid/icu/util/Calendar;

    invoke-virtual {v2, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    if-ne v0, v1, :cond_0

    return-void

    .line 311
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMinDate:Landroid/icu/util/Calendar;

    invoke-virtual {v0, p1, p2}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 312
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mCalendarView:Landroid/widget/CalendarView;

    invoke-virtual {v0, p1, p2}, Landroid/widget/CalendarView;->setMinDate(J)V

    .line 313
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMinDate:Landroid/icu/util/Calendar;

    invoke-virtual {p1, p2}, Landroid/icu/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 314
    iget-object p1, p0, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->mCurrentDate:Landroid/icu/util/Calendar;

    iget-object p2, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mMinDate:Landroid/icu/util/Calendar;

    invoke-virtual {p2}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 315
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateCalendarView()V

    .line 317
    :cond_1
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateSpinners()V

    return-void
.end method

.method public setSpinnersShown(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "shown"
        }
    .end annotation

    .line 381
    iget-object v0, p0, Lcom/hozon/widget/DatePickerSpinnerDelegate;->mSpinners:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public updateDate(III)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "year",
            "month",
            "dayOfMonth"
        }
    .end annotation

    .line 270
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->isNewDate(III)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 273
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setDate(III)V

    .line 274
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateSpinners()V

    .line 275
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateCalendarView()V

    .line 276
    invoke-direct {p0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->notifyDateChanged()V

    return-void
.end method
