.class Lcom/hozon/widget/TimePickerSpinnerDelegate;
.super Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;
.source "TimePickerSpinnerDelegate.java"


# static fields
.field private static final DEFAULT_ENABLED_STATE:Z = true

.field private static final HOURS_IN_HALF_DAY:I = 0xc


# instance fields
.field private final mAmPmButton:Landroid/widget/Button;

.field private final mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

.field private final mAmPmSpinnerInput:Landroid/widget/TextView;

.field private final mAmPmStrings:[Ljava/lang/String;

.field private final mDivider:Landroid/widget/TextView;

.field private mHourFormat:C

.field private final mHourSpinner:Lcom/hozon/widget/NumberPicker;

.field private final mHourSpinnerInput:Landroid/widget/TextView;

.field private mHourWithTwoDigit:Z

.field private mIs24HourView:Z

.field private mIsAm:Z

.field private mIsEnabled:Z

.field private final mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

.field private final mMinuteSpinnerInput:Landroid/widget/TextView;

.field private final mTempCalendar:Ljava/util/Calendar;


# direct methods
.method public constructor <init>(Lcom/hozon/widget/TimePicker;Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 3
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

    .line 77
    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;-><init>(Lcom/hozon/widget/TimePicker;Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 68
    iput-boolean p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIsEnabled:Z

    .line 80
    iget-object v0, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/hozon/R$styleable;->TimePicker:[I

    invoke-virtual {v0, p3, v1, p4, p5}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p3

    .line 82
    invoke-virtual {p3}, Landroid/content/res/TypedArray;->recycle()V

    .line 84
    iget-object p3, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mContext:Landroid/content/Context;

    invoke-static {p3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    .line 85
    sget p4, Lcom/hozon/R$layout;->view_time_picker:I

    iget-object p5, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    invoke-virtual {p3, p4, p5, p1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    const/4 p4, 0x0

    .line 86
    invoke-virtual {p3, p4}, Landroid/view/View;->setSaveFromParentEnabled(Z)V

    .line 89
    sget p5, Lcom/hozon/R$id;->hour:I

    invoke-virtual {p3, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Lcom/hozon/widget/NumberPicker;

    iput-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    .line 90
    iget-object v0, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    iget v0, v0, Lcom/hozon/widget/TimePicker;->mTimeCount:I

    invoke-virtual {p5, v0}, Lcom/hozon/widget/NumberPicker;->setItemCount(I)V

    .line 91
    iget-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    new-instance v0, Lcom/hozon/widget/TimePickerSpinnerDelegate$1;

    invoke-direct {v0, p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate$1;-><init>(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    invoke-virtual {p5, v0}, Lcom/hozon/widget/NumberPicker;->setOnValueChangedListener(Lcom/hozon/widget/NumberPicker$OnValueChangeListener;)V

    .line 107
    iget-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    sget v0, Lcom/hozon/R$id;->numberpicker_input:I

    invoke-virtual {p5, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/TextView;

    iput-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinnerInput:Landroid/widget/TextView;

    const/4 v0, 0x5

    .line 108
    invoke-virtual {p5, v0}, Landroid/widget/TextView;->setImeOptions(I)V

    .line 111
    sget p5, Lcom/hozon/R$id;->divider:I

    invoke-virtual {p3, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/TextView;

    iput-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mDivider:Landroid/widget/TextView;

    if-eqz p5, :cond_0

    .line 113
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setDividerText()V

    .line 117
    :cond_0
    sget p5, Lcom/hozon/R$id;->minute:I

    invoke-virtual {p3, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Lcom/hozon/widget/NumberPicker;

    iput-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    .line 118
    iget-object v1, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    iget v1, v1, Lcom/hozon/widget/TimePicker;->mTimeCount:I

    invoke-virtual {p5, v1}, Lcom/hozon/widget/NumberPicker;->setItemCount(I)V

    .line 119
    iget-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {p5, p4}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 120
    iget-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    const/16 v1, 0x3b

    invoke-virtual {p5, v1}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    .line 121
    iget-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    const-wide/16 v1, 0x64

    invoke-virtual {p5, v1, v2}, Lcom/hozon/widget/NumberPicker;->setOnLongPressUpdateInterval(J)V

    .line 122
    iget-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-static {}, Lcom/hozon/widget/NumberPicker;->getTwoDigitFormatter()Lcom/hozon/widget/NumberPicker$Formatter;

    move-result-object v1

    invoke-virtual {p5, v1}, Lcom/hozon/widget/NumberPicker;->setFormatter(Lcom/hozon/widget/NumberPicker$Formatter;)V

    .line 123
    iget-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    new-instance v1, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;

    invoke-direct {v1, p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate$2;-><init>(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    invoke-virtual {p5, v1}, Lcom/hozon/widget/NumberPicker;->setOnValueChangedListener(Lcom/hozon/widget/NumberPicker$OnValueChangeListener;)V

    .line 147
    iget-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->numberpicker_input:I

    invoke-virtual {p5, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/TextView;

    iput-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinnerInput:Landroid/widget/TextView;

    .line 148
    invoke-virtual {p5, v0}, Landroid/widget/TextView;->setImeOptions(I)V

    .line 151
    invoke-static {p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getAmPmStrings(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmStrings:[Ljava/lang/String;

    .line 154
    sget p2, Lcom/hozon/R$id;->amPm:I

    invoke-virtual {p3, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 155
    instance-of p3, p2, Landroid/widget/Button;

    const/4 p5, 0x0

    if-eqz p3, :cond_1

    .line 156
    iput-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    .line 157
    iput-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinnerInput:Landroid/widget/TextView;

    .line 158
    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmButton:Landroid/widget/Button;

    .line 159
    new-instance p3, Lcom/hozon/widget/TimePickerSpinnerDelegate$3;

    invoke-direct {p3, p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate$3;-><init>(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 169
    :cond_1
    iput-object p5, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmButton:Landroid/widget/Button;

    .line 170
    check-cast p2, Lcom/hozon/widget/NumberPicker;

    iput-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    .line 171
    iget-object p3, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    iget p3, p3, Lcom/hozon/widget/TimePicker;->mTimeCount:I

    invoke-virtual {p2, p3}, Lcom/hozon/widget/NumberPicker;->setItemCount(I)V

    .line 172
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {p2, p4}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 173
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {p2, p1}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    .line 174
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    iget-object p3, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmStrings:[Ljava/lang/String;

    invoke-virtual {p2, p3}, Lcom/hozon/widget/NumberPicker;->setDisplayedValues([Ljava/lang/String;)V

    .line 175
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    new-instance p3, Lcom/hozon/widget/TimePickerSpinnerDelegate$4;

    invoke-direct {p3, p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate$4;-><init>(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V

    invoke-virtual {p2, p3}, Lcom/hozon/widget/NumberPicker;->setOnValueChangedListener(Lcom/hozon/widget/NumberPicker$OnValueChangeListener;)V

    .line 185
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    sget p3, Lcom/hozon/R$id;->numberpicker_input:I

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinnerInput:Landroid/widget/TextView;

    const/4 p3, 0x6

    .line 186
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setImeOptions(I)V

    .line 206
    :goto_0
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getHourFormatData()V

    .line 209
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->updateHourControl()V

    .line 210
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->updateMinuteControl()V

    .line 211
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->updateAmPmControl()V

    .line 214
    iget-object p2, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mLocale:Ljava/util/Locale;

    invoke-static {p2}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object p2

    iput-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mTempCalendar:Ljava/util/Calendar;

    const/16 p3, 0xb

    .line 215
    invoke-virtual {p2, p3}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setHour(I)V

    .line 216
    iget-object p2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mTempCalendar:Ljava/util/Calendar;

    const/16 p3, 0xc

    invoke-virtual {p2, p3}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setMinute(I)V

    .line 218
    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->isEnabled()Z

    move-result p2

    if-nez p2, :cond_2

    .line 219
    invoke-virtual {p0, p4}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setEnabled(Z)V

    .line 223
    :cond_2
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setContentDescriptions()V

    .line 226
    iget-object p2, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getImportantForAccessibility()I

    move-result p2

    if-nez p2, :cond_3

    .line 227
    iget-object p2, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->setImportantForAccessibility(I)V

    :cond_3
    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->updateInputState()V

    return-void
.end method

.method static synthetic access$100(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIsAm:Z

    return p0
.end method

.method static synthetic access$102(Lcom/hozon/widget/TimePickerSpinnerDelegate;Z)Z
    .locals 0

    .line 46
    iput-boolean p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIsAm:Z

    return p1
.end method

.method static synthetic access$200(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->updateAmPmControl()V

    return-void
.end method

.method static synthetic access$300(Lcom/hozon/widget/TimePickerSpinnerDelegate;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->onTimeChanged()V

    return-void
.end method

.method static synthetic access$400(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozon/widget/TimePickerSpinnerDelegate;)Lcom/hozon/widget/NumberPicker;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    return-object p0
.end method

.method public static getAmPmStrings(Landroid/content/Context;)[Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 588
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v1, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-static {v1}, Llibcore/icu/LocaleData;->get(Ljava/util/Locale;)Llibcore/icu/LocaleData;

    .line 589
    sget v1, Lcom/hozon/R$string;->am:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 590
    sget v1, Lcom/hozon/R$string;->pm:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    aput-object p0, v0, v1

    return-object v0
.end method

.method private getHourFormatData()V
    .locals 5

    .line 237
    iget-object v0, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mLocale:Ljava/util/Locale;

    .line 238
    iget-boolean v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIs24HourView:Z

    if-eqz v1, :cond_0

    const-string v1, "Hm"

    goto :goto_0

    :cond_0
    const-string v1, "hm"

    .line 237
    :goto_0
    invoke-static {v0, v1}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 239
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    .line 240
    iput-boolean v2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourWithTwoDigit:Z

    :goto_1
    if-ge v2, v1, :cond_3

    .line 245
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x48

    if-eq v3, v4, :cond_2

    const/16 v4, 0x68

    if-eq v3, v4, :cond_2

    const/16 v4, 0x4b

    if-eq v3, v4, :cond_2

    const/16 v4, 0x6b

    if-ne v3, v4, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 247
    :cond_2
    :goto_2
    iput-char v3, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourFormat:C

    const/4 v4, 0x1

    add-int/2addr v2, v4

    if-ge v2, v1, :cond_3

    .line 248
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v3, v0, :cond_3

    .line 249
    iput-boolean v4, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourWithTwoDigit:Z

    :cond_3
    return-void
.end method

.method private isAmPmAtStart()Z
    .locals 2

    .line 257
    iget-object v0, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mLocale:Ljava/util/Locale;

    const-string v1, "hm"

    invoke-static {v0, v1}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "a"

    .line 260
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private onTimeChanged()V
    .locals 4

    .line 518
    iget-object v0, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->sendAccessibilityEvent(I)V

    .line 519
    iget-object v0, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mOnTimeChangedListener:Lcom/hozon/widget/TimePicker$OnTimeChangedListener;

    if-eqz v0, :cond_0

    .line 520
    iget-object v1, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getHour()I

    move-result v2

    .line 521
    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getMinute()I

    move-result v3

    .line 520
    invoke-interface {v0, v1, v2, v3}, Lcom/hozon/widget/TimePicker$OnTimeChangedListener;->onTimeChanged(Lcom/hozon/widget/TimePicker;II)V

    .line 523
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mAutoFillChangeListener:Lcom/hozon/widget/TimePicker$OnTimeChangedListener;

    if-eqz v0, :cond_1

    .line 524
    iget-object v1, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getHour()I

    move-result v2

    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getMinute()I

    move-result v3

    invoke-interface {v0, v1, v2, v3}, Lcom/hozon/widget/TimePicker$OnTimeChangedListener;->onTimeChanged(Lcom/hozon/widget/TimePicker;II)V

    :cond_1
    return-void
.end method

.method private setContentDescriptions()V
    .locals 3

    .line 561
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->increment:I

    sget v2, Lcom/hozon/R$string;->time_picker_increment_minute_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    .line 563
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->decrement:I

    sget v2, Lcom/hozon/R$string;->time_picker_decrement_minute_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    .line 566
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->increment:I

    sget v2, Lcom/hozon/R$string;->time_picker_increment_hour_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    .line 568
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->decrement:I

    sget v2, Lcom/hozon/R$string;->time_picker_decrement_hour_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    .line 571
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    if-eqz v0, :cond_0

    .line 572
    sget v1, Lcom/hozon/R$id;->increment:I

    sget v2, Lcom/hozon/R$string;->time_picker_increment_set_pm_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    .line 574
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    sget v1, Lcom/hozon/R$id;->decrement:I

    sget v2, Lcom/hozon/R$string;->time_picker_decrement_set_am_button:I

    invoke-direct {p0, v0, v1, v2}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->trySetContentDescription(Landroid/view/View;II)V

    :cond_0
    return-void
.end method

.method private setCurrentHour(IZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "currentHour",
            "notifyTimeChanged"
        }
    .end annotation

    .line 309
    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getHour()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 312
    :cond_0
    invoke-virtual {p0}, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->resetAutofilledValue()V

    .line 313
    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->is24Hour()Z

    move-result v0

    if-nez v0, :cond_3

    const/16 v0, 0xc

    if-lt p1, v0, :cond_1

    const/4 v1, 0x0

    .line 316
    iput-boolean v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIsAm:Z

    if-le p1, v0, :cond_2

    add-int/lit8 p1, p1, -0xc

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    .line 321
    iput-boolean v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIsAm:Z

    if-nez p1, :cond_2

    move p1, v0

    .line 326
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->updateAmPmControl()V

    .line 328
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/NumberPicker;->setValue(I)V

    if-eqz p2, :cond_4

    .line 330
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->onTimeChanged()V

    :cond_4
    return-void
.end method

.method private setCurrentMinute(IZ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "minute",
            "notifyTimeChanged"
        }
    .end annotation

    .line 352
    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getMinute()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 355
    :cond_0
    invoke-virtual {p0}, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->resetAutofilledValue()V

    .line 356
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/NumberPicker;->setValue(I)V

    if-eqz p2, :cond_1

    .line 358
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->onTimeChanged()V

    :cond_1
    return-void
.end method

.method private setDividerText()V
    .locals 4

    .line 272
    iget-boolean v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIs24HourView:Z

    if-eqz v0, :cond_0

    const-string v0, "Hm"

    goto :goto_0

    :cond_0
    const-string v0, "hm"

    .line 273
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mLocale:Ljava/util/Locale;

    invoke-static {v1, v0}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x48

    .line 276
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    const/16 v1, 0x68

    .line 278
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    :cond_1
    if-ne v1, v2, :cond_2

    const-string v0, ":"

    goto :goto_1

    :cond_2
    const/16 v3, 0x6d

    add-int/lit8 v1, v1, 0x1

    .line 284
    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-ne v3, v2, :cond_3

    .line 286
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 288
    :cond_3
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 291
    :goto_1
    iget-object v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mDivider:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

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

    .line 580
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 582
    iget-object p2, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mContext:Landroid/content/Context;

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private updateAmPmControl()V
    .locals 4

    .line 498
    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->is24Hour()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 499
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 500
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 502
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    .line 505
    :cond_1
    iget-boolean v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIsAm:Z

    xor-int/lit8 v0, v0, 0x1

    .line 506
    iget-object v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 507
    invoke-virtual {v1, v0}, Lcom/hozon/widget/NumberPicker;->setValue(I)V

    .line 508
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 510
    :cond_2
    iget-object v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmButton:Landroid/widget/Button;

    iget-object v3, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmStrings:[Ljava/lang/String;

    aget-object v0, v3, v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 511
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 514
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->sendAccessibilityEvent(I)V

    return-void
.end method

.method private updateHourControl()V
    .locals 4

    .line 529
    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->is24Hour()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 531
    iget-char v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourFormat:C

    const/16 v3, 0x6b

    if-ne v0, v3, :cond_0

    .line 532
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v2}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 533
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    const/16 v1, 0x18

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    goto :goto_0

    .line 535
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 536
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    const/16 v1, 0x17

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    goto :goto_0

    .line 540
    :cond_1
    iget-char v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourFormat:C

    const/16 v3, 0x4b

    if-ne v0, v3, :cond_2

    .line 541
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 542
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    goto :goto_0

    .line 544
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, v2}, Lcom/hozon/widget/NumberPicker;->setMinValue(I)V

    .line 545
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setMaxValue(I)V

    .line 548
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    iget-boolean v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourWithTwoDigit:Z

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/hozon/widget/NumberPicker;->getTwoDigitFormatter()Lcom/hozon/widget/NumberPicker$Formatter;

    move-result-object v1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Lcom/hozon/widget/NumberPicker;->setFormatter(Lcom/hozon/widget/NumberPicker$Formatter;)V

    return-void
.end method

.method private updateInputState()V
    .locals 3

    .line 482
    invoke-static {}, Landroid/view/inputmethod/InputMethodManager;->peekInstance()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 484
    iget-object v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 485
    iget-object v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->clearFocus()V

    .line 486
    iget-object v1, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_0

    .line 487
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 488
    iget-object v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->clearFocus()V

    .line 489
    iget-object v1, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_0

    .line 490
    :cond_1
    iget-object v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 491
    iget-object v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinnerInput:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->clearFocus()V

    .line 492
    iget-object v1, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mDelegator:Lcom/hozon/widget/TimePicker;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private updateMinuteControl()V
    .locals 2

    .line 552
    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->is24Hour()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 553
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinnerInput:Landroid/widget/TextView;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setImeOptions(I)V

    goto :goto_0

    .line 555
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinnerInput:Landroid/widget/TextView;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setImeOptions(I)V

    :goto_0
    return-void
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

    .line 430
    invoke-virtual {p0, p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->onPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    const/4 p1, 0x1

    return p1
.end method

.method public getAmView()Landroid/view/View;
    .locals 1

    .line 466
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinnerInput:Landroid/widget/TextView;

    return-object v0
.end method

.method public getBaseline()I
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBaseline()I

    move-result v0

    return v0
.end method

.method public getHour()I
    .locals 2

    .line 336
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0}, Lcom/hozon/widget/NumberPicker;->getValue()I

    move-result v0

    .line 337
    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->is24Hour()Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 339
    :cond_0
    iget-boolean v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIsAm:Z

    if-eqz v1, :cond_1

    .line 340
    rem-int/lit8 v0, v0, 0xc

    return v0

    .line 342
    :cond_1
    rem-int/lit8 v0, v0, 0xc

    add-int/lit8 v0, v0, 0xc

    return v0
.end method

.method public getHourView()Landroid/view/View;
    .locals 1

    .line 452
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinnerInput:Landroid/widget/TextView;

    return-object v0
.end method

.method public getMinute()I
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0}, Lcom/hozon/widget/NumberPicker;->getValue()I

    move-result v0

    return v0
.end method

.method public getMinuteView()Landroid/view/View;
    .locals 1

    .line 459
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinnerInput:Landroid/widget/TextView;

    return-object v0
.end method

.method public getPmView()Landroid/view/View;
    .locals 1

    .line 473
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinnerInput:Landroid/widget/TextView;

    return-object v0
.end method

.method public is24Hour()Z
    .locals 1

    .line 386
    iget-boolean v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIs24HourView:Z

    return v0
.end method

.method public isEnabled()Z
    .locals 1

    .line 406
    iget-boolean v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIsEnabled:Z

    return v0
.end method

.method public onPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 437
    iget-boolean v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIs24HourView:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x81

    goto :goto_0

    :cond_0
    const/16 v0, 0x41

    .line 442
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mTempCalendar:Ljava/util/Calendar;

    const/16 v2, 0xb

    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getHour()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 443
    iget-object v1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mTempCalendar:Ljava/util/Calendar;

    const/16 v2, 0xc

    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getMinute()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 444
    iget-object v1, p0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mTempCalendar:Ljava/util/Calendar;

    .line 445
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    .line 444
    invoke-static {v1, v2, v3, v0}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object v0

    .line 446
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "state"
        }
    .end annotation

    .line 421
    instance-of v0, p1, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;

    if-eqz v0, :cond_0

    .line 422
    check-cast p1, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;

    .line 423
    invoke-virtual {p1}, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;->getHour()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setHour(I)V

    .line 424
    invoke-virtual {p1}, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;->getMinute()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setMinute(I)V

    :cond_0
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Parcelable;)Landroid/os/Parcelable;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "superState"
        }
    .end annotation

    .line 416
    new-instance v0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;

    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getHour()I

    move-result v1

    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getMinute()I

    move-result v2

    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->is24Hour()Z

    move-result v3

    invoke-direct {v0, p1, v1, v2, v3}, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;-><init>(Landroid/os/Parcelable;IIZ)V

    return-object v0
.end method

.method public setDate(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hour",
            "minute"
        }
    .end annotation

    const/4 v0, 0x0

    .line 296
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setCurrentHour(IZ)V

    .line 297
    invoke-direct {p0, p2, v0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setCurrentMinute(IZ)V

    .line 299
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->onTimeChanged()V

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

    .line 391
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mMinuteSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/NumberPicker;->setEnabled(Z)V

    .line 392
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mDivider:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 393
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 395
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mHourSpinner:Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/NumberPicker;->setEnabled(Z)V

    .line 396
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmSpinner:Lcom/hozon/widget/NumberPicker;

    if-eqz v0, :cond_1

    .line 397
    invoke-virtual {v0, p1}, Lcom/hozon/widget/NumberPicker;->setEnabled(Z)V

    goto :goto_0

    .line 399
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mAmPmButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 401
    :goto_0
    iput-boolean p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIsEnabled:Z

    return-void
.end method

.method public setHour(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hour"
        }
    .end annotation

    const/4 v0, 0x1

    .line 304
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setCurrentHour(IZ)V

    return-void
.end method

.method public setIs24Hour(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "is24Hour"
        }
    .end annotation

    .line 369
    iget-boolean v0, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIs24HourView:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 373
    :cond_0
    invoke-virtual {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getHour()I

    move-result v0

    .line 375
    iput-boolean p1, p0, Lcom/hozon/widget/TimePickerSpinnerDelegate;->mIs24HourView:Z

    .line 376
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->getHourFormatData()V

    .line 377
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->updateHourControl()V

    const/4 p1, 0x0

    .line 379
    invoke-direct {p0, v0, p1}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setCurrentHour(IZ)V

    .line 380
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->updateMinuteControl()V

    .line 381
    invoke-direct {p0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->updateAmPmControl()V

    return-void
.end method

.method public setMinute(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minute"
        }
    .end annotation

    const/4 v0, 0x1

    .line 348
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/TimePickerSpinnerDelegate;->setCurrentMinute(IZ)V

    return-void
.end method

.method public validateInput()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
