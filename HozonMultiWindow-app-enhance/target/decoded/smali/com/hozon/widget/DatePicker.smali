.class public Lcom/hozon/widget/DatePicker;
.super Landroid/widget/FrameLayout;
.source "DatePicker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/DatePicker$ValidationCallback;,
        Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;,
        Lcom/hozon/widget/DatePicker$DatePickerDelegate;,
        Lcom/hozon/widget/DatePicker$OnDateChangedListener;,
        Lcom/hozon/widget/DatePicker$DatePickerMode;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field public static final MODE_CALENDAR:I = 0x2

.field public static final MODE_SPINNER:I = 0x1


# instance fields
.field protected mDateCount:I

.field private final mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

.field private final mMode:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/hozon/widget/DatePicker;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozon/widget/DatePicker;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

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

    .line 85
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/DatePicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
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

    .line 89
    sget v0, Lcom/hozon/R$attr;->datePickerStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/DatePicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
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

    .line 93
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/DatePicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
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

    .line 97
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 v0, 0x3

    .line 53
    iput v0, p0, Lcom/hozon/widget/DatePicker;->mDateCount:I

    .line 100
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getImportantForAutofill()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 101
    invoke-virtual {p0, v2}, Landroid/widget/FrameLayout;->setImportantForAutofill(I)V

    .line 104
    :cond_0
    sget-object v1, Lcom/hozon/R$styleable;->DatePicker:[I

    invoke-virtual {p1, p2, v1, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 105
    sget v3, Lcom/hozon/R$styleable;->DatePicker_dialogMode:I

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    .line 106
    sget v5, Lcom/hozon/R$styleable;->DatePicker_datePickerMode:I

    invoke-virtual {v1, v5, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    .line 107
    sget v5, Lcom/hozon/R$styleable;->DatePicker_firstDayOfWeek:I

    invoke-virtual {v1, v5, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v4

    .line 108
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    const/4 v1, 0x2

    if-ne v2, v1, :cond_1

    if-eqz v3, :cond_1

    .line 113
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$integer;->date_picker_mode:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, p0, Lcom/hozon/widget/DatePicker;->mMode:I

    goto :goto_0

    .line 115
    :cond_1
    iput v2, p0, Lcom/hozon/widget/DatePicker;->mMode:I

    .line 117
    :goto_0
    sget-object v1, Lcom/hozon/R$styleable;->DatePicker:[I

    invoke-virtual {p1, p2, v1, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 119
    sget v2, Lcom/hozon/R$styleable;->DatePicker_itemCount:I

    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/DatePicker;->mDateCount:I

    .line 120
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 122
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/hozon/widget/DatePicker;->createSpinnerUIDelegate(Landroid/content/Context;Landroid/util/AttributeSet;II)Lcom/hozon/widget/DatePickerSpinnerDelegate;

    move-result-object p2

    iput-object p2, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    if-eqz v4, :cond_3

    .line 124
    invoke-virtual {p0, v4}, Lcom/hozon/widget/DatePicker;->setFirstDayOfWeek(I)V

    .line 126
    :cond_3
    iget-object p2, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    new-instance p3, Lcom/hozon/widget/DatePicker$1;

    invoke-direct {p3, p0, p1}, Lcom/hozon/widget/DatePicker$1;-><init>(Lcom/hozon/widget/DatePicker;Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->setAutoFillChangeListener(Lcom/hozon/widget/DatePicker$OnDateChangedListener;)V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 31
    sget-object v0, Lcom/hozon/widget/DatePicker;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private createSpinnerUIDelegate(Landroid/content/Context;Landroid/util/AttributeSet;II)Lcom/hozon/widget/DatePickerSpinnerDelegate;
    .locals 7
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

    .line 138
    new-instance v6, Lcom/hozon/widget/DatePickerSpinnerDelegate;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/hozon/widget/DatePickerSpinnerDelegate;-><init>(Lcom/hozon/widget/DatePicker;Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-object v6
.end method


# virtual methods
.method public autofill(Landroid/view/autofill/AutofillValue;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 740
    invoke-virtual {p0}, Lcom/hozon/widget/DatePicker;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 744
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->autofill(Landroid/view/autofill/AutofillValue;)V

    return-void
.end method

.method public dispatchPopulateAccessibilityEventInternal(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 288
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchProvideAutofillStructure(Landroid/view/ViewStructure;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "structure",
            "flags"
        }
    .end annotation

    .line 734
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getAutofillId()Landroid/view/autofill/AutofillId;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewStructure;->setAutofillId(Landroid/view/autofill/AutofillId;)V

    .line 735
    invoke-virtual {p0, p1, p2}, Landroid/widget/FrameLayout;->onProvideAutofillStructure(Landroid/view/ViewStructure;I)V

    return-void
.end method

.method protected dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "container"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .line 424
    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->dispatchThawSelfOnly(Landroid/util/SparseArray;)V

    return-void
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .locals 1

    .line 300
    const-class v0, Lcom/hozon/widget/DatePicker;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAutofillType()I
    .locals 1

    .line 749
    invoke-virtual {p0}, Lcom/hozon/widget/DatePicker;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getAutofillValue()Landroid/view/autofill/AutofillValue;
    .locals 1

    .line 754
    invoke-virtual {p0}, Lcom/hozon/widget/DatePicker;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->getAutofillValue()Landroid/view/autofill/AutofillValue;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getCalendarView()Landroid/widget/CalendarView;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 375
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getCalendarView()Landroid/widget/CalendarView;

    move-result-object v0

    return-object v0
.end method

.method public getCalendarViewShown()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 360
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getCalendarViewShown()Z

    move-result v0

    return v0
.end method

.method public getDayOfMonth()I
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getDayOfMonth()I

    move-result v0

    return v0
.end method

.method public getFirstDayOfWeek()I
    .locals 1

    .line 345
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getFirstDayOfWeek()I

    move-result v0

    return v0
.end method

.method public getMaxDate()J
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getMaxDate()Landroid/icu/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMinDate()J
    .locals 2

    .line 224
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getMinDate()Landroid/icu/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMode()I
    .locals 1

    .line 151
    iget v0, p0, Lcom/hozon/widget/DatePicker;->mMode:I

    return v0
.end method

.method public getMonth()I
    .locals 1

    .line 204
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getMonth()I

    move-result v0

    return v0
.end method

.method public getSpinnersShown()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 404
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getSpinnersShown()Z

    move-result v0

    return v0
.end method

.method public getYear()I
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->getYear()I

    move-result v0

    return v0
.end method

.method public hideYear()V
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->hideYear()V

    return-void
.end method

.method public init(IIILcom/hozon/widget/DatePicker$OnDateChangedListener;)V
    .locals 1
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

    .line 165
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->init(IIILcom/hozon/widget/DatePicker$OnDateChangedListener;)V

    return-void
.end method

.method public isEnabled()Z
    .locals 1

    .line 281
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->isEnabled()Z

    move-result v0

    return v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 305
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 306
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onPopulateAccessibilityEventInternal(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 295
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->onPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "state"
        }
    .end annotation

    .line 435
    check-cast p1, Landroid/view/View$BaseSavedState;

    .line 436
    invoke-virtual {p1}, Landroid/view/View$BaseSavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 437
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 429
    invoke-super {p0}, Landroid/widget/FrameLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 430
    iget-object v1, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v1, v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->onSaveInstanceState(Landroid/os/Parcelable;)Landroid/os/Parcelable;

    move-result-object v0

    return-object v0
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

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 390
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setCalendarViewShown(Z)V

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

    .line 272
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->isEnabled()Z

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    .line 275
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    .line 276
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setEnabled(Z)V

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

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/4 v0, 0x7

    if-gt p1, v0, :cond_0

    .line 327
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setFirstDayOfWeek(I)V

    return-void

    .line 325
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "firstDayOfWeek must be between 1 and 7"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setMaxDate(J)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxDate"
        }
    .end annotation

    .line 257
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1, p2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setMaxDate(J)V

    return-void
.end method

.method public setMinDate(J)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minDate"
        }
    .end annotation

    .line 234
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1, p2}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setMinDate(J)V

    return-void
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

    .line 175
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->setOnDateChangedListener(Lcom/hozon/widget/DatePicker$OnDateChangedListener;)V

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

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 419
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->setSpinnersShown(Z)V

    return-void
.end method

.method public setValidationCallback(Lcom/hozon/widget/DatePicker$ValidationCallback;)V
    .locals 1
    .param p1    # Lcom/hozon/widget/DatePicker$ValidationCallback;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .line 267
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/DatePicker$AbstractDatePickerDelegate;->setValidationCallback(Lcom/hozon/widget/DatePicker$ValidationCallback;)V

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

    .line 190
    iget-object v0, p0, Lcom/hozon/widget/DatePicker;->mDelegate:Lcom/hozon/widget/DatePickerSpinnerDelegate;

    invoke-virtual {v0, p1, p2, p3}, Lcom/hozon/widget/DatePickerSpinnerDelegate;->updateDate(III)V

    return-void
.end method
