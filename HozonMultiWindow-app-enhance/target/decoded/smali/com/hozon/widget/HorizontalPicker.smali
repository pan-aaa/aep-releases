.class public Lcom/hozon/widget/HorizontalPicker;
.super Landroid/widget/LinearLayout;
.source "HorizontalPicker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;,
        Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;,
        Lcom/hozon/widget/HorizontalPicker$CustomEditText;,
        Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;,
        Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;,
        Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;,
        Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;,
        Lcom/hozon/widget/HorizontalPicker$InputTextFilter;,
        Lcom/hozon/widget/HorizontalPicker$Formatter;,
        Lcom/hozon/widget/HorizontalPicker$OnScrollListener;,
        Lcom/hozon/widget/HorizontalPicker$OnValueChangeListener;
    }
.end annotation


# static fields
.field private static final DEFAULT_LONG_PRESS_UPDATE_INTERVAL:J = 0x12cL

.field private static final DIGIT_CHARACTERS:[C

.field private static final SELECTOR_ADJUSTMENT_DURATION_MILLIS:I = 0x320

.field private static final SELECTOR_MAX_FLING_VELOCITY_ADJUSTMENT:F = 1.6f

.field private static SELECTOR_MIDDLE_ITEM_INDEX:I = 0x0

.field private static SELECTOR_WHEEL_ITEM_COUNT:I = 0x3

.field private static final SIZE_UNSPECIFIED:I = -0x1

.field private static final SNAP_SCROLL_DURATION:I = 0x12c

.field private static TOP_AND_BOTTOM_FADING_EDGE_STRENGTH:F

.field private static UNSCALED_DEFAULT_SELECTION_DIVIDERS_DISTANCE:I

.field private static UNSCALED_DEFAULT_SELECTION_DIVIDER_HEIGHT:I


# instance fields
.field private final NUMBER_CONTENT_DISTANCE:I

.field private drawableColorNormal:I

.field private drawableColorSelected:I

.field private hideDrawable:Z

.field private mAccessibilityNodeProvider:Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;

.field private mAddSize:I

.field private final mAdjustScroller:Landroid/widget/Scroller;

.field private mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;

.field private mBottomSelectionDividerBottom:I

.field private mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;

.field private final mComputeMaxWidth:Z

.field private mCurrentScrollOffset:I

.field private final mDecrementButton:Landroid/widget/ImageButton;

.field private mDecrementVirtualButtonPressed:Z

.field private mDisplayDrawable:Landroid/graphics/drawable/Drawable;

.field private mDisplayedValues:[Ljava/lang/String;

.field private final mFlingScroller:Landroid/widget/Scroller;

.field private mFormatter:Lcom/hozon/widget/HorizontalPicker$Formatter;

.field private final mHasSelectorWheel:Z

.field private mHideWheelUntilFocused:Z

.field private mIconTextDistance:I

.field private mIgnoreMoveEvents:Z

.field private final mIncrementButton:Landroid/widget/ImageButton;

.field private mIncrementVirtualButtonPressed:Z

.field private mInitialScrollOffset:I

.field private final mInputText:Landroid/widget/EditText;

.field private mLastDownEventTime:J

.field private mLastDownOrMoveeventX:F

.field private mLastDowneventX:F

.field private mLastHandledDownDpadKeyCode:I

.field private mLastHoveredChildVirtualViewId:I

.field private mLongPressUpdateInterval:J

.field private final mMaxHeight:I

.field private mMaxValue:I

.field private mMaxWidth:I

.field private mMaximumFlingVelocity:I

.field private final mMinHeight:I

.field private mMinValue:I

.field private final mMinWidth:I

.field private mMinimumFlingVelocity:I

.field private mOnScrollListener:Lcom/hozon/widget/HorizontalPicker$OnScrollListener;

.field private mOnValueChangeListener:Lcom/hozon/widget/HorizontalPicker$OnValueChangeListener;

.field private mPerformClickOnTap:Z

.field private final mPressedStateHelper:Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;

.field private mPreviousScrollerY:I

.field private mResetDisplayCommand:Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;

.field private mScrollState:I

.field private mSelectedIconSize:I

.field private mSelectionDivider:Landroid/graphics/drawable/Drawable;

.field private mSelectionDividerHeight:I

.field private final mSelectionDividersDistance:I

.field private mSelectorElementHeight:I

.field private final mSelectorIndexToStringCache:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mSelectorIndices:[I

.field private mSelectorTextGapHeight:I

.field private final mSelectorWheelPaint:Landroid/graphics/Paint;

.field private mSetSelectionCommand:Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;

.field private mText:Ljava/lang/String;

.field private mTextContentSize:I

.field private mTextSelectedSize:I

.field private mTextSize:I

.field private mTopSelectionDividerTop:I

.field private mTouchSlop:I

.field private mUnSelectedIconSize:I

.field private mValue:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mWrapSelectorWheel:Z

.field private mWrapSelectorWheelPreferred:Z

.field private textColorNormal:I

.field private textColorSelected:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x3

    .line 129
    div-int/lit8 v0, v0, 0x2

    sput v0, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    const v0, 0x3f666666    # 0.9f

    .line 149
    sput v0, Lcom/hozon/widget/HorizontalPicker;->TOP_AND_BOTTOM_FADING_EDGE_STRENGTH:F

    const/16 v0, 0x3c

    new-array v0, v0, [C

    .line 2117
    fill-array-data v0, :array_0

    sput-object v0, Lcom/hozon/widget/HorizontalPicker;->DIGIT_CHARACTERS:[C

    return-void

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x660s
        0x661s
        0x662s
        0x663s
        0x664s
        0x665s
        0x666s
        0x667s
        0x668s
        0x669s
        0x6f0s
        0x6f1s
        0x6f2s
        0x6f3s
        0x6f4s
        0x6f5s
        0x6f6s
        0x6f7s
        0x6f8s
        0x6f9s
        0x966s
        0x967s
        0x968s
        0x969s
        0x96as
        0x96bs
        0x96cs
        0x96ds
        0x96es
        0x96fs
        0x9e6s
        0x9e7s
        0x9e8s
        0x9e9s
        0x9eas
        0x9ebs
        0x9ecs
        0x9eds
        0x9ees
        0x9efs
        0xce6s
        0xce7s
        0xce8s
        0xce9s
        0xceas
        0xcebs
        0xcecs
        0xceds
        0xcees
        0xcefs
    .end array-data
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

    .line 553
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/HorizontalPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 563
    sget v0, Lcom/hozon/R$attr;->numberPickerStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/HorizontalPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 576
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/HorizontalPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 11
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

    .line 593
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 v0, 0x1

    .line 169
    iput-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheelPreferred:Z

    const/4 v1, 0x0

    .line 170
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker;->textColorNormal:I

    .line 171
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker;->textColorSelected:I

    .line 172
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker;->drawableColorNormal:I

    .line 173
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker;->drawableColorSelected:I

    .line 178
    iput-boolean v1, p0, Lcom/hozon/widget/HorizontalPicker;->hideDrawable:Z

    const-wide/16 v2, 0x12c

    .line 283
    iput-wide v2, p0, Lcom/hozon/widget/HorizontalPicker;->mLongPressUpdateInterval:J

    .line 288
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndexToStringCache:Landroid/util/SparseArray;

    .line 294
    sget v2, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_WHEEL_ITEM_COUNT:I

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndices:[I

    const/high16 v2, -0x80000000

    .line 309
    iput v2, p0, Lcom/hozon/widget/HorizontalPicker;->mInitialScrollOffset:I

    .line 412
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker;->mScrollState:I

    const/4 v2, -0x1

    .line 463
    iput v2, p0, Lcom/hozon/widget/HorizontalPicker;->mLastHandledDownDpadKeyCode:I

    .line 596
    sget-object v3, Lcom/hozon/R$styleable;->NumberPicker:[I

    invoke-virtual {p1, p2, v3, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v3

    .line 597
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-lt v4, v5, :cond_0

    .line 598
    sget-object v6, Lcom/hozon/R$styleable;->NumberPicker:[I

    move-object v4, p0

    move-object v5, p1

    move-object v7, p2

    move-object v8, v3

    move v9, p3

    move v10, p4

    invoke-virtual/range {v4 .. v10}, Landroid/widget/LinearLayout;->saveAttributeDataForStyleable(Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;II)V

    .line 600
    :cond_0
    iput-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    .line 601
    sget p2, Lcom/hozon/R$styleable;->NumberPicker_hideWheelUntilFocused:I

    invoke-virtual {v3, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozon/widget/HorizontalPicker;->mHideWheelUntilFocused:Z

    .line 602
    sget p2, Lcom/hozon/R$styleable;->NumberPicker_text:I

    invoke-virtual {v3, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mText:Ljava/lang/String;

    .line 603
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$dimen;->caption_small:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mTextContentSize:I

    .line 604
    sget p2, Lcom/hozon/R$styleable;->NumberPicker_selectionDivider:I

    invoke-virtual {v3, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 606
    invoke-virtual {p2, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 607
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLayoutDirection()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setLayoutDirection(I)Z

    .line 608
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 609
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getDrawableState()[I

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 612
    :cond_1
    iput-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    .line 613
    sget p2, Lcom/hozon/widget/HorizontalPicker;->UNSCALED_DEFAULT_SELECTION_DIVIDER_HEIGHT:I

    int-to-float p2, p2

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    invoke-static {v0, p2, p3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    float-to-int p2, p2

    .line 614
    sget p3, Lcom/hozon/R$styleable;->NumberPicker_selectionDividerHeight:I

    invoke-virtual {v3, p3, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectionDividerHeight:I

    .line 615
    sget p2, Lcom/hozon/widget/HorizontalPicker;->UNSCALED_DEFAULT_SELECTION_DIVIDERS_DISTANCE:I

    int-to-float p2, p2

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    invoke-static {v0, p2, p3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    float-to-int p2, p2

    .line 616
    sget p3, Lcom/hozon/R$styleable;->NumberPicker_selectionDividersDistance:I

    invoke-virtual {v3, p3, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectionDividersDistance:I

    .line 617
    sget p2, Lcom/hozon/R$styleable;->NumberPicker_internalMinHeight:I

    invoke-virtual {v3, p2, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mMinHeight:I

    .line 618
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$dimen;->dp_2:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->NUMBER_CONTENT_DISTANCE:I

    .line 619
    sget p2, Lcom/hozon/R$styleable;->NumberPicker_internalMaxHeight:I

    invoke-virtual {v3, p2, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxHeight:I

    .line 620
    iget p3, p0, Lcom/hozon/widget/HorizontalPicker;->mMinHeight:I

    if-eq p3, v2, :cond_3

    if-eq p2, v2, :cond_3

    if-gt p3, p2, :cond_2

    goto :goto_0

    .line 621
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "minHeight > maxHeight"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 623
    :cond_3
    :goto_0
    sget p2, Lcom/hozon/R$styleable;->NumberPicker_internalMinWidth:I

    invoke-virtual {v3, p2, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mMinWidth:I

    .line 625
    sget p2, Lcom/hozon/R$styleable;->NumberPicker_internalMaxWidth:I

    invoke-virtual {v3, p2, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxWidth:I

    .line 626
    iget p3, p0, Lcom/hozon/widget/HorizontalPicker;->mMinWidth:I

    if-eq p3, v2, :cond_5

    if-eq p2, v2, :cond_5

    if-gt p3, p2, :cond_4

    goto :goto_1

    .line 627
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "minWidth > maxWidth"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 629
    :cond_5
    :goto_1
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->textColorNormal:I

    .line 630
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->textColorSelected:I

    .line 631
    sget p2, Lcom/hozon/R$color;->neutral_color_icon_secondary:I

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->drawableColorNormal:I

    .line 632
    sget p2, Lcom/hozon/R$color;->neutral_color_icon_primary:I

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->drawableColorSelected:I

    .line 633
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/hozon/R$drawable;->ic_fan:I

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayDrawable:Landroid/graphics/drawable/Drawable;

    .line 634
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$dimen;->dp_14:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectedIconSize:I

    .line 635
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$dimen;->dp_10:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mUnSelectedIconSize:I

    .line 636
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$dimen;->dp_2:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mIconTextDistance:I

    .line 637
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxWidth:I

    if-ne p2, v2, :cond_6

    move p2, v0

    goto :goto_2

    :cond_6
    move p2, v1

    :goto_2
    iput-boolean p2, p0, Lcom/hozon/widget/HorizontalPicker;->mComputeMaxWidth:Z

    .line 638
    new-instance p2, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;

    invoke-direct {p2, p0}, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;-><init>(Lcom/hozon/widget/HorizontalPicker;)V

    iput-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mPressedStateHelper:Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;

    .line 639
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setWillNotDraw(Z)V

    .line 640
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "layout_inflater"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    .line 641
    sget p3, Lcom/hozon/R$layout;->number_picker:I

    invoke-virtual {p2, p3, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 642
    new-instance p2, Lcom/hozon/widget/HorizontalPicker$1;

    invoke-direct {p2, p0}, Lcom/hozon/widget/HorizontalPicker$1;-><init>(Lcom/hozon/widget/HorizontalPicker;)V

    .line 654
    new-instance p3, Lcom/hozon/widget/HorizontalPicker$2;

    invoke-direct {p3, p0}, Lcom/hozon/widget/HorizontalPicker$2;-><init>(Lcom/hozon/widget/HorizontalPicker;)V

    .line 668
    iget-boolean p4, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    const/4 v2, 0x0

    if-nez p4, :cond_7

    .line 669
    sget p4, Lcom/hozon/R$id;->increment:I

    invoke-virtual {p0, p4}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/ImageButton;

    iput-object p4, p0, Lcom/hozon/widget/HorizontalPicker;->mIncrementButton:Landroid/widget/ImageButton;

    .line 670
    invoke-virtual {p4, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 671
    iget-object p4, p0, Lcom/hozon/widget/HorizontalPicker;->mIncrementButton:Landroid/widget/ImageButton;

    invoke-virtual {p4, p3}, Landroid/widget/ImageButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_3

    .line 673
    :cond_7
    iput-object v2, p0, Lcom/hozon/widget/HorizontalPicker;->mIncrementButton:Landroid/widget/ImageButton;

    .line 677
    :goto_3
    iget-boolean p4, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez p4, :cond_8

    .line 678
    sget p4, Lcom/hozon/R$id;->decrement:I

    invoke-virtual {p0, p4}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/ImageButton;

    iput-object p4, p0, Lcom/hozon/widget/HorizontalPicker;->mDecrementButton:Landroid/widget/ImageButton;

    .line 679
    invoke-virtual {p4, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 680
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mDecrementButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_4

    .line 682
    :cond_8
    iput-object v2, p0, Lcom/hozon/widget/HorizontalPicker;->mDecrementButton:Landroid/widget/ImageButton;

    :goto_4
    const/high16 p2, 0x60000

    .line 684
    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 686
    sget p2, Lcom/hozon/R$id;->numberpicker_input:I

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    .line 687
    new-instance p3, Lcom/hozon/widget/HorizontalPicker$3;

    invoke-direct {p3, p0}, Lcom/hozon/widget/HorizontalPicker$3;-><init>(Lcom/hozon/widget/HorizontalPicker;)V

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 697
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    new-array p3, v0, [Landroid/text/InputFilter;

    new-instance p4, Lcom/hozon/widget/HorizontalPicker$InputTextFilter;

    invoke-direct {p4, p0}, Lcom/hozon/widget/HorizontalPicker$InputTextFilter;-><init>(Lcom/hozon/widget/HorizontalPicker;)V

    aput-object p4, p3, v1

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 699
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    const/4 p3, 0x2

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setRawInputType(I)V

    .line 700
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    const/4 p3, 0x6

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 702
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 703
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mTouchSlop:I

    .line 704
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HorizontalPicker;->mMinimumFlingVelocity:I

    .line 705
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3fcccccd    # 1.6f

    div-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mMaximumFlingVelocity:I

    .line 706
    sget p1, Lcom/hozon/R$styleable;->NumberPicker_textSizeNormal:I

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$dimen;->body_medium:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    invoke-virtual {v3, p1, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    if-nez p1, :cond_9

    .line 708
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getTextSize()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mTextSize:I

    goto :goto_5

    .line 710
    :cond_9
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mTextSize:I

    .line 712
    :goto_5
    sget p1, Lcom/hozon/R$styleable;->NumberPicker_textSizeSelected:I

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$dimen;->headline_large:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    invoke-virtual {v3, p1, p2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mTextSelectedSize:I

    .line 713
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    .line 715
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    .line 716
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 717
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 718
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker;->mTextSize:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 719
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 720
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 721
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    .line 724
    new-instance p1, Landroid/widget/Scroller;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2, v2, v0}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;Z)V

    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    .line 725
    new-instance p1, Landroid/widget/Scroller;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    new-instance p3, Landroid/view/animation/DecelerateInterpolator;

    const/high16 p4, 0x40200000    # 2.5f

    invoke-direct {p3, p4}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-direct {p1, p2, p3}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mAdjustScroller:Landroid/widget/Scroller;

    .line 727
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateInputTextView()Z

    .line 730
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getImportantForAccessibility()I

    move-result p1

    if-nez p1, :cond_a

    .line 731
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setImportantForAccessibility(I)V

    .line 735
    :cond_a
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_b

    .line 736
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getFocusable()I

    move-result p1

    const/16 p2, 0x10

    if-ne p1, p2, :cond_b

    .line 737
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setFocusable(I)V

    .line 738
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    :cond_b
    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/HorizontalPicker;)V
    .locals 0

    .line 114
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->hideSoftInput()V

    return-void
.end method

.method static synthetic access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;
    .locals 0

    .line 114
    iget-object p0, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/hozon/widget/HorizontalPicker;)I
    .locals 0

    .line 114
    iget p0, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    return p0
.end method

.method static synthetic access$1100(Lcom/hozon/widget/HorizontalPicker;II)V
    .locals 0

    .line 114
    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/HorizontalPicker;->postSetSelectionCommand(II)V

    return-void
.end method

.method static synthetic access$1200(Lcom/hozon/widget/HorizontalPicker;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Lcom/hozon/widget/HorizontalPicker;->mIncrementVirtualButtonPressed:Z

    return p0
.end method

.method static synthetic access$1202(Lcom/hozon/widget/HorizontalPicker;Z)Z
    .locals 0

    .line 114
    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker;->mIncrementVirtualButtonPressed:Z

    return p1
.end method

.method static synthetic access$1280(Lcom/hozon/widget/HorizontalPicker;I)Z
    .locals 1

    .line 114
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mIncrementVirtualButtonPressed:Z

    xor-int/2addr p1, v0

    int-to-byte p1, p1

    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker;->mIncrementVirtualButtonPressed:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/hozon/widget/HorizontalPicker;)I
    .locals 0

    .line 114
    iget p0, p0, Lcom/hozon/widget/HorizontalPicker;->mBottomSelectionDividerBottom:I

    return p0
.end method

.method static synthetic access$1400(Lcom/hozon/widget/HorizontalPicker;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Lcom/hozon/widget/HorizontalPicker;->mDecrementVirtualButtonPressed:Z

    return p0
.end method

.method static synthetic access$1402(Lcom/hozon/widget/HorizontalPicker;Z)Z
    .locals 0

    .line 114
    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker;->mDecrementVirtualButtonPressed:Z

    return p1
.end method

.method static synthetic access$1480(Lcom/hozon/widget/HorizontalPicker;I)Z
    .locals 1

    .line 114
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mDecrementVirtualButtonPressed:Z

    xor-int/2addr p1, v0

    int-to-byte p1, p1

    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker;->mDecrementVirtualButtonPressed:Z

    return p1
.end method

.method static synthetic access$1500(Lcom/hozon/widget/HorizontalPicker;)I
    .locals 0

    .line 114
    iget p0, p0, Lcom/hozon/widget/HorizontalPicker;->mTopSelectionDividerTop:I

    return p0
.end method

.method static synthetic access$1600(Lcom/hozon/widget/HorizontalPicker;Landroid/view/MotionEvent;)V
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->actionUpOrCancel(Landroid/view/MotionEvent;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/hozon/widget/HorizontalPicker;)J
    .locals 2

    .line 114
    iget-wide v0, p0, Lcom/hozon/widget/HorizontalPicker;->mLongPressUpdateInterval:J

    return-wide v0
.end method

.method static synthetic access$1800(Lcom/hozon/widget/HorizontalPicker;)I
    .locals 0

    .line 114
    iget p0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectionDividerHeight:I

    return p0
.end method

.method static synthetic access$1900(Lcom/hozon/widget/HorizontalPicker;)I
    .locals 0

    .line 114
    iget p0, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    return p0
.end method

.method static synthetic access$200(Lcom/hozon/widget/HorizontalPicker;Z)V
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->changeValueByOne(Z)V

    return-void
.end method

.method static synthetic access$2000(Lcom/hozon/widget/HorizontalPicker;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    return p0
.end method

.method static synthetic access$2100(Lcom/hozon/widget/HorizontalPicker;I)I
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->getWrappedSelectorIndex(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$2200(Lcom/hozon/widget/HorizontalPicker;)I
    .locals 0

    .line 114
    iget p0, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    return p0
.end method

.method static synthetic access$2300(Lcom/hozon/widget/HorizontalPicker;I)Ljava/lang/String;
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->formatNumber(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozon/widget/HorizontalPicker;ZJ)V
    .locals 0

    .line 114
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/HorizontalPicker;->postChangeCurrentByOneFromLongPress(ZJ)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozon/widget/HorizontalPicker;Landroid/view/View;)V
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->validateInputTextView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$600()[C
    .locals 1

    .line 114
    sget-object v0, Lcom/hozon/widget/HorizontalPicker;->DIGIT_CHARACTERS:[C

    return-object v0
.end method

.method static synthetic access$700(Lcom/hozon/widget/HorizontalPicker;)Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;
    .locals 0

    .line 114
    iget-object p0, p0, Lcom/hozon/widget/HorizontalPicker;->mSetSelectionCommand:Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;

    return-object p0
.end method

.method static synthetic access$800(Lcom/hozon/widget/HorizontalPicker;)[Ljava/lang/String;
    .locals 0

    .line 114
    iget-object p0, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayedValues:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozon/widget/HorizontalPicker;Ljava/lang/String;)I
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->getSelectedPos(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private actionUpOrCancel(Landroid/view/MotionEvent;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 932
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->removeBeginSoftInputCommand()V

    .line 933
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->removeChangeCurrentByOneFromLongPress()V

    .line 934
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mPressedStateHelper:Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;

    invoke-virtual {v0}, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->cancel()V

    .line 935
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 936
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMaximumFlingVelocity:I

    int-to-float v1, v1

    const/16 v2, 0x3e8

    invoke-virtual {v0, v2, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 937
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    float-to-int v0, v0

    .line 938
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mMinimumFlingVelocity:I

    const/4 v3, 0x2

    if-le v1, v2, :cond_0

    .line 939
    invoke-direct {p0, v0}, Lcom/hozon/widget/HorizontalPicker;->fling(I)V

    .line 940
    invoke-direct {p0, v3}, Lcom/hozon/widget/HorizontalPicker;->onScrollStateChange(I)V

    goto :goto_1

    .line 942
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    int-to-float v1, v0

    .line 943
    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mLastDowneventX:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-int v1, v1

    .line 944
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/hozon/widget/HorizontalPicker;->mLastDownEventTime:J

    sub-long/2addr v4, v6

    .line 945
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mTouchSlop:I

    const/4 v2, 0x0

    if-gt v1, p1, :cond_3

    invoke-static {}, Landroid/view/ViewConfiguration;->getTapTimeout()I

    move-result p1

    add-int/lit8 p1, p1, 0x32

    int-to-long v6, p1

    cmp-long p1, v4, v6

    if-gez p1, :cond_3

    .line 946
    iget-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker;->mPerformClickOnTap:Z

    if-eqz p1, :cond_1

    .line 947
    iput-boolean v2, p0, Lcom/hozon/widget/HorizontalPicker;->mPerformClickOnTap:Z

    .line 948
    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalPicker;->performClick()Z

    goto :goto_0

    .line 950
    :cond_1
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    div-int/2addr v0, p1

    sget p1, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    sub-int/2addr v0, p1

    if-lez v0, :cond_2

    const/4 p1, 0x1

    .line 952
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->changeValueByOne(Z)V

    .line 953
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mPressedStateHelper:Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->buttonTapped(I)V

    goto :goto_0

    :cond_2
    if-gez v0, :cond_4

    .line 955
    invoke-direct {p0, v2}, Lcom/hozon/widget/HorizontalPicker;->changeValueByOne(Z)V

    .line 956
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mPressedStateHelper:Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;

    invoke-virtual {p1, v3}, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->buttonTapped(I)V

    goto :goto_0

    .line 960
    :cond_3
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->ensureScrollWheelAdjusted()Z

    .line 962
    :cond_4
    :goto_0
    invoke-direct {p0, v2}, Lcom/hozon/widget/HorizontalPicker;->onScrollStateChange(I)V

    .line 964
    :goto_1
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    const/4 p1, 0x0

    .line 965
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    return-void
.end method

.method private changeValueByOne(Z)V
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "increment"
        }
    .end annotation

    .line 1816
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-eqz v0, :cond_2

    .line 1817
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->hideSoftInput()V

    .line 1818
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-direct {p0, v0}, Lcom/hozon/widget/HorizontalPicker;->moveToFinalScrollerPosition(Landroid/widget/Scroller;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1819
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mAdjustScroller:Landroid/widget/Scroller;

    invoke-direct {p0, v0}, Lcom/hozon/widget/HorizontalPicker;->moveToFinalScrollerPosition(Landroid/widget/Scroller;)Z

    :cond_0
    const/4 v0, 0x0

    .line 1821
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mPreviousScrollerY:I

    if-eqz p1, :cond_1

    .line 1823
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    neg-int v4, p1

    const/4 v5, 0x0

    const/16 v6, 0x12c

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    .line 1825
    :cond_1
    iget-object v7, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    const/4 v8, 0x0

    const/4 v9, 0x0

    iget v10, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    const/4 v11, 0x0

    const/16 v12, 0x12c

    invoke-virtual/range {v7 .. v12}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 1827
    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    goto :goto_1

    :cond_2
    const/4 v0, 0x1

    if-eqz p1, :cond_3

    .line 1830
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    add-int/2addr p1, v0

    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/HorizontalPicker;->setValueInternal(IZ)V

    goto :goto_1

    .line 1832
    :cond_3
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    sub-int/2addr p1, v0

    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/HorizontalPicker;->setValueInternal(IZ)V

    :goto_1
    return-void
.end method

.method private decrementSelectorIndices([I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectorIndices"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1935
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->playSoundEffect(I)V

    .line 1936
    array-length v1, p1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    if-lez v1, :cond_0

    add-int/lit8 v3, v1, -0x1

    .line 1937
    aget v3, p1, v3

    aput v3, p1, v1

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 1939
    :cond_0
    aget v1, p1, v2

    sub-int/2addr v1, v2

    .line 1940
    iget-boolean v2, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    if-ge v1, v2, :cond_1

    .line 1941
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    .line 1943
    :cond_1
    aput v1, p1, v0

    .line 1944
    invoke-direct {p0, v1}, Lcom/hozon/widget/HorizontalPicker;->ensureCachedScrollSelectorValue(I)V

    return-void
.end method

.method private ensureCachedScrollSelectorValue(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectorIndex"
        }
    .end annotation

    .line 1952
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndexToStringCache:Landroid/util/SparseArray;

    .line 1953
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    return-void

    .line 1957
    :cond_0
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    if-lt p1, v1, :cond_3

    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    if-le p1, v2, :cond_1

    goto :goto_0

    .line 1960
    :cond_1
    iget-object v2, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayedValues:[Ljava/lang/String;

    if-eqz v2, :cond_2

    sub-int v1, p1, v1

    .line 1962
    aget-object v1, v2, v1

    goto :goto_1

    .line 1964
    :cond_2
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->formatNumber(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_3
    :goto_0
    const-string v1, ""

    .line 1967
    :goto_1
    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private ensureScrollWheelAdjusted()Z
    .locals 7

    .line 2208
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mInitialScrollOffset:I

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 2210
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker;->mPreviousScrollerY:I

    .line 2211
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    div-int/lit8 v3, v2, 0x2

    if-le v1, v3, :cond_1

    if-lez v0, :cond_0

    neg-int v2, v2

    :cond_0
    add-int/2addr v0, v2

    :cond_1
    move v4, v0

    .line 2214
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mAdjustScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x320

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 2215
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    const/4 v0, 0x1

    return v0

    :cond_2
    return v1
.end method

.method private fling(I)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "velocityY"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1890
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mPreviousScrollerY:I

    if-lez p1, :cond_0

    .line 1893
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v7, 0x7fffffff

    const/4 v8, 0x0

    const/4 v9, 0x0

    move v4, p1

    invoke-virtual/range {v1 .. v9}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    goto :goto_0

    .line 1895
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    const v2, 0x7fffffff

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v7, 0x7fffffff

    const/4 v8, 0x0

    const/4 v9, 0x0

    move v4, p1

    invoke-virtual/range {v1 .. v9}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 1898
    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method private formatNumber(I)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 1971
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mFormatter:Lcom/hozon/widget/HorizontalPicker$Formatter;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/hozon/widget/HorizontalPicker$Formatter;->format(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->formatNumberWithLocale(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private static formatNumberWithLocale(I)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 2817
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string p0, "%d"

    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getSelectedPos(Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 2074
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayedValues:[Ljava/lang/String;

    if-nez v0, :cond_0

    .line 2076
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :cond_0
    const/4 v0, 0x0

    .line 2081
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayedValues:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 2083
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 2084
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayedValues:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2085
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    add-int/2addr p1, v0

    return p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2094
    :cond_2
    :try_start_1
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    return p1

    .line 2100
    :catch_0
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    return p1
.end method

.method private getWrappedSelectorIndex(I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectorIndex"
        }
    .end annotation

    .line 1905
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    if-le p1, v0, :cond_0

    .line 1906
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    sub-int/2addr p1, v0

    sub-int/2addr v0, v1

    rem-int/2addr p1, v0

    add-int/2addr v1, p1

    add-int/lit8 v1, v1, -0x1

    return v1

    .line 1907
    :cond_0
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    if-ge p1, v1, :cond_1

    sub-int p1, v1, p1

    sub-int v1, v0, v1

    .line 1908
    rem-int/2addr p1, v1

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x1

    return v0

    :cond_1
    return p1
.end method

.method private hideSoftInput()V
    .locals 3

    .line 1326
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    .line 1327
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1328
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1330
    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-eqz v0, :cond_1

    .line 1331
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private incrementSelectorIndices([I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectorIndices"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1918
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->playSoundEffect(I)V

    .line 1919
    :goto_0
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 1920
    aget v2, p1, v1

    aput v2, p1, v0

    move v0, v1

    goto :goto_0

    .line 1922
    :cond_0
    array-length v0, p1

    add-int/lit8 v0, v0, -0x2

    aget v0, p1, v0

    add-int/lit8 v0, v0, 0x1

    .line 1923
    iget-boolean v1, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    if-le v0, v1, :cond_1

    .line 1924
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    .line 1926
    :cond_1
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    aput v0, p1, v1

    .line 1927
    invoke-direct {p0, v0}, Lcom/hozon/widget/HorizontalPicker;->ensureCachedScrollSelectorValue(I)V

    return-void
.end method

.method private initializeFadingEdges()V
    .locals 2

    const/4 v0, 0x1

    .line 1854
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setHorizontalFadingEdgeEnabled(Z)V

    .line 1855
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mTextSize:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setFadingEdgeLength(I)V

    return-void
.end method

.method private initializeSelectorWheel()V
    .locals 4

    .line 1838
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->initializeSelectorWheelIndices()V

    .line 1839
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndices:[I

    .line 1840
    array-length v1, v0

    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mTextSize:I

    mul-int/2addr v1, v2

    .line 1841
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr v2, v1

    int-to-float v1, v2

    .line 1842
    array-length v0, v0

    int-to-float v0, v0

    div-float/2addr v1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr v1, v0

    float-to-int v0, v1

    .line 1843
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorTextGapHeight:I

    .line 1844
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mTextSize:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    .line 1847
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getBaseline()I

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getTop()I

    .line 1848
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mInitialScrollOffset:I

    .line 1849
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    .line 1850
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateInputTextView()Z

    return-void
.end method

.method private initializeSelectorWheelIndices()V
    .locals 5

    .line 1764
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndexToStringCache:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 1765
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndices:[I

    .line 1766
    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalPicker;->getValue()I

    move-result v1

    const/4 v2, 0x0

    .line 1767
    :goto_0
    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndices:[I

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 1768
    sget v3, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    sub-int v3, v2, v3

    add-int/2addr v3, v1

    .line 1769
    iget-boolean v4, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    if-eqz v4, :cond_0

    .line 1770
    invoke-direct {p0, v3}, Lcom/hozon/widget/HorizontalPicker;->getWrappedSelectorIndex(I)I

    move-result v3

    .line 1772
    :cond_0
    aput v3, v0, v2

    .line 1773
    aget v3, v0, v2

    invoke-direct {p0, v3}, Lcom/hozon/widget/HorizontalPicker;->ensureCachedScrollSelectorValue(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private makeMeasureSpec(II)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "measureSpec",
            "maxSize"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    return p1

    .line 1725
    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 1726
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, -0x80000000

    const/high16 v3, 0x40000000    # 2.0f

    if-eq v1, v2, :cond_3

    if-eqz v1, :cond_2

    if-ne v1, v3, :cond_1

    return p1

    .line 1735
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown measure mode: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1733
    :cond_2
    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    return p1

    .line 1731
    :cond_3
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    return p1
.end method

.method private moveToFinalScrollerPosition(Landroid/widget/Scroller;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scroller"
        }
    .end annotation

    const/4 v0, 0x1

    .line 912
    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 913
    invoke-virtual {p1}, Landroid/widget/Scroller;->getFinalX()I

    move-result v1

    invoke-virtual {p1}, Landroid/widget/Scroller;->getCurrX()I

    move-result p1

    sub-int/2addr v1, p1

    .line 914
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    add-int/2addr p1, v1

    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    rem-int/2addr p1, v2

    .line 915
    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mInitialScrollOffset:I

    sub-int/2addr v2, p1

    const/4 p1, 0x0

    if-eqz v2, :cond_2

    .line 917
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    iget v4, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    div-int/lit8 v5, v4, 0x2

    if-le v3, v5, :cond_1

    if-lez v2, :cond_0

    sub-int/2addr v2, v4

    goto :goto_0

    :cond_0
    add-int/2addr v2, v4

    :cond_1
    :goto_0
    add-int/2addr v1, v2

    .line 925
    invoke-virtual {p0, v1, p1}, Lcom/hozon/widget/HorizontalPicker;->scrollBy(II)V

    return v0

    :cond_2
    return p1
.end method

.method private notifyChange(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "previous",
            "current"
        }
    .end annotation

    .line 2003
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mOnValueChangeListener:Lcom/hozon/widget/HorizontalPicker$OnValueChangeListener;

    if-eqz p2, :cond_0

    .line 2004
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    invoke-interface {p2, p0, p1, v0}, Lcom/hozon/widget/HorizontalPicker$OnValueChangeListener;->onValueChange(Lcom/hozon/widget/HorizontalPicker;II)V

    :cond_0
    return-void
.end method

.method private onScrollStateChange(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scrollState"
        }
    .end annotation

    .line 1877
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mScrollState:I

    if-ne v0, p1, :cond_0

    return-void

    .line 1880
    :cond_0
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mScrollState:I

    .line 1881
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mOnScrollListener:Lcom/hozon/widget/HorizontalPicker$OnScrollListener;

    if-eqz v0, :cond_1

    .line 1882
    invoke-interface {v0, p0, p1}, Lcom/hozon/widget/HorizontalPicker$OnScrollListener;->onScrollStateChange(Lcom/hozon/widget/HorizontalPicker;I)V

    :cond_1
    return-void
.end method

.method private onScrollerFinished(Landroid/widget/Scroller;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scroller"
        }
    .end annotation

    .line 1862
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    if-ne p1, v0, :cond_0

    .line 1863
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->ensureScrollWheelAdjusted()Z

    .line 1864
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateInputTextView()Z

    const/4 p1, 0x0

    .line 1865
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->onScrollStateChange(I)V

    goto :goto_0

    .line 1867
    :cond_0
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mScrollState:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    .line 1868
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateInputTextView()Z

    :cond_1
    :goto_0
    return-void
.end method

.method private postBeginSoftInputOnLongPressCommand()V
    .locals 3

    .line 2037
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;

    if-nez v0, :cond_0

    .line 2038
    new-instance v0, Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;

    invoke-direct {v0, p0}, Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;-><init>(Lcom/hozon/widget/HorizontalPicker;)V

    iput-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;

    goto :goto_0

    .line 2040
    :cond_0
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2042
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private postChangeCurrentByOneFromLongPress(ZJ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "increment",
            "delayMillis"
        }
    .end annotation

    .line 2014
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;

    if-nez v0, :cond_0

    .line 2015
    new-instance v0, Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;

    invoke-direct {v0, p0}, Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;-><init>(Lcom/hozon/widget/HorizontalPicker;)V

    iput-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;

    goto :goto_0

    .line 2017
    :cond_0
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2019
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;

    invoke-static {v0, p1}, Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;->access$500(Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;Z)V

    .line 2020
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;

    invoke-virtual {p0, p1, p2, p3}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private postResetDisplayCommand(Landroid/view/MotionEvent;J)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "event",
            "timeout"
        }
    .end annotation

    .line 2301
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mResetDisplayCommand:Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;

    if-nez v0, :cond_0

    .line 2302
    new-instance v0, Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;

    invoke-direct {v0, p0, p1}, Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;-><init>(Lcom/hozon/widget/HorizontalPicker;Landroid/view/MotionEvent;)V

    iput-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mResetDisplayCommand:Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;

    goto :goto_0

    .line 2304
    :cond_0
    invoke-virtual {v0, p1}, Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;->updateMotionEvent(Landroid/view/MotionEvent;)V

    .line 2305
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mResetDisplayCommand:Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2307
    :goto_0
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mResetDisplayCommand:Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;

    invoke-virtual {p0, p1, p2, p3}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private postSetSelectionCommand(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "selectionStart",
            "selectionEnd"
        }
    .end annotation

    .line 2108
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSetSelectionCommand:Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;

    if-nez v0, :cond_0

    .line 2109
    new-instance v0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;

    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-direct {v0, v1}, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;-><init>(Landroid/widget/EditText;)V

    iput-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSetSelectionCommand:Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;

    .line 2111
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSetSelectionCommand:Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;

    invoke-virtual {v0, p1, p2}, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->post(II)V

    return-void
.end method

.method private refreshResource()V
    .locals 3

    .line 846
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->textColorNormal:I

    .line 847
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->textColorSelected:I

    .line 848
    sget v0, Lcom/hozon/R$color;->neutral_color_icon_secondary:I

    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->drawableColorNormal:I

    .line 849
    sget v0, Lcom/hozon/R$color;->neutral_color_icon_primary:I

    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->drawableColorSelected:I

    .line 850
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 851
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method private removeAllCallbacks()V
    .locals 1

    .line 2058
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;

    if-eqz v0, :cond_0

    .line 2059
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2061
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSetSelectionCommand:Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;

    if-eqz v0, :cond_1

    .line 2062
    invoke-virtual {v0}, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->cancel()V

    .line 2064
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;

    if-eqz v0, :cond_2

    .line 2065
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2067
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mPressedStateHelper:Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;

    invoke-virtual {v0}, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->cancel()V

    return-void
.end method

.method private removeBeginSoftInputCommand()V
    .locals 1

    .line 2049
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;

    if-eqz v0, :cond_0

    .line 2050
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private removeChangeCurrentByOneFromLongPress()V
    .locals 1

    .line 2027
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;

    if-eqz v0, :cond_0

    .line 2028
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private resolveSizeAndStateRespectingMinSize(III)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "minSize",
            "measuredSize",
            "measureSpec"
        }
    .end annotation

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 1751
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 p2, 0x0

    .line 1752
    invoke-static {p1, p3, p2}, Landroid/widget/LinearLayout;->resolveSizeAndState(III)I

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method private setValueInternal(IZ)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "current",
            "notifyChange"
        }
    .end annotation

    .line 1784
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    if-ne v0, p1, :cond_0

    return-void

    .line 1788
    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    if-eqz v0, :cond_1

    .line 1789
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->getWrappedSelectorIndex(I)I

    move-result p1

    goto :goto_0

    .line 1791
    :cond_1
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1792
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1794
    :goto_0
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    .line 1795
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    .line 1797
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mScrollState:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    .line 1798
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateInputTextView()Z

    :cond_2
    if-eqz p2, :cond_3

    .line 1801
    invoke-direct {p0, v0, p1}, Lcom/hozon/widget/HorizontalPicker;->notifyChange(II)V

    .line 1803
    :cond_3
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->initializeSelectorWheelIndices()V

    .line 1804
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method private showSoftInput()V
    .locals 3

    .line 1312
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    .line 1314
    iget-boolean v1, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1315
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setVisibility(I)V

    .line 1317
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 1318
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_1
    return-void
.end method

.method private tryComputeMaxWidth()V
    .locals 5

    .line 1339
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mComputeMaxWidth:Z

    if-nez v0, :cond_0

    return-void

    .line 1343
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayedValues:[Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_4

    const/4 v0, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x9

    if-gt v2, v3, :cond_2

    .line 1346
    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/hozon/widget/HorizontalPicker;->formatNumberWithLocale(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    cmpl-float v4, v3, v0

    if-lez v4, :cond_1

    move v0, v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1352
    :cond_2
    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    :goto_1
    if-lez v2, :cond_3

    add-int/lit8 v1, v1, 0x1

    .line 1355
    div-int/lit8 v2, v2, 0xa

    goto :goto_1

    :cond_3
    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    goto :goto_3

    .line 1359
    :cond_4
    array-length v0, v0

    move v2, v1

    :goto_2
    if-ge v1, v0, :cond_6

    .line 1361
    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayedValues:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    int-to-float v4, v2

    cmpl-float v4, v3, v4

    if-lez v4, :cond_5

    float-to-int v2, v3

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    move v0, v2

    .line 1367
    :goto_3
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getPaddingRight()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 1368
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxWidth:I

    if-eq v1, v0, :cond_8

    .line 1369
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMinWidth:I

    if-le v0, v1, :cond_7

    .line 1370
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxWidth:I

    goto :goto_4

    .line 1372
    :cond_7
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxWidth:I

    .line 1374
    :goto_4
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    :cond_8
    return-void
.end method

.method private updateDrawableColorIfNecessary(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isSelected"
        }
    .end annotation

    .line 833
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    .line 834
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->drawableColorSelected:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->drawableColorNormal:I

    :goto_0
    invoke-static {v1, p1}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    .line 835
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayDrawable:Landroid/graphics/drawable/Drawable;

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    :cond_1
    return-void
.end method

.method private updateInputTextView()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private updateWrapSelectorWheel()V
    .locals 4

    .line 1420
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndices:[I

    array-length v1, v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-eqz v0, :cond_1

    .line 1421
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheelPreferred:Z

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    iput-boolean v2, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    return-void
.end method

.method private validateInputTextView(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 1975
    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1976
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1978
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateInputTextView()Z

    goto :goto_0

    .line 1981
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->getSelectedPos(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    .line 1982
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/HorizontalPicker;->setValueInternal(IZ)V

    :goto_0
    return-void
.end method


# virtual methods
.method public computeScroll()V
    .locals 4

    .line 1130
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    .line 1131
    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1132
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mAdjustScroller:Landroid/widget/Scroller;

    .line 1133
    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 1137
    :cond_0
    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    .line 1138
    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v1

    .line 1139
    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mPreviousScrollerY:I

    if-nez v2, :cond_1

    .line 1140
    invoke-virtual {v0}, Landroid/widget/Scroller;->getStartX()I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/HorizontalPicker;->mPreviousScrollerY:I

    .line 1142
    :cond_1
    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mPreviousScrollerY:I

    sub-int v2, v1, v2

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lcom/hozon/widget/HorizontalPicker;->scrollBy(II)V

    .line 1143
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker;->mPreviousScrollerY:I

    .line 1144
    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1145
    invoke-direct {p0, v0}, Lcom/hozon/widget/HorizontalPicker;->onScrollerFinished(Landroid/widget/Scroller;)V

    goto :goto_0

    .line 1147
    :cond_2
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    :goto_0
    return-void
.end method

.method protected computeVerticalScrollExtent()I
    .locals 1

    .line 1209
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    return v0
.end method

.method protected computeVerticalScrollOffset()I
    .locals 1

    .line 1199
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    return v0
.end method

.method protected computeVerticalScrollRange()I
    .locals 2

    .line 1204
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    mul-int/2addr v0, v1

    return v0
.end method

.method protected dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1122
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1123
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1073
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x13

    const/16 v2, 0x14

    if-eq v0, v1, :cond_1

    if-eq v0, v2, :cond_1

    const/16 v1, 0x17

    if-eq v0, v1, :cond_0

    const/16 v1, 0x42

    if-eq v0, v1, :cond_0

    const/16 v1, 0xa0

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1078
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->removeAllCallbacks()V

    goto :goto_0

    .line 1082
    :cond_1
    iget-boolean v1, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez v1, :cond_2

    goto :goto_0

    .line 1085
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_4

    if-eq v1, v3, :cond_3

    goto :goto_0

    .line 1098
    :cond_3
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mLastHandledDownDpadKeyCode:I

    if-ne v1, v0, :cond_6

    const/4 p1, -0x1

    .line 1099
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mLastHandledDownDpadKeyCode:I

    return v3

    .line 1087
    :cond_4
    iget-boolean v1, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    if-nez v1, :cond_7

    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalPicker;->getValue()I

    move-result v1

    if-ne v0, v2, :cond_5

    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalPicker;->getMaxValue()I

    move-result v4

    if-ge v1, v4, :cond_6

    goto :goto_1

    :cond_5
    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalPicker;->getMinValue()I

    move-result v4

    if-le v1, v4, :cond_6

    goto :goto_1

    .line 1105
    :cond_6
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 1088
    :cond_7
    :goto_1
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 1089
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mLastHandledDownDpadKeyCode:I

    .line 1090
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->removeAllCallbacks()V

    .line 1091
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-eqz p1, :cond_9

    if-ne v0, v2, :cond_8

    move p1, v3

    goto :goto_2

    :cond_8
    const/4 p1, 0x0

    .line 1092
    :goto_2
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->changeValueByOne(Z)V

    :cond_9
    return v3
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1061
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1065
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->removeAllCallbacks()V

    .line 1068
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1110
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1114
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->removeAllCallbacks()V

    .line 1117
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected drawableStateChanged()V
    .locals 2
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 1624
    invoke-super {p0}, Landroid/widget/LinearLayout;->drawableStateChanged()V

    .line 1625
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 1626
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getDrawableState()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1627
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public getAccessibilityNodeProvider()Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 1

    .line 1705
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1706
    invoke-super {p0}, Landroid/widget/LinearLayout;->getAccessibilityNodeProvider()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object v0

    return-object v0

    .line 1708
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mAccessibilityNodeProvider:Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;

    if-nez v0, :cond_1

    .line 1709
    new-instance v0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;

    invoke-direct {v0, p0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;-><init>(Lcom/hozon/widget/HorizontalPicker;)V

    iput-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mAccessibilityNodeProvider:Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;

    .line 1711
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mAccessibilityNodeProvider:Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;

    return-object v0
.end method

.method protected getBottomFadingEdgeStrength()F
    .locals 1

    .line 1612
    sget v0, Lcom/hozon/widget/HorizontalPicker;->TOP_AND_BOTTOM_FADING_EDGE_STRENGTH:F

    return v0
.end method

.method public getDisplayedValueForCurrentSelection()Ljava/lang/CharSequence;
    .locals 2

    .line 1581
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndexToStringCache:Landroid/util/SparseArray;

    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalPicker;->getValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getDisplayedValues()[Ljava/lang/String;
    .locals 1

    .line 1541
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayedValues:[Ljava/lang/String;

    return-object v0
.end method

.method public getMaxValue()I
    .locals 1

    .line 1504
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    return v0
.end method

.method public getMinValue()I
    .locals 1

    .line 1453
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    return v0
.end method

.method public getSelectionDividerHeight()I
    .locals 1
    .annotation build Landroidx/annotation/Px;
    .end annotation

    .line 1602
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectionDividerHeight:I

    return v0
.end method

.method public getSolidColor()I
    .locals 2

    .line 1214
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->color_transparent:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    return v0
.end method

.method protected getTopFadingEdgeStrength()F
    .locals 1

    .line 1607
    sget v0, Lcom/hozon/widget/HorizontalPicker;->TOP_AND_BOTTOM_FADING_EDGE_STRENGTH:F

    return v0
.end method

.method public getValue()I
    .locals 1

    .line 1444
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    return v0
.end method

.method public getWrapSelectorWheel()Z
    .locals 1

    .line 1386
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    return v0
.end method

.method public hideDisplayDrawable(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hide"
        }
    .end annotation

    .line 747
    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker;->hideDrawable:Z

    .line 748
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public jumpDrawablesToCurrentState()V
    .locals 1
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 1634
    invoke-super {p0}, Landroid/widget/LinearLayout;->jumpDrawablesToCurrentState()V

    .line 1635
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 1636
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    :cond_0
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 841
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 842
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->refreshResource()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 1617
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 1618
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->removeAllCallbacks()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 1642
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1643
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void

    .line 1646
    :cond_0
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    int-to-float v0, v0

    .line 1647
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getTop()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 1649
    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndices:[I

    const/4 v4, 0x0

    move v5, v4

    .line 1650
    :goto_0
    array-length v6, v3

    if-ge v5, v6, :cond_6

    .line 1651
    aget v6, v3, v5

    .line 1652
    iget-object v7, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndexToStringCache:Landroid/util/SparseArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1654
    sget v7, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    if-ne v5, v7, :cond_1

    .line 1655
    iget v7, p0, Lcom/hozon/widget/HorizontalPicker;->mTextSelectedSize:I

    int-to-float v7, v7

    .line 1656
    iget-object v8, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    iget v9, p0, Lcom/hozon/widget/HorizontalPicker;->textColorSelected:I

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v8, 0x1

    .line 1657
    invoke-direct {p0, v8}, Lcom/hozon/widget/HorizontalPicker;->updateDrawableColorIfNecessary(Z)V

    goto :goto_1

    .line 1659
    :cond_1
    iget v7, p0, Lcom/hozon/widget/HorizontalPicker;->mTextSize:I

    int-to-float v7, v7

    .line 1660
    iget-object v8, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    iget v9, p0, Lcom/hozon/widget/HorizontalPicker;->textColorNormal:I

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1661
    invoke-direct {p0, v4}, Lcom/hozon/widget/HorizontalPicker;->updateDrawableColorIfNecessary(Z)V

    .line 1663
    :goto_1
    iget-object v8, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1664
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 1665
    iget-object v7, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    .line 1666
    iget-boolean v8, p0, Lcom/hozon/widget/HorizontalPicker;->hideDrawable:Z

    const/high16 v9, 0x40400000    # 3.0f

    if-eqz v8, :cond_3

    .line 1667
    sget v7, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    if-ne v5, v7, :cond_2

    .line 1668
    iget-object v7, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->getTextSize()F

    move-result v7

    div-float/2addr v7, v9

    add-float/2addr v7, v1

    iget-object v8, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v0, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 1670
    :cond_2
    iget-object v7, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->getTextSize()F

    move-result v7

    div-float/2addr v7, v9

    add-float/2addr v7, v1

    iget-object v8, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v0, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 1673
    :cond_3
    sget v8, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    if-ne v5, v8, :cond_4

    .line 1674
    iget v8, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectedIconSize:I

    iget v10, p0, Lcom/hozon/widget/HorizontalPicker;->mIconTextDistance:I

    add-int/2addr v8, v10

    int-to-float v8, v8

    div-float/2addr v8, v2

    add-float/2addr v8, v0

    iget-object v10, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->getTextSize()F

    move-result v10

    div-float/2addr v10, v9

    add-float/2addr v10, v1

    iget-object v9, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v8, v10, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1675
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1676
    iget v6, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectedIconSize:I

    int-to-float v8, v6

    add-float/2addr v8, v7

    iget v7, p0, Lcom/hozon/widget/HorizontalPicker;->mIconTextDistance:I

    int-to-float v7, v7

    add-float/2addr v8, v7

    div-float/2addr v8, v2

    sub-float v7, v0, v8

    int-to-float v6, v6

    div-float/2addr v6, v2

    sub-float v6, v1, v6

    invoke-virtual {p1, v7, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1677
    iget-object v6, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayDrawable:Landroid/graphics/drawable/Drawable;

    iget v7, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectedIconSize:I

    invoke-virtual {v6, v4, v4, v7, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_2

    .line 1679
    :cond_4
    iget v8, p0, Lcom/hozon/widget/HorizontalPicker;->mUnSelectedIconSize:I

    iget v10, p0, Lcom/hozon/widget/HorizontalPicker;->mIconTextDistance:I

    add-int/2addr v8, v10

    int-to-float v8, v8

    div-float/2addr v8, v2

    add-float/2addr v8, v0

    iget-object v10, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->getTextSize()F

    move-result v10

    div-float/2addr v10, v9

    add-float/2addr v10, v1

    iget-object v9, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v8, v10, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1680
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1681
    iget v6, p0, Lcom/hozon/widget/HorizontalPicker;->mUnSelectedIconSize:I

    int-to-float v8, v6

    add-float/2addr v8, v7

    iget v7, p0, Lcom/hozon/widget/HorizontalPicker;->mIconTextDistance:I

    int-to-float v7, v7

    add-float/2addr v8, v7

    div-float/2addr v8, v2

    sub-float v7, v0, v8

    int-to-float v6, v6

    div-float/2addr v6, v2

    sub-float v6, v1, v6

    invoke-virtual {p1, v7, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1682
    iget-object v6, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayDrawable:Landroid/graphics/drawable/Drawable;

    iget v7, p0, Lcom/hozon/widget/HorizontalPicker;->mUnSelectedIconSize:I

    invoke-virtual {v6, v4, v4, v7, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1684
    :goto_2
    iget-object v6, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1685
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1689
    :cond_5
    :goto_3
    iget v6, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    int-to-float v6, v6

    add-float/2addr v0, v6

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method public onInitializeAccessibilityEventInternal(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1697
    const-class v0, Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 1698
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setScrollable(Z)V

    .line 1699
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    mul-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setScrollX(I)V

    .line 1700
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    mul-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollX(I)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 970
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 973
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 976
    :cond_1
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->removeAllCallbacks()V

    .line 977
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->hideSoftInput()V

    .line 978
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mLastDowneventX:F

    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mLastDownOrMoveeventX:F

    .line 979
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/hozon/widget/HorizontalPicker;->mLastDownEventTime:J

    .line 980
    iput-boolean v1, p0, Lcom/hozon/widget/HorizontalPicker;->mIgnoreMoveEvents:Z

    .line 981
    iput-boolean v1, p0, Lcom/hozon/widget/HorizontalPicker;->mPerformClickOnTap:Z

    .line 983
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mLastDowneventX:F

    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mTopSelectionDividerTop:I

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    const/4 v2, 0x1

    if-gez v0, :cond_2

    .line 984
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mScrollState:I

    if-nez p1, :cond_3

    .line 985
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mPressedStateHelper:Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->buttonPressDelayed(I)V

    goto :goto_0

    .line 987
    :cond_2
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mBottomSelectionDividerBottom:I

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3

    .line 988
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mScrollState:I

    if-nez p1, :cond_3

    .line 989
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mPressedStateHelper:Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;

    invoke-virtual {p1, v2}, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->buttonPressDelayed(I)V

    .line 993
    :cond_3
    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 994
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-nez p1, :cond_4

    .line 995
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-virtual {p1, v2}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 996
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mAdjustScroller:Landroid/widget/Scroller;

    invoke-virtual {p1, v2}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 997
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->onScrollerFinished(Landroid/widget/Scroller;)V

    .line 998
    invoke-direct {p0, v1}, Lcom/hozon/widget/HorizontalPicker;->onScrollStateChange(I)V

    goto :goto_1

    .line 999
    :cond_4
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mAdjustScroller:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-nez p1, :cond_5

    .line 1000
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-virtual {p1, v2}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 1001
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mAdjustScroller:Landroid/widget/Scroller;

    invoke-virtual {p1, v2}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 1002
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mAdjustScroller:Landroid/widget/Scroller;

    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->onScrollerFinished(Landroid/widget/Scroller;)V

    :cond_5
    :goto_1
    return v2

    :cond_6
    :goto_2
    return v1
.end method

.method protected onLayout(ZIIII)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "changed",
            "left",
            "top",
            "right",
            "bottom"
        }
    .end annotation

    .line 856
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 857
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    return-void

    .line 860
    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result p2

    .line 861
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p3

    .line 864
    iget-object p4, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {p4}, Landroid/widget/EditText;->getMeasuredWidth()I

    move-result p4

    .line 865
    iget-object p5, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {p5}, Landroid/widget/EditText;->getMeasuredHeight()I

    move-result p5

    sub-int/2addr p2, p4

    .line 866
    div-int/lit8 p2, p2, 0x2

    sub-int/2addr p3, p5

    .line 867
    div-int/lit8 p3, p3, 0x2

    add-int/2addr p4, p2

    add-int/2addr p5, p3

    .line 870
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/widget/EditText;->layout(IIII)V

    if-eqz p1, :cond_1

    .line 874
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->initializeSelectorWheel()V

    .line 875
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->initializeFadingEdges()V

    .line 876
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result p1

    iget p2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectionDividersDistance:I

    sub-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x2

    iget p3, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectionDividerHeight:I

    sub-int/2addr p1, p3

    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mTopSelectionDividerTop:I

    mul-int/lit8 p3, p3, 0x2

    add-int/2addr p1, p3

    add-int/2addr p1, p2

    .line 877
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mBottomSelectionDividerBottom:I

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "widthMeasureSpec",
            "heightMeasureSpec"
        }
    .end annotation

    .line 883
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 884
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void

    .line 887
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 888
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mAddSize:I

    goto :goto_0

    .line 890
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mTextContentSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 891
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker;->mText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->NUMBER_CONTENT_DISTANCE:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mAddSize:I

    .line 894
    :goto_0
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mAddSize:I

    add-int/2addr v0, p1

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxWidth:I

    invoke-direct {p0, v0, v1}, Lcom/hozon/widget/HorizontalPicker;->makeMeasureSpec(II)I

    move-result v0

    .line 895
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxHeight:I

    invoke-direct {p0, p2, v1}, Lcom/hozon/widget/HorizontalPicker;->makeMeasureSpec(II)I

    move-result v1

    .line 896
    invoke-super {p0, v0, v1}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 898
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMinWidth:I

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v1

    invoke-direct {p0, v0, v1, p1}, Lcom/hozon/widget/HorizontalPicker;->resolveSizeAndStateRespectingMinSize(III)I

    move-result p1

    .line 899
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMinHeight:I

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v1

    invoke-direct {p0, v0, v1, p2}, Lcom/hozon/widget/HorizontalPicker;->resolveSizeAndStateRespectingMinSize(III)I

    move-result p2

    .line 900
    invoke-virtual {p0, p1, p2}, Landroid/widget/LinearLayout;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1019
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    goto :goto_2

    .line 1022
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_1

    .line 1023
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 1025
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 1026
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_6

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_6

    goto :goto_1

    .line 1029
    :cond_2
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mIgnoreMoveEvents:Z

    if-eqz v0, :cond_3

    goto :goto_1

    .line 1032
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 1033
    iget v3, p0, Lcom/hozon/widget/HorizontalPicker;->mScrollState:I

    if-eq v3, v2, :cond_4

    .line 1034
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mLastDowneventX:F

    sub-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-int v1, v1

    .line 1035
    iget v3, p0, Lcom/hozon/widget/HorizontalPicker;->mTouchSlop:I

    if-le v1, v3, :cond_5

    .line 1036
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->removeAllCallbacks()V

    .line 1037
    invoke-direct {p0, v2}, Lcom/hozon/widget/HorizontalPicker;->onScrollStateChange(I)V

    goto :goto_0

    .line 1040
    :cond_4
    iget v3, p0, Lcom/hozon/widget/HorizontalPicker;->mLastDownOrMoveeventX:F

    sub-float v3, v0, v3

    float-to-int v3, v3

    .line 1041
    invoke-virtual {p0, v3, v1}, Lcom/hozon/widget/HorizontalPicker;->scrollBy(II)V

    .line 1042
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    .line 1044
    :cond_5
    :goto_0
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker;->mLastDownOrMoveeventX:F

    const-wide/16 v0, 0x7d0

    .line 1045
    invoke-direct {p0, p1, v0, v1}, Lcom/hozon/widget/HorizontalPicker;->postResetDisplayCommand(Landroid/view/MotionEvent;J)V

    goto :goto_1

    :cond_6
    const-string v0, "HorizontalPicker"

    const-string v1, "ACTION_UP or ACTION_CANCEL"

    .line 1050
    invoke-static {v0, v1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1051
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mResetDisplayCommand:Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1052
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker;->actionUpOrCancel(Landroid/view/MotionEvent;)V

    :goto_1
    return v2

    :cond_7
    :goto_2
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 1289
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1290
    invoke-super {p0}, Landroid/widget/LinearLayout;->performClick()Z

    move-result v0

    return v0

    .line 1291
    :cond_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->performClick()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1292
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->showSoftInput()V

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public performLongClick()Z
    .locals 2

    .line 1299
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1300
    invoke-super {p0}, Landroid/widget/LinearLayout;->performLongClick()Z

    move-result v0

    return v0

    .line 1301
    :cond_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->performLongClick()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 1302
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->showSoftInput()V

    .line 1303
    iput-boolean v1, p0, Lcom/hozon/widget/HorizontalPicker;->mIgnoreMoveEvents:Z

    :cond_1
    return v1
.end method

.method public scrollBy(II)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x",
            "y"
        }
    .end annotation

    .line 1165
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndices:[I

    .line 1166
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    .line 1167
    iget-boolean v1, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    if-nez v1, :cond_0

    if-lez p1, :cond_0

    sget v1, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget v1, p2, v1

    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    if-gt v1, v2, :cond_0

    .line 1168
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mInitialScrollOffset:I

    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    return-void

    .line 1171
    :cond_0
    iget-boolean v1, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    if-nez v1, :cond_1

    if-gez p1, :cond_1

    sget v1, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget v1, p2, v1

    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    if-lt v1, v2, :cond_1

    .line 1172
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mInitialScrollOffset:I

    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    return-void

    .line 1175
    :cond_1
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    add-int/2addr v1, p1

    iput v1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    .line 1176
    :cond_2
    :goto_0
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mInitialScrollOffset:I

    sub-int v1, p1, v1

    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorTextGapHeight:I

    const/4 v3, 0x1

    if-le v1, v2, :cond_3

    .line 1177
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    .line 1178
    invoke-direct {p0, p2}, Lcom/hozon/widget/HorizontalPicker;->decrementSelectorIndices([I)V

    .line 1179
    sget p1, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget p1, p2, p1

    invoke-direct {p0, p1, v3}, Lcom/hozon/widget/HorizontalPicker;->setValueInternal(IZ)V

    .line 1180
    iget-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    if-nez p1, :cond_2

    sget p1, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget p1, p2, p1

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    if-gt p1, v1, :cond_2

    .line 1181
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mInitialScrollOffset:I

    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    goto :goto_0

    .line 1184
    :cond_3
    :goto_1
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mInitialScrollOffset:I

    sub-int v1, p1, v1

    iget v2, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorTextGapHeight:I

    neg-int v2, v2

    if-ge v1, v2, :cond_4

    .line 1185
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorElementHeight:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    .line 1186
    invoke-direct {p0, p2}, Lcom/hozon/widget/HorizontalPicker;->incrementSelectorIndices([I)V

    .line 1187
    sget p1, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget p1, p2, p1

    invoke-direct {p0, p1, v3}, Lcom/hozon/widget/HorizontalPicker;->setValueInternal(IZ)V

    .line 1188
    iget-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheel:Z

    if-nez p1, :cond_3

    sget p1, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget p1, p2, p1

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    if-lt p1, v1, :cond_3

    .line 1189
    iget p1, p0, Lcom/hozon/widget/HorizontalPicker;->mInitialScrollOffset:I

    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mCurrentScrollOffset:I

    goto :goto_1

    :cond_4
    if-eq v0, p1, :cond_5

    const/4 p2, 0x0

    .line 1193
    invoke-virtual {p0, p1, p2, v0, p2}, Landroid/widget/LinearLayout;->onScrollChanged(IIII)V

    :cond_5
    return-void
.end method

.method public setDisplayDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "drawable"
        }
    .end annotation

    .line 755
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayDrawable:Landroid/graphics/drawable/Drawable;

    .line 756
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setDisplayedValues([Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "displayedValues"
        }
    .end annotation

    .line 1554
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayedValues:[Ljava/lang/String;

    if-ne v0, p1, :cond_0

    return-void

    .line 1557
    :cond_0
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mDisplayedValues:[Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 1560
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    const v0, 0x80001

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setRawInputType(I)V

    goto :goto_0

    .line 1562
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setRawInputType(I)V

    .line 1564
    :goto_0
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateInputTextView()Z

    .line 1565
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->initializeSelectorWheelIndices()V

    .line 1566
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->tryComputeMaxWidth()V

    return-void
.end method

.method public setDrawableColorNormal(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroidx/annotation/ColorRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "drawableColorNormal"
        }
    .end annotation

    .line 779
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->drawableColorNormal:I

    .line 780
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setDrawableColorSelected(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroidx/annotation/ColorRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "drawableColorSelected"
        }
    .end annotation

    .line 788
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->drawableColorSelected:I

    .line 789
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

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

    .line 1153
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 1154
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1155
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mIncrementButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 1157
    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_1

    .line 1158
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mDecrementButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 1160
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    return-void
.end method

.method public setFormatter(Lcom/hozon/widget/HorizontalPicker$Formatter;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "formatter"
        }
    .end annotation

    .line 1247
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker;->mFormatter:Lcom/hozon/widget/HorizontalPicker$Formatter;

    if-ne p1, v0, :cond_0

    return-void

    .line 1250
    :cond_0
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mFormatter:Lcom/hozon/widget/HorizontalPicker$Formatter;

    .line 1251
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->initializeSelectorWheelIndices()V

    .line 1252
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateInputTextView()Z

    return-void
.end method

.method public setIconTextDistance(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iconTextDistance"
        }
    .end annotation

    .line 828
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mIconTextDistance:I

    .line 829
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setItemCount(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemCount"
        }
    .end annotation

    .line 1485
    sput p1, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_WHEEL_ITEM_COUNT:I

    .line 1486
    div-int/lit8 v0, p1, 0x2

    sput v0, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    const/4 v0, 0x3

    if-ge p1, v0, :cond_0

    .line 1488
    sput v0, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_WHEEL_ITEM_COUNT:I

    const/4 p1, 0x1

    .line 1489
    sput p1, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    .line 1491
    :cond_0
    sget p1, Lcom/hozon/widget/HorizontalPicker;->SELECTOR_WHEEL_ITEM_COUNT:I

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectorIndices:[I

    .line 1493
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->initializeSelectorWheelIndices()V

    .line 1494
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 1495
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setMaxValue(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxValue"
        }
    .end annotation

    .line 1518
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-ltz p1, :cond_2

    .line 1524
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mMaxValue:I

    .line 1525
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    if-ge p1, v0, :cond_1

    .line 1526
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    .line 1528
    :cond_1
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateWrapSelectorWheel()V

    .line 1529
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->initializeSelectorWheelIndices()V

    .line 1530
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateInputTextView()Z

    .line 1531
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->tryComputeMaxWidth()V

    .line 1532
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void

    .line 1522
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "maxValue must be >= 0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setMinValue(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minValue"
        }
    .end annotation

    .line 1467
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-ltz p1, :cond_2

    .line 1473
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mMinValue:I

    .line 1474
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    if-le p1, v0, :cond_1

    .line 1475
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mValue:I

    .line 1477
    :cond_1
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateWrapSelectorWheel()V

    .line 1478
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->initializeSelectorWheelIndices()V

    .line 1479
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateInputTextView()Z

    .line 1480
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->tryComputeMaxWidth()V

    .line 1481
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void

    .line 1471
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "minValue must be >= 0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setNormalIconSize(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "normalIconSize"
        }
    .end annotation

    .line 812
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mUnSelectedIconSize:I

    .line 813
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setNormalTextSize(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "normalTextSize"
        }
    .end annotation

    .line 804
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mTextSize:I

    .line 805
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setOnLongPressUpdateInterval(J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "intervalMillis"
        }
    .end annotation

    .line 1435
    iput-wide p1, p0, Lcom/hozon/widget/HorizontalPicker;->mLongPressUpdateInterval:J

    return-void
.end method

.method public setOnScrollListener(Lcom/hozon/widget/HorizontalPicker$OnScrollListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onScrollListener"
        }
    .end annotation

    .line 1232
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mOnScrollListener:Lcom/hozon/widget/HorizontalPicker$OnScrollListener;

    return-void
.end method

.method public setOnValueChangedListener(Lcom/hozon/widget/HorizontalPicker$OnValueChangeListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onValueChangedListener"
        }
    .end annotation

    .line 1223
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker;->mOnValueChangeListener:Lcom/hozon/widget/HorizontalPicker$OnValueChangeListener;

    return-void
.end method

.method public setSelectedIconSize(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectedIconSize"
        }
    .end annotation

    .line 820
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectedIconSize:I

    .line 821
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setSelectedTextSize(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectedTextSize"
        }
    .end annotation

    .line 796
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mTextSelectedSize:I

    .line 797
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setSelectionDividerHeight(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroidx/annotation/IntRange;
            from = 0x0L
        .end annotation

        .annotation build Landroidx/annotation/Px;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 1590
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->mSelectionDividerHeight:I

    .line 1591
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setTextColorNormal(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "textColorNormal"
        }
    .end annotation

    .line 763
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->textColorNormal:I

    .line 764
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setTextColorSelected(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "textColorSelected"
        }
    .end annotation

    .line 771
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker;->textColorSelected:I

    .line 772
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setValue(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1284
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/HorizontalPicker;->setValueInternal(IZ)V

    return-void
.end method

.method public setWrapSelectorWheel(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "wrapSelectorWheel"
        }
    .end annotation

    .line 1407
    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker;->mWrapSelectorWheelPreferred:Z

    .line 1408
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker;->updateWrapSelectorWheel()V

    return-void
.end method
