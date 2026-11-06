.class public Lcom/hozon/widget/NumberPicker;
.super Landroid/widget/LinearLayout;
.source "NumberPicker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;,
        Lcom/hozon/widget/NumberPicker$BeginSoftInputOnLongPressCommand;,
        Lcom/hozon/widget/NumberPicker$CustomEditText;,
        Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;,
        Lcom/hozon/widget/NumberPicker$SetSelectionCommand;,
        Lcom/hozon/widget/NumberPicker$PressedStateHelper;,
        Lcom/hozon/widget/NumberPicker$InputTextFilter;,
        Lcom/hozon/widget/NumberPicker$Formatter;,
        Lcom/hozon/widget/NumberPicker$OnScrollListener;,
        Lcom/hozon/widget/NumberPicker$OnValueChangeListener;,
        Lcom/hozon/widget/NumberPicker$TwoDigitFormatter;
    }
.end annotation


# static fields
.field private static final DEFAULT_LAYOUT_RESOURCE_ID:I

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

.field private static final sTwoDigitFormatter:Lcom/hozon/widget/NumberPicker$TwoDigitFormatter;


# instance fields
.field private final NUMBER_CONTENT_DISTANCE:I

.field private mAccessibilityNodeProvider:Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;

.field private mAddSize:I

.field private final mAdjustScroller:Landroid/widget/Scroller;

.field private mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/NumberPicker$BeginSoftInputOnLongPressCommand;

.field private mBottomSelectionDividerBottom:I

.field private mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;

.field private final mComputeMaxWidth:Z

.field private mCurrentScrollOffset:I

.field private final mDecrementButton:Landroid/widget/ImageButton;

.field private mDecrementVirtualButtonPressed:Z

.field private mDisplayedValues:[Ljava/lang/String;

.field private mEnableScroll:Z

.field private final mFlingScroller:Landroid/widget/Scroller;

.field private mFormatter:Lcom/hozon/widget/NumberPicker$Formatter;

.field private final mHasSelectorWheel:Z

.field private mHideWheelUntilFocused:Z

.field private mIgnoreMoveEvents:Z

.field private final mIncrementButton:Landroid/widget/ImageButton;

.field private mIncrementVirtualButtonPressed:Z

.field private mInitialScrollOffset:I

.field private final mInputText:Landroid/widget/EditText;

.field private mLastDownEventTime:J

.field private mLastDownEventY:F

.field private mLastDownOrMoveEventY:F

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

.field private mOnScrollListener:Lcom/hozon/widget/NumberPicker$OnScrollListener;

.field private mOnValueChangeListener:Lcom/hozon/widget/NumberPicker$OnValueChangeListener;

.field private mPerformClickOnTap:Z

.field private final mPressedStateHelper:Lcom/hozon/widget/NumberPicker$PressedStateHelper;

.field private mPreviousScrollerY:I

.field private mScrollState:I

.field private mSelectionDivider:Landroid/graphics/drawable/Drawable;

.field private mSelectionDividerHeight:I

.field private mSelectionDividerResId:I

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

.field private mSetSelectionCommand:Lcom/hozon/widget/NumberPicker$SetSelectionCommand;

.field private final mSolidColor:I

.field private mText:Ljava/lang/String;

.field private mTextContentSize:I

.field private final mTextSelectedSize:I

.field private final mTextSize:I

.field private mTopSelectionDividerTop:I

.field private mTouchSlop:I

.field private mValue:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private final mVirtualButtonPressedDrawable:Landroid/graphics/drawable/Drawable;

.field private mWrapSelectorWheel:Z

.field private mWrapSelectorWheelPreferred:Z

.field private textColorNormal:I

.field private textColorNormalResId:I

.field private textColorSelected:I

.field private textColorSelectedResId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x3

    .line 123
    div-int/lit8 v0, v0, 0x2

    sput v0, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    const v0, 0x3f666666    # 0.9f

    .line 143
    sput v0, Lcom/hozon/widget/NumberPicker;->TOP_AND_BOTTOM_FADING_EDGE_STRENGTH:F

    .line 158
    sget v0, Lcom/hozon/R$layout;->number_picker:I

    sput v0, Lcom/hozon/widget/NumberPicker;->DEFAULT_LAYOUT_RESOURCE_ID:I

    .line 223
    new-instance v0, Lcom/hozon/widget/NumberPicker$TwoDigitFormatter;

    invoke-direct {v0}, Lcom/hozon/widget/NumberPicker$TwoDigitFormatter;-><init>()V

    sput-object v0, Lcom/hozon/widget/NumberPicker;->sTwoDigitFormatter:Lcom/hozon/widget/NumberPicker$TwoDigitFormatter;

    const/16 v0, 0x3c

    new-array v0, v0, [C

    .line 2267
    fill-array-data v0, :array_0

    sput-object v0, Lcom/hozon/widget/NumberPicker;->DIGIT_CHARACTERS:[C

    return-void

    nop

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

    .line 607
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/NumberPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 617
    sget v0, Lcom/hozon/R$attr;->numberPickerStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/NumberPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 630
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/NumberPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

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

    .line 647
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 v0, 0x1

    .line 168
    iput-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheelPreferred:Z

    const/4 v1, 0x0

    .line 169
    iput v1, p0, Lcom/hozon/widget/NumberPicker;->textColorNormal:I

    .line 170
    iput v1, p0, Lcom/hozon/widget/NumberPicker;->textColorSelected:I

    .line 171
    sget v2, Lcom/hozon/R$color;->color_number_pick_normal:I

    iput v2, p0, Lcom/hozon/widget/NumberPicker;->textColorNormalResId:I

    .line 172
    sget v2, Lcom/hozon/R$color;->color_number_pick_selected:I

    iput v2, p0, Lcom/hozon/widget/NumberPicker;->textColorSelectedResId:I

    .line 173
    iput v1, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividerResId:I

    .line 177
    iput-boolean v1, p0, Lcom/hozon/widget/NumberPicker;->mEnableScroll:Z

    const-wide/16 v2, 0x12c

    .line 336
    iput-wide v2, p0, Lcom/hozon/widget/NumberPicker;->mLongPressUpdateInterval:J

    .line 341
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndexToStringCache:Landroid/util/SparseArray;

    .line 347
    sget v2, Lcom/hozon/widget/NumberPicker;->SELECTOR_WHEEL_ITEM_COUNT:I

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndices:[I

    const/high16 v2, -0x80000000

    .line 367
    iput v2, p0, Lcom/hozon/widget/NumberPicker;->mInitialScrollOffset:I

    .line 470
    iput v1, p0, Lcom/hozon/widget/NumberPicker;->mScrollState:I

    const/4 v2, -0x1

    .line 521
    iput v2, p0, Lcom/hozon/widget/NumberPicker;->mLastHandledDownDpadKeyCode:I

    .line 650
    sget-object v3, Lcom/hozon/R$styleable;->NumberPicker:[I

    invoke-virtual {p1, p2, v3, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v3

    .line 651
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-lt v4, v5, :cond_0

    .line 652
    sget-object v6, Lcom/hozon/R$styleable;->NumberPicker:[I

    move-object v4, p0

    move-object v5, p1

    move-object v7, p2

    move-object v8, v3

    move v9, p3

    move v10, p4

    invoke-virtual/range {v4 .. v10}, Landroid/widget/LinearLayout;->saveAttributeDataForStyleable(Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;II)V

    .line 654
    :cond_0
    sget p2, Lcom/hozon/R$styleable;->NumberPicker_internalLayout:I

    sget p3, Lcom/hozon/widget/NumberPicker;->DEFAULT_LAYOUT_RESOURCE_ID:I

    invoke-virtual {v3, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    .line 656
    iput-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    .line 658
    sget p3, Lcom/hozon/R$styleable;->NumberPicker_hideWheelUntilFocused:I

    invoke-virtual {v3, p3, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/hozon/widget/NumberPicker;->mHideWheelUntilFocused:Z

    .line 660
    sget p3, Lcom/hozon/R$styleable;->NumberPicker_solidColor:I

    invoke-virtual {v3, p3, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/NumberPicker;->mSolidColor:I

    .line 661
    sget p3, Lcom/hozon/R$styleable;->NumberPicker_text:I

    invoke-virtual {v3, p3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/hozon/widget/NumberPicker;->mText:Ljava/lang/String;

    .line 662
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p4, Lcom/hozon/R$dimen;->caption_small:I

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/NumberPicker;->mTextContentSize:I

    .line 663
    sget p3, Lcom/hozon/R$styleable;->NumberPicker_selectionDivider:I

    invoke-virtual {v3, p3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividerResId:I

    const/4 p4, 0x0

    if-eqz p3, :cond_1

    .line 666
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    iget v4, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividerResId:I

    invoke-virtual {p3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_0

    :cond_1
    move-object p3, p4

    :goto_0
    if-eqz p3, :cond_2

    .line 669
    invoke-virtual {p3, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 670
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLayoutDirection()I

    move-result v4

    invoke-virtual {p3, v4}, Landroid/graphics/drawable/Drawable;->setLayoutDirection(I)Z

    .line 671
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 672
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getDrawableState()[I

    move-result-object v4

    invoke-virtual {p3, v4}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 675
    :cond_2
    iput-object p3, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    .line 677
    sget p3, Lcom/hozon/widget/NumberPicker;->UNSCALED_DEFAULT_SELECTION_DIVIDER_HEIGHT:I

    int-to-float p3, p3

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    invoke-static {v0, p3, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p3

    float-to-int p3, p3

    .line 678
    sget v4, Lcom/hozon/R$styleable;->NumberPicker_selectionDividerHeight:I

    invoke-virtual {v3, v4, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividerHeight:I

    .line 679
    sget p3, Lcom/hozon/widget/NumberPicker;->UNSCALED_DEFAULT_SELECTION_DIVIDERS_DISTANCE:I

    int-to-float p3, p3

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    invoke-static {v0, p3, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p3

    float-to-int p3, p3

    .line 680
    sget v4, Lcom/hozon/R$styleable;->NumberPicker_selectionDividersDistance:I

    invoke-virtual {v3, v4, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividersDistance:I

    .line 682
    sget p3, Lcom/hozon/R$styleable;->NumberPicker_internalMinHeight:I

    invoke-virtual {v3, p3, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/NumberPicker;->mMinHeight:I

    .line 683
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v4, Lcom/hozon/R$dimen;->dp_2:I

    invoke-virtual {p3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/NumberPicker;->NUMBER_CONTENT_DISTANCE:I

    .line 684
    sget p3, Lcom/hozon/R$styleable;->NumberPicker_internalMaxHeight:I

    invoke-virtual {v3, p3, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/NumberPicker;->mMaxHeight:I

    .line 685
    iget v4, p0, Lcom/hozon/widget/NumberPicker;->mMinHeight:I

    if-eq v4, v2, :cond_4

    if-eq p3, v2, :cond_4

    if-gt v4, p3, :cond_3

    goto :goto_1

    .line 686
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "minHeight > maxHeight"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 688
    :cond_4
    :goto_1
    sget p3, Lcom/hozon/R$styleable;->NumberPicker_internalMinWidth:I

    invoke-virtual {v3, p3, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/NumberPicker;->mMinWidth:I

    .line 690
    sget p3, Lcom/hozon/R$styleable;->NumberPicker_internalMaxWidth:I

    invoke-virtual {v3, p3, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/NumberPicker;->mMaxWidth:I

    .line 691
    iget v4, p0, Lcom/hozon/widget/NumberPicker;->mMinWidth:I

    if-eq v4, v2, :cond_6

    if-eq p3, v2, :cond_6

    if-gt v4, p3, :cond_5

    goto :goto_2

    .line 692
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "minWidth > maxWidth"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 695
    :cond_6
    :goto_2
    iget p3, p0, Lcom/hozon/widget/NumberPicker;->mMaxWidth:I

    if-ne p3, v2, :cond_7

    move p3, v0

    goto :goto_3

    :cond_7
    move p3, v1

    :goto_3
    iput-boolean p3, p0, Lcom/hozon/widget/NumberPicker;->mComputeMaxWidth:Z

    .line 697
    iput-object p4, p0, Lcom/hozon/widget/NumberPicker;->mVirtualButtonPressedDrawable:Landroid/graphics/drawable/Drawable;

    .line 699
    new-instance p3, Lcom/hozon/widget/NumberPicker$PressedStateHelper;

    invoke-direct {p3, p0}, Lcom/hozon/widget/NumberPicker$PressedStateHelper;-><init>(Lcom/hozon/widget/NumberPicker;)V

    iput-object p3, p0, Lcom/hozon/widget/NumberPicker;->mPressedStateHelper:Lcom/hozon/widget/NumberPicker$PressedStateHelper;

    .line 706
    iget-boolean p3, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    xor-int/2addr p3, v0

    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setWillNotDraw(Z)V

    .line 708
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string v4, "layout_inflater"

    invoke-virtual {p3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/LayoutInflater;

    .line 709
    invoke-virtual {p3, p2, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 711
    new-instance p2, Lcom/hozon/widget/NumberPicker$1;

    invoke-direct {p2, p0}, Lcom/hozon/widget/NumberPicker$1;-><init>(Lcom/hozon/widget/NumberPicker;)V

    .line 723
    new-instance p3, Lcom/hozon/widget/NumberPicker$2;

    invoke-direct {p3, p0}, Lcom/hozon/widget/NumberPicker$2;-><init>(Lcom/hozon/widget/NumberPicker;)V

    .line 737
    iget-boolean v4, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v4, :cond_8

    .line 738
    sget v4, Lcom/hozon/R$id;->increment:I

    invoke-virtual {p0, v4}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageButton;

    iput-object v4, p0, Lcom/hozon/widget/NumberPicker;->mIncrementButton:Landroid/widget/ImageButton;

    .line 739
    invoke-virtual {v4, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 740
    iget-object v4, p0, Lcom/hozon/widget/NumberPicker;->mIncrementButton:Landroid/widget/ImageButton;

    invoke-virtual {v4, p3}, Landroid/widget/ImageButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_4

    .line 742
    :cond_8
    iput-object p4, p0, Lcom/hozon/widget/NumberPicker;->mIncrementButton:Landroid/widget/ImageButton;

    .line 746
    :goto_4
    iget-boolean v4, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v4, :cond_9

    .line 747
    sget v4, Lcom/hozon/R$id;->decrement:I

    invoke-virtual {p0, v4}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageButton;

    iput-object v4, p0, Lcom/hozon/widget/NumberPicker;->mDecrementButton:Landroid/widget/ImageButton;

    .line 748
    invoke-virtual {v4, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 749
    iget-object p2, p0, Lcom/hozon/widget/NumberPicker;->mDecrementButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_5

    .line 751
    :cond_9
    iput-object p4, p0, Lcom/hozon/widget/NumberPicker;->mDecrementButton:Landroid/widget/ImageButton;

    :goto_5
    const/high16 p2, 0x60000

    .line 753
    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 755
    sget p2, Lcom/hozon/R$id;->numberpicker_input:I

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    .line 756
    new-instance p3, Lcom/hozon/widget/NumberPicker$3;

    invoke-direct {p3, p0}, Lcom/hozon/widget/NumberPicker$3;-><init>(Lcom/hozon/widget/NumberPicker;)V

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 766
    iget-object p2, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    new-array p3, v0, [Landroid/text/InputFilter;

    new-instance v4, Lcom/hozon/widget/NumberPicker$InputTextFilter;

    invoke-direct {v4, p0}, Lcom/hozon/widget/NumberPicker$InputTextFilter;-><init>(Lcom/hozon/widget/NumberPicker;)V

    aput-object v4, p3, v1

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 768
    iget-object p2, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    const/4 p3, 0x2

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setRawInputType(I)V

    .line 769
    iget-object p2, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    const/4 p3, 0x6

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 771
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 772
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/NumberPicker;->mTouchSlop:I

    .line 773
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/NumberPicker;->mMinimumFlingVelocity:I

    .line 774
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3fcccccd    # 1.6f

    div-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mMaximumFlingVelocity:I

    .line 775
    sget p1, Lcom/hozon/R$styleable;->NumberPicker_textSizeNormal:I

    invoke-virtual {v3, p1, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    if-nez p1, :cond_a

    .line 777
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getTextSize()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mTextSize:I

    goto :goto_6

    .line 779
    :cond_a
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mTextSize:I

    .line 781
    :goto_6
    sget p1, Lcom/hozon/R$styleable;->NumberPicker_textSizeSelected:I

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$dimen;->headline_medium:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    invoke-virtual {v3, p1, p2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mTextSelectedSize:I

    .line 782
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    .line 784
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    .line 785
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 786
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 787
    iget p2, p0, Lcom/hozon/widget/NumberPicker;->mTextSize:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 788
    iget-object p2, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 789
    iget-object p2, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object p2

    .line 790
    sget-object p3, Landroid/widget/LinearLayout;->ENABLED_STATE_SET:[I

    invoke-virtual {p2, p3, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p2

    .line 791
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 792
    iput-object p1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    .line 795
    new-instance p1, Landroid/widget/Scroller;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2, p4, v0}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;Z)V

    iput-object p1, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    .line 796
    new-instance p1, Landroid/widget/Scroller;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    new-instance p3, Landroid/view/animation/DecelerateInterpolator;

    const/high16 p4, 0x40200000    # 2.5f

    invoke-direct {p3, p4}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-direct {p1, p2, p3}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object p1, p0, Lcom/hozon/widget/NumberPicker;->mAdjustScroller:Landroid/widget/Scroller;

    .line 798
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateInputTextView()Z

    .line 801
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getImportantForAccessibility()I

    move-result p1

    if-nez p1, :cond_b

    .line 802
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setImportantForAccessibility(I)V

    .line 806
    :cond_b
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_c

    .line 807
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getFocusable()I

    move-result p1

    const/16 p2, 0x10

    if-ne p1, p2, :cond_c

    .line 808
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setFocusable(I)V

    .line 809
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    :cond_c
    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/NumberPicker;)V
    .locals 0

    .line 108
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->hideSoftInput()V

    return-void
.end method

.method static synthetic access$100(Lcom/hozon/widget/NumberPicker;)Landroid/widget/EditText;
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/hozon/widget/NumberPicker;)I
    .locals 0

    .line 108
    iget p0, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    return p0
.end method

.method static synthetic access$1100(Lcom/hozon/widget/NumberPicker;II)V
    .locals 0

    .line 108
    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/NumberPicker;->postSetSelectionCommand(II)V

    return-void
.end method

.method static synthetic access$1200(Lcom/hozon/widget/NumberPicker;)Z
    .locals 0

    .line 108
    iget-boolean p0, p0, Lcom/hozon/widget/NumberPicker;->mIncrementVirtualButtonPressed:Z

    return p0
.end method

.method static synthetic access$1202(Lcom/hozon/widget/NumberPicker;Z)Z
    .locals 0

    .line 108
    iput-boolean p1, p0, Lcom/hozon/widget/NumberPicker;->mIncrementVirtualButtonPressed:Z

    return p1
.end method

.method static synthetic access$1280(Lcom/hozon/widget/NumberPicker;I)Z
    .locals 1

    .line 108
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mIncrementVirtualButtonPressed:Z

    xor-int/2addr p1, v0

    int-to-byte p1, p1

    iput-boolean p1, p0, Lcom/hozon/widget/NumberPicker;->mIncrementVirtualButtonPressed:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/hozon/widget/NumberPicker;)I
    .locals 0

    .line 108
    iget p0, p0, Lcom/hozon/widget/NumberPicker;->mBottomSelectionDividerBottom:I

    return p0
.end method

.method static synthetic access$1400(Lcom/hozon/widget/NumberPicker;)Z
    .locals 0

    .line 108
    iget-boolean p0, p0, Lcom/hozon/widget/NumberPicker;->mDecrementVirtualButtonPressed:Z

    return p0
.end method

.method static synthetic access$1402(Lcom/hozon/widget/NumberPicker;Z)Z
    .locals 0

    .line 108
    iput-boolean p1, p0, Lcom/hozon/widget/NumberPicker;->mDecrementVirtualButtonPressed:Z

    return p1
.end method

.method static synthetic access$1480(Lcom/hozon/widget/NumberPicker;I)Z
    .locals 1

    .line 108
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mDecrementVirtualButtonPressed:Z

    xor-int/2addr p1, v0

    int-to-byte p1, p1

    iput-boolean p1, p0, Lcom/hozon/widget/NumberPicker;->mDecrementVirtualButtonPressed:Z

    return p1
.end method

.method static synthetic access$1500(Lcom/hozon/widget/NumberPicker;)I
    .locals 0

    .line 108
    iget p0, p0, Lcom/hozon/widget/NumberPicker;->mTopSelectionDividerTop:I

    return p0
.end method

.method static synthetic access$1600(Lcom/hozon/widget/NumberPicker;)J
    .locals 2

    .line 108
    iget-wide v0, p0, Lcom/hozon/widget/NumberPicker;->mLongPressUpdateInterval:J

    return-wide v0
.end method

.method static synthetic access$1700(Lcom/hozon/widget/NumberPicker;)I
    .locals 0

    .line 108
    iget p0, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividerHeight:I

    return p0
.end method

.method static synthetic access$1800(Lcom/hozon/widget/NumberPicker;Landroid/graphics/Rect;)Z
    .locals 0

    .line 108
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->isVisibleToUser(Landroid/graphics/Rect;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Lcom/hozon/widget/NumberPicker;Landroid/graphics/Rect;)Z
    .locals 0

    .line 108
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->isVisibleToUser(Landroid/graphics/Rect;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/hozon/widget/NumberPicker;Z)V
    .locals 0

    .line 108
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->changeValueByOne(Z)V

    return-void
.end method

.method static synthetic access$2000(Lcom/hozon/widget/NumberPicker;)I
    .locals 0

    .line 108
    iget p0, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    return p0
.end method

.method static synthetic access$2100(Lcom/hozon/widget/NumberPicker;)Z
    .locals 0

    .line 108
    iget-boolean p0, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

    return p0
.end method

.method static synthetic access$2200(Lcom/hozon/widget/NumberPicker;I)I
    .locals 0

    .line 108
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->getWrappedSelectorIndex(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$2300(Lcom/hozon/widget/NumberPicker;)I
    .locals 0

    .line 108
    iget p0, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    return p0
.end method

.method static synthetic access$2400(Lcom/hozon/widget/NumberPicker;I)Ljava/lang/String;
    .locals 0

    .line 108
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->formatNumber(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozon/widget/NumberPicker;ZJ)V
    .locals 0

    .line 108
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/NumberPicker;->postChangeCurrentByOneFromLongPress(ZJ)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozon/widget/NumberPicker;Landroid/view/View;)V
    .locals 0

    .line 108
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->validateInputTextView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$600()[C
    .locals 1

    .line 108
    sget-object v0, Lcom/hozon/widget/NumberPicker;->DIGIT_CHARACTERS:[C

    return-object v0
.end method

.method static synthetic access$700(Lcom/hozon/widget/NumberPicker;)Lcom/hozon/widget/NumberPicker$SetSelectionCommand;
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/hozon/widget/NumberPicker;->mSetSelectionCommand:Lcom/hozon/widget/NumberPicker$SetSelectionCommand;

    return-object p0
.end method

.method static synthetic access$800(Lcom/hozon/widget/NumberPicker;)[Ljava/lang/String;
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/hozon/widget/NumberPicker;->mDisplayedValues:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozon/widget/NumberPicker;Ljava/lang/String;)I
    .locals 0

    .line 108
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->getSelectedPos(Ljava/lang/String;)I

    move-result p0

    return p0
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

    .line 1940
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-eqz v0, :cond_2

    .line 1941
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->hideSoftInput()V

    .line 1942
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-direct {p0, v0}, Lcom/hozon/widget/NumberPicker;->moveToFinalScrollerPosition(Landroid/widget/Scroller;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1943
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mAdjustScroller:Landroid/widget/Scroller;

    invoke-direct {p0, v0}, Lcom/hozon/widget/NumberPicker;->moveToFinalScrollerPosition(Landroid/widget/Scroller;)Z

    :cond_0
    const/4 v0, 0x0

    .line 1945
    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mPreviousScrollerY:I

    if-eqz p1, :cond_1

    .line 1947
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    neg-int v5, p1

    const/16 v6, 0x12c

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    .line 1949
    :cond_1
    iget-object v7, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    iget v11, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    const/16 v12, 0x12c

    invoke-virtual/range {v7 .. v12}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 1951
    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    goto :goto_1

    :cond_2
    const/4 v0, 0x1

    if-eqz p1, :cond_3

    .line 1954
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    add-int/2addr p1, v0

    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/NumberPicker;->setValueInternal(IZ)V

    goto :goto_1

    .line 1956
    :cond_3
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    sub-int/2addr p1, v0

    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/NumberPicker;->setValueInternal(IZ)V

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

    .line 2060
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->playSoundEffect(I)V

    .line 2061
    array-length v1, p1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    if-lez v1, :cond_0

    add-int/lit8 v3, v1, -0x1

    .line 2062
    aget v3, p1, v3

    aput v3, p1, v1

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 2064
    :cond_0
    aget v1, p1, v2

    sub-int/2addr v1, v2

    .line 2065
    iget-boolean v2, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    if-ge v1, v2, :cond_1

    .line 2066
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    .line 2068
    :cond_1
    aput v1, p1, v0

    .line 2069
    invoke-direct {p0, v1}, Lcom/hozon/widget/NumberPicker;->ensureCachedScrollSelectorValue(I)V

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

    .line 2077
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndexToStringCache:Landroid/util/SparseArray;

    .line 2078
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    return-void

    .line 2082
    :cond_0
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    if-lt p1, v1, :cond_3

    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    if-le p1, v2, :cond_1

    goto :goto_0

    .line 2085
    :cond_1
    iget-object v2, p0, Lcom/hozon/widget/NumberPicker;->mDisplayedValues:[Ljava/lang/String;

    if-eqz v2, :cond_2

    sub-int v1, p1, v1

    .line 2087
    aget-object v1, v2, v1

    goto :goto_1

    .line 2089
    :cond_2
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->formatNumber(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_3
    :goto_0
    const-string v1, ""

    .line 2092
    :goto_1
    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private ensureScrollWheelAdjusted()Z
    .locals 7

    .line 2358
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mInitialScrollOffset:I

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 2360
    iput v1, p0, Lcom/hozon/widget/NumberPicker;->mPreviousScrollerY:I

    .line 2361
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    div-int/lit8 v3, v2, 0x2

    if-le v1, v3, :cond_1

    if-lez v0, :cond_0

    neg-int v2, v2

    :cond_0
    add-int/2addr v0, v2

    :cond_1
    move v5, v0

    .line 2364
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mAdjustScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v6, 0x320

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 2365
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

    .line 2015
    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mPreviousScrollerY:I

    if-lez p1, :cond_0

    .line 2018
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const v9, 0x7fffffff

    move v5, p1

    invoke-virtual/range {v1 .. v9}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    goto :goto_0

    .line 2020
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const v3, 0x7fffffff

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const v9, 0x7fffffff

    move v5, p1

    invoke-virtual/range {v1 .. v9}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 2023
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

    .line 2096
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mFormatter:Lcom/hozon/widget/NumberPicker$Formatter;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/hozon/widget/NumberPicker$Formatter;->format(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/hozon/widget/NumberPicker;->formatNumberWithLocale(I)Ljava/lang/String;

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

    .line 2970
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

    .line 2224
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mDisplayedValues:[Ljava/lang/String;

    if-nez v0, :cond_0

    .line 2226
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :cond_0
    const/4 v0, 0x0

    .line 2231
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mDisplayedValues:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 2233
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 2234
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mDisplayedValues:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2235
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    add-int/2addr p1, v0

    return p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2244
    :cond_2
    :try_start_1
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    return p1

    .line 2250
    :catch_0
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    return p1
.end method

.method public static final getTwoDigitFormatter()Lcom/hozon/widget/NumberPicker$Formatter;
    .locals 1

    .line 230
    sget-object v0, Lcom/hozon/widget/NumberPicker;->sTwoDigitFormatter:Lcom/hozon/widget/NumberPicker$TwoDigitFormatter;

    return-object v0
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

    .line 2030
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    if-le p1, v0, :cond_0

    .line 2031
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    sub-int/2addr p1, v0

    sub-int/2addr v0, v1

    rem-int/2addr p1, v0

    add-int/2addr v1, p1

    add-int/lit8 v1, v1, -0x1

    return v1

    .line 2032
    :cond_0
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    if-ge p1, v1, :cond_1

    sub-int p1, v1, p1

    sub-int v1, v0, v1

    .line 2033
    rem-int/2addr p1, v1

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x1

    return v0

    :cond_1
    return p1
.end method

.method private hideSoftInput()V
    .locals 3

    .line 1364
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    .line 1365
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1366
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1368
    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-eqz v0, :cond_1

    .line 1369
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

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

    .line 2043
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->playSoundEffect(I)V

    .line 2044
    :goto_0
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 2045
    aget v2, p1, v1

    aput v2, p1, v0

    move v0, v1

    goto :goto_0

    .line 2047
    :cond_0
    array-length v0, p1

    add-int/lit8 v0, v0, -0x2

    aget v0, p1, v0

    add-int/lit8 v0, v0, 0x1

    .line 2048
    iget-boolean v1, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    if-le v0, v1, :cond_1

    .line 2049
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    .line 2051
    :cond_1
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    aput v0, p1, v1

    .line 2052
    invoke-direct {p0, v0}, Lcom/hozon/widget/NumberPicker;->ensureCachedScrollSelectorValue(I)V

    return-void
.end method

.method private initializeFadingEdges()V
    .locals 2

    const/4 v0, 0x1

    .line 1978
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVerticalFadingEdgeEnabled(Z)V

    .line 1979
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getTop()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mTextSize:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setFadingEdgeLength(I)V

    return-void
.end method

.method private initializeSelectorWheel()V
    .locals 4

    .line 1962
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->initializeSelectorWheelIndices()V

    .line 1963
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndices:[I

    .line 1964
    array-length v1, v0

    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mTextSize:I

    mul-int/2addr v1, v2

    .line 1965
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getTop()I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr v2, v1

    int-to-float v1, v2

    .line 1966
    array-length v0, v0

    int-to-float v0, v0

    div-float/2addr v1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr v1, v0

    float-to-int v0, v1

    .line 1967
    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorTextGapHeight:I

    .line 1968
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mTextSize:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    .line 1971
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getBaseline()I

    move-result v0

    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getTop()I

    move-result v1

    add-int/2addr v0, v1

    .line 1972
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    sget v2, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    mul-int/2addr v1, v2

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mInitialScrollOffset:I

    .line 1973
    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    .line 1974
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateInputTextView()Z

    return-void
.end method

.method private initializeSelectorWheelIndices()V
    .locals 5

    .line 1888
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndexToStringCache:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 1889
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndices:[I

    .line 1890
    invoke-virtual {p0}, Lcom/hozon/widget/NumberPicker;->getValue()I

    move-result v1

    const/4 v2, 0x0

    .line 1891
    :goto_0
    iget-object v3, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndices:[I

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 1892
    sget v3, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    sub-int v3, v2, v3

    add-int/2addr v3, v1

    .line 1893
    iget-boolean v4, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

    if-eqz v4, :cond_0

    .line 1894
    invoke-direct {p0, v3}, Lcom/hozon/widget/NumberPicker;->getWrappedSelectorIndex(I)I

    move-result v3

    .line 1896
    :cond_0
    aput v3, v0, v2

    .line 1897
    aget v3, v0, v2

    invoke-direct {p0, v3}, Lcom/hozon/widget/NumberPicker;->ensureCachedScrollSelectorValue(I)V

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

    .line 1849
    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 1850
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, -0x80000000

    const/high16 v3, 0x40000000    # 2.0f

    if-eq v1, v2, :cond_3

    if-eqz v1, :cond_2

    if-ne v1, v3, :cond_1

    return p1

    .line 1859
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

    .line 1857
    :cond_2
    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    return p1

    .line 1855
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

    .line 918
    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 919
    invoke-virtual {p1}, Landroid/widget/Scroller;->getFinalY()I

    move-result v1

    invoke-virtual {p1}, Landroid/widget/Scroller;->getCurrY()I

    move-result p1

    sub-int/2addr v1, p1

    .line 920
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    add-int/2addr p1, v1

    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    rem-int/2addr p1, v2

    .line 921
    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mInitialScrollOffset:I

    sub-int/2addr v2, p1

    const/4 p1, 0x0

    if-eqz v2, :cond_2

    .line 923
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    iget v4, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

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

    .line 931
    invoke-virtual {p0, p1, v1}, Lcom/hozon/widget/NumberPicker;->scrollBy(II)V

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

    .line 2153
    iget-object p2, p0, Lcom/hozon/widget/NumberPicker;->mOnValueChangeListener:Lcom/hozon/widget/NumberPicker$OnValueChangeListener;

    if-eqz p2, :cond_0

    .line 2154
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    invoke-interface {p2, p0, p1, v0}, Lcom/hozon/widget/NumberPicker$OnValueChangeListener;->onValueChange(Lcom/hozon/widget/NumberPicker;II)V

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

    .line 2001
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mScrollState:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 2004
    :goto_0
    iput-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mEnableScroll:Z

    .line 2005
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mScrollState:I

    .line 2006
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mOnScrollListener:Lcom/hozon/widget/NumberPicker$OnScrollListener;

    if-eqz v0, :cond_2

    .line 2007
    invoke-interface {v0, p0, p1}, Lcom/hozon/widget/NumberPicker$OnScrollListener;->onScrollStateChange(Lcom/hozon/widget/NumberPicker;I)V

    :cond_2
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

    .line 1986
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    if-ne p1, v0, :cond_0

    .line 1987
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->ensureScrollWheelAdjusted()Z

    .line 1988
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateInputTextView()Z

    const/4 p1, 0x0

    .line 1989
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->onScrollStateChange(I)V

    goto :goto_0

    .line 1991
    :cond_0
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mScrollState:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    .line 1992
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateInputTextView()Z

    :cond_1
    :goto_0
    return-void
.end method

.method private postBeginSoftInputOnLongPressCommand()V
    .locals 3

    .line 2187
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/NumberPicker$BeginSoftInputOnLongPressCommand;

    if-nez v0, :cond_0

    .line 2188
    new-instance v0, Lcom/hozon/widget/NumberPicker$BeginSoftInputOnLongPressCommand;

    invoke-direct {v0, p0}, Lcom/hozon/widget/NumberPicker$BeginSoftInputOnLongPressCommand;-><init>(Lcom/hozon/widget/NumberPicker;)V

    iput-object v0, p0, Lcom/hozon/widget/NumberPicker;->mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/NumberPicker$BeginSoftInputOnLongPressCommand;

    goto :goto_0

    .line 2190
    :cond_0
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2192
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/NumberPicker$BeginSoftInputOnLongPressCommand;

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

    .line 2164
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;

    if-nez v0, :cond_0

    .line 2165
    new-instance v0, Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;

    invoke-direct {v0, p0}, Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;-><init>(Lcom/hozon/widget/NumberPicker;)V

    iput-object v0, p0, Lcom/hozon/widget/NumberPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;

    goto :goto_0

    .line 2167
    :cond_0
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2169
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;

    invoke-static {v0, p1}, Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;->access$500(Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;Z)V

    .line 2170
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;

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

    .line 2258
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSetSelectionCommand:Lcom/hozon/widget/NumberPicker$SetSelectionCommand;

    if-nez v0, :cond_0

    .line 2259
    new-instance v0, Lcom/hozon/widget/NumberPicker$SetSelectionCommand;

    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-direct {v0, v1}, Lcom/hozon/widget/NumberPicker$SetSelectionCommand;-><init>(Landroid/widget/EditText;)V

    iput-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSetSelectionCommand:Lcom/hozon/widget/NumberPicker$SetSelectionCommand;

    .line 2261
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSetSelectionCommand:Lcom/hozon/widget/NumberPicker$SetSelectionCommand;

    invoke-virtual {v0, p1, p2}, Lcom/hozon/widget/NumberPicker$SetSelectionCommand;->post(II)V

    return-void
.end method

.method private refreshResource()V
    .locals 2

    .line 853
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->caption_small:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mTextContentSize:I

    .line 854
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 855
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividerResId:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    .line 857
    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method private removeAllCallbacks()V
    .locals 1

    .line 2208
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;

    if-eqz v0, :cond_0

    .line 2209
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2211
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSetSelectionCommand:Lcom/hozon/widget/NumberPicker$SetSelectionCommand;

    if-eqz v0, :cond_1

    .line 2212
    invoke-virtual {v0}, Lcom/hozon/widget/NumberPicker$SetSelectionCommand;->cancel()V

    .line 2214
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/NumberPicker$BeginSoftInputOnLongPressCommand;

    if-eqz v0, :cond_2

    .line 2215
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2217
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mPressedStateHelper:Lcom/hozon/widget/NumberPicker$PressedStateHelper;

    invoke-virtual {v0}, Lcom/hozon/widget/NumberPicker$PressedStateHelper;->cancel()V

    return-void
.end method

.method private removeBeginSoftInputCommand()V
    .locals 1

    .line 2199
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mBeginSoftInputOnLongPressCommand:Lcom/hozon/widget/NumberPicker$BeginSoftInputOnLongPressCommand;

    if-eqz v0, :cond_0

    .line 2200
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private removeChangeCurrentByOneFromLongPress()V
    .locals 1

    .line 2177
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mChangeCurrentByOneFromLongPressCommand:Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;

    if-eqz v0, :cond_0

    .line 2178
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

    .line 1875
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 p2, 0x0

    .line 1876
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

    .line 1908
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    if-ne v0, p1, :cond_0

    return-void

    .line 1912
    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

    if-eqz v0, :cond_1

    .line 1913
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->getWrappedSelectorIndex(I)I

    move-result p1

    goto :goto_0

    .line 1915
    :cond_1
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1916
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1918
    :goto_0
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    .line 1919
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    .line 1921
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mScrollState:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    .line 1922
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateInputTextView()Z

    :cond_2
    if-eqz p2, :cond_3

    .line 1925
    invoke-direct {p0, v0, p1}, Lcom/hozon/widget/NumberPicker;->notifyChange(II)V

    .line 1927
    :cond_3
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->initializeSelectorWheelIndices()V

    .line 1928
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method private showSoftInput()V
    .locals 3

    .line 1350
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    .line 1352
    iget-boolean v1, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1353
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setVisibility(I)V

    .line 1355
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 1356
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_1
    return-void
.end method

.method private tryComputeMaxWidth()V
    .locals 5

    .line 1377
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mComputeMaxWidth:Z

    if-nez v0, :cond_0

    return-void

    .line 1381
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mDisplayedValues:[Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_4

    const/4 v0, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x9

    if-gt v2, v3, :cond_2

    .line 1384
    iget-object v3, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/hozon/widget/NumberPicker;->formatNumberWithLocale(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    cmpl-float v4, v3, v0

    if-lez v4, :cond_1

    move v0, v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1390
    :cond_2
    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    :goto_1
    if-lez v2, :cond_3

    add-int/lit8 v1, v1, 0x1

    .line 1393
    div-int/lit8 v2, v2, 0xa

    goto :goto_1

    :cond_3
    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    goto :goto_3

    .line 1397
    :cond_4
    array-length v0, v0

    move v2, v1

    :goto_2
    if-ge v1, v0, :cond_6

    .line 1399
    iget-object v3, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/hozon/widget/NumberPicker;->mDisplayedValues:[Ljava/lang/String;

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

    .line 1405
    :goto_3
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getPaddingRight()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 1406
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMaxWidth:I

    if-eq v1, v0, :cond_8

    .line 1407
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMinWidth:I

    if-le v0, v1, :cond_7

    .line 1408
    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mMaxWidth:I

    goto :goto_4

    .line 1410
    :cond_7
    iput v1, p0, Lcom/hozon/widget/NumberPicker;->mMaxWidth:I

    .line 1412
    :goto_4
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    :cond_8
    return-void
.end method

.method private updateInputTextView()Z
    .locals 5

    .line 2125
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mDisplayedValues:[Ljava/lang/String;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    invoke-direct {p0, v0}, Lcom/hozon/widget/NumberPicker;->formatNumber(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    sub-int/2addr v1, v2

    aget-object v0, v0, v1

    .line 2126
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 2127
    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    .line 2128
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 2129
    iget-object v3, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2130
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/accessibility/AccessibilityManager;->getInstance(Landroid/content/Context;)Landroid/view/accessibility/AccessibilityManager;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_1

    const/16 v3, 0x10

    .line 2131
    invoke-static {v3}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v3

    .line 2132
    iget-object v4, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 2133
    iget-object v4, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->onPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 2134
    invoke-virtual {v3, v2}, Landroid/view/accessibility/AccessibilityEvent;->setFromIndex(I)V

    .line 2135
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/view/accessibility/AccessibilityEvent;->setRemovedCount(I)V

    .line 2136
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/view/accessibility/AccessibilityEvent;->setAddedCount(I)V

    .line 2137
    invoke-virtual {v3, v1}, Landroid/view/accessibility/AccessibilityEvent;->setBeforeText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x2

    .line 2138
    invoke-virtual {v3, p0, v0}, Landroid/view/accessibility/AccessibilityEvent;->setSource(Landroid/view/View;I)V

    .line 2139
    invoke-virtual {p0, p0, v3}, Landroid/widget/LinearLayout;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    return v2
.end method

.method private updateWrapSelectorWheel()V
    .locals 4

    .line 1458
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndices:[I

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

    .line 1459
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheelPreferred:Z

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    iput-boolean v2, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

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

    .line 2100
    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 2101
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2103
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateInputTextView()Z

    goto :goto_0

    .line 2106
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->getSelectedPos(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    .line 2107
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/NumberPicker;->setValueInternal(IZ)V

    :goto_0
    return-void
.end method


# virtual methods
.method public computeScroll()V
    .locals 4

    .line 1164
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    .line 1165
    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1166
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mAdjustScroller:Landroid/widget/Scroller;

    .line 1167
    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 1171
    :cond_0
    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    .line 1172
    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    .line 1173
    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mPreviousScrollerY:I

    if-nez v2, :cond_1

    .line 1174
    invoke-virtual {v0}, Landroid/widget/Scroller;->getStartY()I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/NumberPicker;->mPreviousScrollerY:I

    :cond_1
    const/4 v2, 0x0

    .line 1176
    iget v3, p0, Lcom/hozon/widget/NumberPicker;->mPreviousScrollerY:I

    sub-int v3, v1, v3

    invoke-virtual {p0, v2, v3}, Lcom/hozon/widget/NumberPicker;->scrollBy(II)V

    .line 1177
    iput v1, p0, Lcom/hozon/widget/NumberPicker;->mPreviousScrollerY:I

    .line 1178
    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1179
    invoke-direct {p0, v0}, Lcom/hozon/widget/NumberPicker;->onScrollerFinished(Landroid/widget/Scroller;)V

    goto :goto_0

    .line 1181
    :cond_2
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    :goto_0
    return-void
.end method

.method protected computeVerticalScrollExtent()I
    .locals 1

    .line 1247
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    return v0
.end method

.method protected computeVerticalScrollOffset()I
    .locals 1

    .line 1237
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    return v0
.end method

.method protected computeVerticalScrollRange()I
    .locals 2

    .line 1242
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    mul-int/2addr v0, v1

    return v0
.end method

.method protected dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1121
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1122
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 1124
    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/accessibility/AccessibilityManager;->getInstance(Landroid/content/Context;)Landroid/view/accessibility/AccessibilityManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1125
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    .line 1127
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mTopSelectionDividerTop:I

    if-ge v0, v1, :cond_1

    const/4 v0, 0x3

    goto :goto_0

    .line 1129
    :cond_1
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mBottomSelectionDividerBottom:I

    if-le v0, v1, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    .line 1134
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 1135
    invoke-virtual {p0}, Lcom/hozon/widget/NumberPicker;->getAccessibilityNodeProvider()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object v1

    check-cast v1, Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;

    const/4 v2, 0x7

    const/4 v3, -0x1

    const/16 v4, 0x100

    const/4 v5, 0x0

    const/16 v6, 0x40

    const/16 v7, 0x80

    if-eq p1, v2, :cond_5

    const/16 v2, 0x9

    if-eq p1, v2, :cond_4

    const/16 v2, 0xa

    if-eq p1, v2, :cond_3

    goto :goto_1

    .line 1153
    :cond_3
    invoke-virtual {v1, v0, v4}, Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    .line 1154
    iput v3, p0, Lcom/hozon/widget/NumberPicker;->mLastHoveredChildVirtualViewId:I

    goto :goto_1

    .line 1138
    :cond_4
    invoke-virtual {v1, v0, v7}, Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    .line 1139
    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mLastHoveredChildVirtualViewId:I

    .line 1140
    invoke-virtual {v1, v0, v6, v5}, Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;->performAction(IILandroid/os/Bundle;)Z

    goto :goto_1

    .line 1144
    :cond_5
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mLastHoveredChildVirtualViewId:I

    if-eq p1, v0, :cond_6

    if-eq p1, v3, :cond_6

    .line 1145
    invoke-virtual {v1, p1, v4}, Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    .line 1146
    invoke-virtual {v1, v0, v7}, Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    .line 1147
    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mLastHoveredChildVirtualViewId:I

    .line 1148
    invoke-virtual {v1, v0, v6, v5}, Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;->performAction(IILandroid/os/Bundle;)Z

    :cond_6
    :goto_1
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

    .line 1072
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

    .line 1077
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->removeAllCallbacks()V

    goto :goto_0

    .line 1081
    :cond_1
    iget-boolean v1, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v1, :cond_2

    goto :goto_0

    .line 1084
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_4

    if-eq v1, v3, :cond_3

    goto :goto_0

    .line 1097
    :cond_3
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mLastHandledDownDpadKeyCode:I

    if-ne v1, v0, :cond_6

    const/4 p1, -0x1

    .line 1098
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mLastHandledDownDpadKeyCode:I

    return v3

    .line 1086
    :cond_4
    iget-boolean v1, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

    if-nez v1, :cond_7

    invoke-virtual {p0}, Lcom/hozon/widget/NumberPicker;->getValue()I

    move-result v1

    if-ne v0, v2, :cond_5

    invoke-virtual {p0}, Lcom/hozon/widget/NumberPicker;->getMaxValue()I

    move-result v4

    if-ge v1, v4, :cond_6

    goto :goto_1

    :cond_5
    invoke-virtual {p0}, Lcom/hozon/widget/NumberPicker;->getMinValue()I

    move-result v4

    if-le v1, v4, :cond_6

    goto :goto_1

    .line 1104
    :cond_6
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 1087
    :cond_7
    :goto_1
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 1088
    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mLastHandledDownDpadKeyCode:I

    .line 1089
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->removeAllCallbacks()V

    .line 1090
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-eqz p1, :cond_9

    if-ne v0, v2, :cond_8

    move p1, v3

    goto :goto_2

    :cond_8
    const/4 p1, 0x0

    .line 1091
    :goto_2
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->changeValueByOne(Z)V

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

    .line 1060
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1064
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->removeAllCallbacks()V

    .line 1067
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

    .line 1109
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1113
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->removeAllCallbacks()V

    .line 1116
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected drawableStateChanged()V
    .locals 2

    .line 1663
    invoke-super {p0}, Landroid/widget/LinearLayout;->drawableStateChanged()V

    .line 1665
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 1666
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getDrawableState()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1667
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public getAccessibilityNodeProvider()Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 1

    .line 1791
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1792
    invoke-super {p0}, Landroid/widget/LinearLayout;->getAccessibilityNodeProvider()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object v0

    return-object v0

    .line 1794
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mAccessibilityNodeProvider:Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;

    if-nez v0, :cond_1

    .line 1795
    new-instance v0, Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;

    invoke-direct {v0, p0}, Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;-><init>(Lcom/hozon/widget/NumberPicker;)V

    iput-object v0, p0, Lcom/hozon/widget/NumberPicker;->mAccessibilityNodeProvider:Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;

    .line 1797
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mAccessibilityNodeProvider:Lcom/hozon/widget/NumberPicker$AccessibilityNodeProviderImpl;

    return-object v0
.end method

.method protected getBottomFadingEdgeStrength()F
    .locals 1

    .line 1651
    sget v0, Lcom/hozon/widget/NumberPicker;->TOP_AND_BOTTOM_FADING_EDGE_STRENGTH:F

    return v0
.end method

.method public getDisplayedValueForCurrentSelection()Ljava/lang/CharSequence;
    .locals 2

    .line 1620
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndexToStringCache:Landroid/util/SparseArray;

    invoke-virtual {p0}, Lcom/hozon/widget/NumberPicker;->getValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getDisplayedValues()[Ljava/lang/String;
    .locals 1

    .line 1579
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mDisplayedValues:[Ljava/lang/String;

    return-object v0
.end method

.method public getMaxValue()I
    .locals 1

    .line 1542
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    return v0
.end method

.method public getMinValue()I
    .locals 1

    .line 1491
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    return v0
.end method

.method public getSelectionDividerHeight()I
    .locals 1

    .line 1641
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividerHeight:I

    return v0
.end method

.method public getSolidColor()I
    .locals 1

    .line 1252
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mSolidColor:I

    return v0
.end method

.method public getTextColor()I
    .locals 1

    .line 1816
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public getTextSize()F
    .locals 1

    .line 1835
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    return v0
.end method

.method protected getTopFadingEdgeStrength()F
    .locals 1

    .line 1646
    sget v0, Lcom/hozon/widget/NumberPicker;->TOP_AND_BOTTOM_FADING_EDGE_STRENGTH:F

    return v0
.end method

.method public getValue()I
    .locals 1

    .line 1482
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    return v0
.end method

.method public getWrapSelectorWheel()Z
    .locals 1

    .line 1424
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

    return v0
.end method

.method public jumpDrawablesToCurrentState()V
    .locals 1

    .line 1674
    invoke-super {p0}, Landroid/widget/LinearLayout;->jumpDrawablesToCurrentState()V

    .line 1676
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 1677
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
            "configuration"
        }
    .end annotation

    .line 848
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 849
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->refreshResource()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 1656
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 1657
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->removeAllCallbacks()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 1692
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1693
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void

    .line 1696
    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHideWheelUntilFocused:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->hasFocus()Z

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 1697
    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    .line 1698
    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    int-to-float v2, v2

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 1701
    iget-object v4, p0, Lcom/hozon/widget/NumberPicker;->mVirtualButtonPressedDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v4, :cond_3

    iget v5, p0, Lcom/hozon/widget/NumberPicker;->mScrollState:I

    if-nez v5, :cond_3

    .line 1702
    iget-boolean v5, p0, Lcom/hozon/widget/NumberPicker;->mDecrementVirtualButtonPressed:Z

    if-eqz v5, :cond_2

    .line 1703
    sget-object v5, Landroid/widget/LinearLayout;->PRESSED_STATE_SET:[I

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 1704
    iget-object v4, p0, Lcom/hozon/widget/NumberPicker;->mVirtualButtonPressedDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v5

    iget v6, p0, Lcom/hozon/widget/NumberPicker;->mTopSelectionDividerTop:I

    invoke-virtual {v4, v3, v3, v5, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1705
    iget-object v4, p0, Lcom/hozon/widget/NumberPicker;->mVirtualButtonPressedDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1707
    :cond_2
    iget-boolean v4, p0, Lcom/hozon/widget/NumberPicker;->mIncrementVirtualButtonPressed:Z

    if-eqz v4, :cond_3

    .line 1708
    iget-object v4, p0, Lcom/hozon/widget/NumberPicker;->mVirtualButtonPressedDrawable:Landroid/graphics/drawable/Drawable;

    sget-object v5, Landroid/widget/LinearLayout;->PRESSED_STATE_SET:[I

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 1709
    iget-object v4, p0, Lcom/hozon/widget/NumberPicker;->mVirtualButtonPressedDrawable:Landroid/graphics/drawable/Drawable;

    iget v5, p0, Lcom/hozon/widget/NumberPicker;->mBottomSelectionDividerBottom:I

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v6

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v7

    invoke-virtual {v4, v3, v5, v6, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1710
    iget-object v4, p0, Lcom/hozon/widget/NumberPicker;->mVirtualButtonPressedDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1714
    :cond_3
    iget-object v4, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndices:[I

    move v5, v3

    .line 1715
    :goto_1
    array-length v6, v4

    if-ge v5, v6, :cond_e

    .line 1716
    aget v6, v4, v5

    .line 1717
    iget-object v7, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndexToStringCache:Landroid/util/SparseArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1723
    iget-object v7, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v7}, Landroid/widget/EditText;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v7

    .line 1726
    sget v8, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    const/4 v9, -0x1

    if-ne v5, v8, :cond_6

    .line 1727
    sget-object v8, Landroid/view/View;->SELECTED_STATE_SET:[I

    invoke-virtual {v7, v8, v9}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v7

    .line 1728
    iget v8, p0, Lcom/hozon/widget/NumberPicker;->textColorSelected:I

    if-eqz v8, :cond_4

    move v7, v8

    goto :goto_2

    .line 1730
    :cond_4
    iget v8, p0, Lcom/hozon/widget/NumberPicker;->textColorSelectedResId:I

    if-eqz v8, :cond_5

    .line 1731
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    iget v8, p0, Lcom/hozon/widget/NumberPicker;->textColorSelectedResId:I

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getColor(I)I

    move-result v7

    .line 1733
    :cond_5
    :goto_2
    iget v8, p0, Lcom/hozon/widget/NumberPicker;->mTextSelectedSize:I

    int-to-float v9, v8

    .line 1734
    iget v10, p0, Lcom/hozon/widget/NumberPicker;->mTextSize:I

    sub-int/2addr v8, v10

    div-int/lit8 v8, v8, 0x3

    int-to-float v8, v8

    add-float/2addr v2, v8

    goto :goto_4

    .line 1736
    :cond_6
    iget v8, p0, Lcom/hozon/widget/NumberPicker;->mTextSize:I

    int-to-float v8, v8

    .line 1737
    sget-object v10, Landroid/view/View;->ENABLED_STATE_SET:[I

    invoke-virtual {v7, v10, v9}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v7

    .line 1738
    iget v9, p0, Lcom/hozon/widget/NumberPicker;->textColorNormal:I

    if-eqz v9, :cond_7

    move v7, v9

    goto :goto_3

    .line 1740
    :cond_7
    iget v9, p0, Lcom/hozon/widget/NumberPicker;->textColorNormalResId:I

    if-eqz v9, :cond_8

    .line 1741
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    iget v9, p0, Lcom/hozon/widget/NumberPicker;->textColorNormalResId:I

    invoke-virtual {v7, v9}, Landroid/content/res/Resources;->getColor(I)I

    move-result v7

    :cond_8
    :goto_3
    move v9, v8

    .line 1744
    :goto_4
    iget-object v8, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1745
    iget-object v8, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1746
    iget-object v7, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    if-eqz v0, :cond_9

    .line 1747
    sget v8, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    if-ne v5, v8, :cond_a

    :cond_9
    sget v8, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    if-ne v5, v8, :cond_c

    iget-object v8, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v8}, Landroid/widget/EditText;->getVisibility()I

    move-result v8

    if-eqz v8, :cond_c

    .line 1748
    :cond_a
    iget-object v8, p0, Lcom/hozon/widget/NumberPicker;->mText:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_b

    sget v8, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    if-ne v5, v8, :cond_b

    .line 1749
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v8

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v10

    sub-int/2addr v8, v10

    int-to-float v8, v8

    sub-float/2addr v8, v7

    iget v10, p0, Lcom/hozon/widget/NumberPicker;->mAddSize:I

    int-to-float v10, v10

    sub-float/2addr v8, v10

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v8, v10

    div-float/2addr v7, v10

    add-float/2addr v8, v7

    .line 1750
    iget-object v11, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v8, v2, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1751
    iget-object v6, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    iget v11, p0, Lcom/hozon/widget/NumberPicker;->mTextContentSize:I

    int-to-float v11, v11

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1752
    iget-object v6, p0, Lcom/hozon/widget/NumberPicker;->mText:Ljava/lang/String;

    add-float/2addr v8, v7

    iget v7, p0, Lcom/hozon/widget/NumberPicker;->NUMBER_CONTENT_DISTANCE:I

    int-to-float v7, v7

    add-float/2addr v8, v7

    iget-object v7, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    div-float/2addr v7, v10

    add-float/2addr v8, v7

    iget v7, p0, Lcom/hozon/widget/NumberPicker;->mTextContentSize:I

    int-to-float v7, v7

    sub-float/2addr v9, v7

    div-float/2addr v9, v10

    sub-float v7, v2, v9

    iget-object v9, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v8, v7, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_5

    .line 1754
    :cond_b
    iget-object v7, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v1, v2, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1757
    :cond_c
    :goto_5
    sget v6, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    if-ne v5, v6, :cond_d

    .line 1758
    iget v6, p0, Lcom/hozon/widget/NumberPicker;->mTextSelectedSize:I

    iget v7, p0, Lcom/hozon/widget/NumberPicker;->mTextSize:I

    sub-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x3

    int-to-float v6, v6

    sub-float/2addr v2, v6

    .line 1760
    :cond_d
    iget v6, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    int-to-float v6, v6

    add-float/2addr v2, v6

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_e
    if-eqz v0, :cond_f

    .line 1764
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_f

    .line 1766
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mTopSelectionDividerTop:I

    .line 1767
    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividerHeight:I

    add-int/2addr v2, v1

    .line 1768
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v4

    invoke-virtual {v0, v3, v1, v4, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1769
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1772
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mBottomSelectionDividerBottom:I

    .line 1773
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividerHeight:I

    sub-int v1, v0, v1

    .line 1774
    iget-object v2, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v4

    invoke-virtual {v2, v3, v1, v4, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1775
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_f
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

    .line 1783
    const-class v0, Lcom/hozon/widget/NumberPicker;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 1784
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setScrollable(Z)V

    .line 1785
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    mul-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setScrollY(I)V

    .line 1786
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    mul-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollY(I)V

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

    .line 939
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 942
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x1

    .line 945
    iput-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mEnableScroll:Z

    .line 946
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->removeAllCallbacks()V

    .line 947
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->hideSoftInput()V

    .line 948
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, p0, Lcom/hozon/widget/NumberPicker;->mLastDownEventY:F

    iput v2, p0, Lcom/hozon/widget/NumberPicker;->mLastDownOrMoveEventY:F

    .line 949
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/hozon/widget/NumberPicker;->mLastDownEventTime:J

    .line 950
    iput-boolean v1, p0, Lcom/hozon/widget/NumberPicker;->mIgnoreMoveEvents:Z

    .line 951
    iput-boolean v1, p0, Lcom/hozon/widget/NumberPicker;->mPerformClickOnTap:Z

    .line 953
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mLastDownEventY:F

    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mTopSelectionDividerTop:I

    int-to-float v2, v2

    cmpg-float v2, p1, v2

    if-gez v2, :cond_2

    .line 954
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mScrollState:I

    if-nez p1, :cond_3

    .line 955
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mPressedStateHelper:Lcom/hozon/widget/NumberPicker$PressedStateHelper;

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Lcom/hozon/widget/NumberPicker$PressedStateHelper;->buttonPressDelayed(I)V

    goto :goto_0

    .line 957
    :cond_2
    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mBottomSelectionDividerBottom:I

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_3

    .line 958
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mScrollState:I

    if-nez p1, :cond_3

    .line 959
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mPressedStateHelper:Lcom/hozon/widget/NumberPicker$PressedStateHelper;

    invoke-virtual {p1, v0}, Lcom/hozon/widget/NumberPicker$PressedStateHelper;->buttonPressDelayed(I)V

    .line 963
    :cond_3
    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 964
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-nez p1, :cond_4

    .line 965
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 966
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mAdjustScroller:Landroid/widget/Scroller;

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 967
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->onScrollerFinished(Landroid/widget/Scroller;)V

    .line 968
    invoke-direct {p0, v1}, Lcom/hozon/widget/NumberPicker;->onScrollStateChange(I)V

    goto :goto_1

    .line 969
    :cond_4
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mAdjustScroller:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-nez p1, :cond_5

    .line 970
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mFlingScroller:Landroid/widget/Scroller;

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 971
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mAdjustScroller:Landroid/widget/Scroller;

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 972
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mAdjustScroller:Landroid/widget/Scroller;

    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->onScrollerFinished(Landroid/widget/Scroller;)V

    :cond_5
    :goto_1
    return v0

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

    .line 862
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 863
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    return-void

    .line 866
    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result p2

    .line 867
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p3

    .line 870
    iget-object p4, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {p4}, Landroid/widget/EditText;->getMeasuredWidth()I

    move-result p4

    .line 871
    iget-object p5, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {p5}, Landroid/widget/EditText;->getMeasuredHeight()I

    move-result p5

    sub-int/2addr p2, p4

    .line 872
    div-int/lit8 p2, p2, 0x2

    sub-int/2addr p3, p5

    .line 873
    div-int/lit8 p3, p3, 0x2

    add-int/2addr p4, p2

    add-int/2addr p5, p3

    .line 876
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/widget/EditText;->layout(IIII)V

    if-eqz p1, :cond_1

    .line 880
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->initializeSelectorWheel()V

    .line 881
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->initializeFadingEdges()V

    .line 882
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result p1

    iget p2, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividersDistance:I

    sub-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x2

    iget p3, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividerHeight:I

    sub-int/2addr p1, p3

    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mTopSelectionDividerTop:I

    mul-int/lit8 p3, p3, 0x2

    add-int/2addr p1, p3

    add-int/2addr p1, p2

    .line 883
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mBottomSelectionDividerBottom:I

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

    .line 889
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 890
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void

    .line 893
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 894
    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mAddSize:I

    goto :goto_0

    .line 896
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mTextContentSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 897
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/hozon/widget/NumberPicker;->mText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->NUMBER_CONTENT_DISTANCE:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/hozon/widget/NumberPicker;->mAddSize:I

    .line 900
    :goto_0
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mAddSize:I

    add-int/2addr v0, p1

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMaxWidth:I

    invoke-direct {p0, v0, v1}, Lcom/hozon/widget/NumberPicker;->makeMeasureSpec(II)I

    move-result v0

    .line 901
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMaxHeight:I

    invoke-direct {p0, p2, v1}, Lcom/hozon/widget/NumberPicker;->makeMeasureSpec(II)I

    move-result v1

    .line 902
    invoke-super {p0, v0, v1}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 904
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMinWidth:I

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v1

    invoke-direct {p0, v0, v1, p1}, Lcom/hozon/widget/NumberPicker;->resolveSizeAndStateRespectingMinSize(III)I

    move-result p1

    .line 905
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMinHeight:I

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v1

    invoke-direct {p0, v0, v1, p2}, Lcom/hozon/widget/NumberPicker;->resolveSizeAndStateRespectingMinSize(III)I

    move-result p2

    .line 906
    invoke-virtual {p0, p1, p2}, Landroid/widget/LinearLayout;->setMeasuredDimension(II)V

    return-void
.end method

.method public onResolveDrawables(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutDirection"
        }
    .end annotation

    .line 1685
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 1686
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setLayoutDirection(I)Z

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 989
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 992
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_1

    .line 993
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/NumberPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 995
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 996
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v3, :cond_6

    if-eq v0, v2, :cond_2

    goto/16 :goto_3

    .line 999
    :cond_2
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mIgnoreMoveEvents:Z

    if-eqz v0, :cond_3

    goto/16 :goto_3

    .line 1002
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 1003
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mScrollState:I

    if-eq v0, v3, :cond_4

    .line 1004
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mLastDownEventY:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-int v0, v0

    .line 1005
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mTouchSlop:I

    if-le v0, v1, :cond_5

    .line 1006
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->removeAllCallbacks()V

    .line 1007
    invoke-direct {p0, v3}, Lcom/hozon/widget/NumberPicker;->onScrollStateChange(I)V

    goto :goto_0

    .line 1010
    :cond_4
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mLastDownOrMoveEventY:F

    sub-float v0, p1, v0

    float-to-int v0, v0

    .line 1011
    invoke-virtual {p0, v1, v0}, Lcom/hozon/widget/NumberPicker;->scrollBy(II)V

    .line 1012
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    .line 1014
    :cond_5
    :goto_0
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mLastDownOrMoveEventY:F

    goto/16 :goto_3

    .line 1018
    :cond_6
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->removeBeginSoftInputCommand()V

    .line 1019
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->removeChangeCurrentByOneFromLongPress()V

    .line 1020
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mPressedStateHelper:Lcom/hozon/widget/NumberPicker$PressedStateHelper;

    invoke-virtual {v0}, Lcom/hozon/widget/NumberPicker$PressedStateHelper;->cancel()V

    .line 1021
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v4, 0x3e8

    .line 1022
    iget v5, p0, Lcom/hozon/widget/NumberPicker;->mMaximumFlingVelocity:I

    int-to-float v5, v5

    invoke-virtual {v0, v4, v5}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 1023
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    float-to-int v0, v0

    .line 1024
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v4

    iget v5, p0, Lcom/hozon/widget/NumberPicker;->mMinimumFlingVelocity:I

    if-le v4, v5, :cond_7

    .line 1025
    invoke-direct {p0, v0}, Lcom/hozon/widget/NumberPicker;->fling(I)V

    .line 1026
    invoke-direct {p0, v2}, Lcom/hozon/widget/NumberPicker;->onScrollStateChange(I)V

    goto :goto_2

    .line 1028
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    int-to-float v4, v0

    .line 1029
    iget v5, p0, Lcom/hozon/widget/NumberPicker;->mLastDownEventY:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    float-to-int v4, v4

    .line 1030
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/hozon/widget/NumberPicker;->mLastDownEventTime:J

    sub-long/2addr v5, v7

    .line 1031
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mTouchSlop:I

    if-gt v4, p1, :cond_a

    invoke-static {}, Landroid/view/ViewConfiguration;->getTapTimeout()I

    move-result p1

    add-int/lit8 p1, p1, 0x32

    int-to-long v7, p1

    cmp-long p1, v5, v7

    if-gez p1, :cond_a

    .line 1032
    iget-boolean p1, p0, Lcom/hozon/widget/NumberPicker;->mPerformClickOnTap:Z

    if-eqz p1, :cond_8

    .line 1033
    iput-boolean v1, p0, Lcom/hozon/widget/NumberPicker;->mPerformClickOnTap:Z

    .line 1034
    invoke-virtual {p0}, Lcom/hozon/widget/NumberPicker;->performClick()Z

    goto :goto_1

    .line 1036
    :cond_8
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    div-int/2addr v0, p1

    sget p1, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    sub-int/2addr v0, p1

    if-lez v0, :cond_9

    .line 1038
    invoke-direct {p0, v3}, Lcom/hozon/widget/NumberPicker;->changeValueByOne(Z)V

    .line 1039
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mPressedStateHelper:Lcom/hozon/widget/NumberPicker$PressedStateHelper;

    invoke-virtual {p1, v3}, Lcom/hozon/widget/NumberPicker$PressedStateHelper;->buttonTapped(I)V

    goto :goto_1

    :cond_9
    if-gez v0, :cond_b

    .line 1041
    invoke-direct {p0, v1}, Lcom/hozon/widget/NumberPicker;->changeValueByOne(Z)V

    .line 1042
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mPressedStateHelper:Lcom/hozon/widget/NumberPicker$PressedStateHelper;

    invoke-virtual {p1, v2}, Lcom/hozon/widget/NumberPicker$PressedStateHelper;->buttonTapped(I)V

    goto :goto_1

    .line 1046
    :cond_a
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->ensureScrollWheelAdjusted()Z

    .line 1048
    :cond_b
    :goto_1
    invoke-direct {p0, v1}, Lcom/hozon/widget/NumberPicker;->onScrollStateChange(I)V

    .line 1050
    :goto_2
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    const/4 p1, 0x0

    .line 1051
    iput-object p1, p0, Lcom/hozon/widget/NumberPicker;->mVelocityTracker:Landroid/view/VelocityTracker;

    :goto_3
    return v3

    :cond_c
    :goto_4
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 1327
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1328
    invoke-super {p0}, Landroid/widget/LinearLayout;->performClick()Z

    move-result v0

    return v0

    .line 1329
    :cond_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->performClick()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1330
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->showSoftInput()V

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public performLongClick()Z
    .locals 2

    .line 1337
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1338
    invoke-super {p0}, Landroid/widget/LinearLayout;->performLongClick()Z

    move-result v0

    return v0

    .line 1339
    :cond_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->performLongClick()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 1340
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->showSoftInput()V

    .line 1341
    iput-boolean v1, p0, Lcom/hozon/widget/NumberPicker;->mIgnoreMoveEvents:Z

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

    .line 1199
    iget-boolean p1, p0, Lcom/hozon/widget/NumberPicker;->mEnableScroll:Z

    if-nez p1, :cond_0

    const-string p1, "NumberPicker"

    const-string p2, "ignore scrollBy"

    .line 1200
    invoke-static {p1, p2}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1203
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndices:[I

    .line 1204
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    .line 1205
    iget-boolean v1, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

    if-nez v1, :cond_1

    if-lez p2, :cond_1

    sget v1, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget v1, p1, v1

    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    if-gt v1, v2, :cond_1

    .line 1206
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mInitialScrollOffset:I

    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    return-void

    .line 1209
    :cond_1
    iget-boolean v1, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

    if-nez v1, :cond_2

    if-gez p2, :cond_2

    sget v1, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget v1, p1, v1

    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    if-lt v1, v2, :cond_2

    .line 1210
    iget p1, p0, Lcom/hozon/widget/NumberPicker;->mInitialScrollOffset:I

    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    return-void

    .line 1213
    :cond_2
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    add-int/2addr v1, p2

    iput v1, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    .line 1214
    :cond_3
    :goto_0
    iget p2, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mInitialScrollOffset:I

    sub-int v1, p2, v1

    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mSelectorTextGapHeight:I

    const/4 v3, 0x1

    if-le v1, v2, :cond_4

    .line 1215
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    sub-int/2addr p2, v1

    iput p2, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    .line 1216
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->decrementSelectorIndices([I)V

    .line 1217
    sget p2, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget p2, p1, p2

    invoke-direct {p0, p2, v3}, Lcom/hozon/widget/NumberPicker;->setValueInternal(IZ)V

    .line 1218
    iget-boolean p2, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

    if-nez p2, :cond_3

    sget p2, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget p2, p1, p2

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    if-gt p2, v1, :cond_3

    .line 1219
    iget p2, p0, Lcom/hozon/widget/NumberPicker;->mInitialScrollOffset:I

    iput p2, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    goto :goto_0

    .line 1222
    :cond_4
    :goto_1
    iget p2, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mInitialScrollOffset:I

    sub-int v1, p2, v1

    iget v2, p0, Lcom/hozon/widget/NumberPicker;->mSelectorTextGapHeight:I

    neg-int v2, v2

    if-ge v1, v2, :cond_5

    .line 1223
    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorElementHeight:I

    add-int/2addr p2, v1

    iput p2, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    .line 1224
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker;->incrementSelectorIndices([I)V

    .line 1225
    sget p2, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget p2, p1, p2

    invoke-direct {p0, p2, v3}, Lcom/hozon/widget/NumberPicker;->setValueInternal(IZ)V

    .line 1226
    iget-boolean p2, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheel:Z

    if-nez p2, :cond_4

    sget p2, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    aget p2, p1, p2

    iget v1, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    if-lt p2, v1, :cond_4

    .line 1227
    iget p2, p0, Lcom/hozon/widget/NumberPicker;->mInitialScrollOffset:I

    iput p2, p0, Lcom/hozon/widget/NumberPicker;->mCurrentScrollOffset:I

    goto :goto_1

    :cond_5
    if-eq v0, p2, :cond_6

    const/4 p1, 0x0

    .line 1231
    invoke-virtual {p0, p1, p2, p1, v0}, Landroid/widget/LinearLayout;->onScrollChanged(IIII)V

    :cond_6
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

    .line 1592
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mDisplayedValues:[Ljava/lang/String;

    if-ne v0, p1, :cond_0

    return-void

    .line 1595
    :cond_0
    iput-object p1, p0, Lcom/hozon/widget/NumberPicker;->mDisplayedValues:[Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 1598
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    const v0, 0x80001

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setRawInputType(I)V

    goto :goto_0

    .line 1600
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setRawInputType(I)V

    .line 1602
    :goto_0
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateInputTextView()Z

    .line 1603
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->initializeSelectorWheelIndices()V

    .line 1604
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->tryComputeMaxWidth()V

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

    .line 1187
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 1188
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_0

    .line 1189
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mIncrementButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 1191
    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/NumberPicker;->mHasSelectorWheel:Z

    if-nez v0, :cond_1

    .line 1192
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mDecrementButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 1194
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    return-void
.end method

.method public setFormatter(Lcom/hozon/widget/NumberPicker$Formatter;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "formatter"
        }
    .end annotation

    .line 1285
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mFormatter:Lcom/hozon/widget/NumberPicker$Formatter;

    if-ne p1, v0, :cond_0

    return-void

    .line 1288
    :cond_0
    iput-object p1, p0, Lcom/hozon/widget/NumberPicker;->mFormatter:Lcom/hozon/widget/NumberPicker$Formatter;

    .line 1289
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->initializeSelectorWheelIndices()V

    .line 1290
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateInputTextView()Z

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

    .line 1523
    sput p1, Lcom/hozon/widget/NumberPicker;->SELECTOR_WHEEL_ITEM_COUNT:I

    .line 1524
    div-int/lit8 v0, p1, 0x2

    sput v0, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    const/4 v0, 0x3

    if-ge p1, v0, :cond_0

    .line 1526
    sput v0, Lcom/hozon/widget/NumberPicker;->SELECTOR_WHEEL_ITEM_COUNT:I

    const/4 p1, 0x1

    .line 1527
    sput p1, Lcom/hozon/widget/NumberPicker;->SELECTOR_MIDDLE_ITEM_INDEX:I

    .line 1529
    :cond_0
    sget p1, Lcom/hozon/widget/NumberPicker;->SELECTOR_WHEEL_ITEM_COUNT:I

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/hozon/widget/NumberPicker;->mSelectorIndices:[I

    .line 1531
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->initializeSelectorWheelIndices()V

    .line 1532
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 1533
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

    .line 1556
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-ltz p1, :cond_2

    .line 1562
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mMaxValue:I

    .line 1563
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    if-ge p1, v0, :cond_1

    .line 1564
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    .line 1566
    :cond_1
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateWrapSelectorWheel()V

    .line 1567
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->initializeSelectorWheelIndices()V

    .line 1568
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateInputTextView()Z

    .line 1569
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->tryComputeMaxWidth()V

    .line 1570
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void

    .line 1560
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

    .line 1505
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-ltz p1, :cond_2

    .line 1511
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mMinValue:I

    .line 1512
    iget v0, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    if-le p1, v0, :cond_1

    .line 1513
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mValue:I

    .line 1515
    :cond_1
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateWrapSelectorWheel()V

    .line 1516
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->initializeSelectorWheelIndices()V

    .line 1517
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateInputTextView()Z

    .line 1518
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->tryComputeMaxWidth()V

    .line 1519
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void

    .line 1509
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "minValue must be >= 0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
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

    .line 1473
    iput-wide p1, p0, Lcom/hozon/widget/NumberPicker;->mLongPressUpdateInterval:J

    return-void
.end method

.method public setOnScrollListener(Lcom/hozon/widget/NumberPicker$OnScrollListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onScrollListener"
        }
    .end annotation

    .line 1270
    iput-object p1, p0, Lcom/hozon/widget/NumberPicker;->mOnScrollListener:Lcom/hozon/widget/NumberPicker$OnScrollListener;

    return-void
.end method

.method public setOnValueChangedListener(Lcom/hozon/widget/NumberPicker$OnValueChangeListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onValueChangedListener"
        }
    .end annotation

    .line 1261
    iput-object p1, p0, Lcom/hozon/widget/NumberPicker;->mOnValueChangeListener:Lcom/hozon/widget/NumberPicker$OnValueChangeListener;

    return-void
.end method

.method public setSelectionDividerHeight(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 1629
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->mSelectionDividerHeight:I

    .line 1630
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setTextColor(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 1806
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1807
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1808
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

    .line 818
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->textColorNormal:I

    .line 819
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setTextColorNormalResId(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "textColorNormalResId"
        }
    .end annotation

    .line 834
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->textColorNormalResId:I

    .line 835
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

    .line 826
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->textColorSelected:I

    .line 827
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setTextColorSelectedResId(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "textColorSelectedResId"
        }
    .end annotation

    .line 842
    iput p1, p0, Lcom/hozon/widget/NumberPicker;->textColorSelectedResId:I

    .line 843
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setTextSize(F)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 1825
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1826
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker;->mInputText:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 1827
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

    .line 1322
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/NumberPicker;->setValueInternal(IZ)V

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

    .line 1445
    iput-boolean p1, p0, Lcom/hozon/widget/NumberPicker;->mWrapSelectorWheelPreferred:Z

    .line 1446
    invoke-direct {p0}, Lcom/hozon/widget/NumberPicker;->updateWrapSelectorWheel()V

    return-void
.end method
