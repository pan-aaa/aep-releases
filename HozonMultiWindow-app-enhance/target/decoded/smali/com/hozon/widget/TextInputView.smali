.class public Lcom/hozon/widget/TextInputView;
.super Landroid/widget/FrameLayout;
.source "TextInputView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/TextInputView$PasswordCharSequence;,
        Lcom/hozon/widget/TextInputView$BiggerDotPasswordTransformationMethod;
    }
.end annotation


# static fields
.field private static final ANIMATION_DURATION:I = 0xc8

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final MODE_BUTTON:I

.field private final MODE_ICON:I

.field private isKeepEditTextCenter:Z

.field private mDisplayLocale:Ljava/util/Locale;

.field private mDrawableLeftResId:I

.field private mDrawablePadding:I

.field private mDrawableRightResId:I

.field mEditText:Landroid/widget/EditText;

.field private mEditTextBgResId:I

.field private final mEditTextErrorBgResId:I

.field private final mEditTextNormalBgResId:I

.field private final mEditTextRightBgResId:I

.field private mEditTextTextColorResId:I

.field private mEnable:Z

.field private mErrorShow:Z

.field private mErrorShown:Z

.field private final mErrorTextColorResId:I

.field mErrorView:Landroid/widget/TextView;

.field private mHint:Ljava/lang/String;

.field private mHintTextColorResId:I

.field private mIconLeftHeight:I

.field private mIconLeftWidth:I

.field private mInputIcon:Landroid/widget/ImageView;

.field private mInputIconResId:I

.field private mInputTypeVisible:Z

.field private mInputVisibleResId:I

.field private mIvInputVisible:Landroid/widget/ImageView;

.field private final mNormalTextColorResId:I

.field private mRightButtonView:Landroid/view/View;

.field private mRightDisplayMode:I

.field private mRightIconView:Landroid/view/View;

.field private mRightImage:Landroid/widget/ImageView;

.field private mRightImageVisible:Z

.field private mRightOnClickListener:Landroid/view/View$OnClickListener;

.field private mRightTextButton:Landroid/widget/Button;

.field private mTextColor:I

.field private mTextCursorResId:I

.field private mTextSize:I

.field private selectedInputType:I

.field private unSelectedInputType:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    const-class v0, Lcom/hozon/widget/TextInputView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozon/widget/TextInputView;->TAG:Ljava/lang/String;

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

    .line 89
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/TextInputView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    const/4 v0, 0x0

    .line 93
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/TextInputView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 97
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/TextInputView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 2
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

    .line 101
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p3, 0x0

    .line 43
    iput p3, p0, Lcom/hozon/widget/TextInputView;->mDrawableLeftResId:I

    .line 44
    iput p3, p0, Lcom/hozon/widget/TextInputView;->mDrawableRightResId:I

    .line 45
    iput p3, p0, Lcom/hozon/widget/TextInputView;->mInputIconResId:I

    .line 46
    sget p4, Lcom/hozon/R$drawable;->ic_visible_selector:I

    iput p4, p0, Lcom/hozon/widget/TextInputView;->mInputVisibleResId:I

    .line 47
    sget p4, Lcom/hozon/R$drawable;->bg_input_selector:I

    iput p4, p0, Lcom/hozon/widget/TextInputView;->mEditTextBgResId:I

    .line 48
    iput p4, p0, Lcom/hozon/widget/TextInputView;->mEditTextNormalBgResId:I

    .line 49
    sget p4, Lcom/hozon/R$drawable;->bg_input_error:I

    iput p4, p0, Lcom/hozon/widget/TextInputView;->mEditTextErrorBgResId:I

    .line 50
    sget p4, Lcom/hozon/R$drawable;->bg_input_right:I

    iput p4, p0, Lcom/hozon/widget/TextInputView;->mEditTextRightBgResId:I

    .line 51
    sget p4, Lcom/hozon/R$color;->color_error:I

    iput p4, p0, Lcom/hozon/widget/TextInputView;->mErrorTextColorResId:I

    .line 52
    sget p4, Lcom/hozon/R$color;->color_edit_text_text:I

    iput p4, p0, Lcom/hozon/widget/TextInputView;->mNormalTextColorResId:I

    .line 53
    iput p4, p0, Lcom/hozon/widget/TextInputView;->mEditTextTextColorResId:I

    .line 54
    sget p4, Lcom/hozon/R$drawable;->edittext_cursor:I

    iput p4, p0, Lcom/hozon/widget/TextInputView;->mTextCursorResId:I

    .line 55
    sget p4, Lcom/hozon/R$color;->color_edit_text_hint:I

    iput p4, p0, Lcom/hozon/widget/TextInputView;->mHintTextColorResId:I

    .line 58
    iput-boolean p3, p0, Lcom/hozon/widget/TextInputView;->mErrorShow:Z

    .line 60
    new-instance p4, Lcom/hozon/widget/TextInputView$1;

    invoke-direct {p4, p0}, Lcom/hozon/widget/TextInputView$1;-><init>(Lcom/hozon/widget/TextInputView;)V

    iput-object p4, p0, Lcom/hozon/widget/TextInputView;->mRightOnClickListener:Landroid/view/View$OnClickListener;

    .line 69
    iput-boolean p3, p0, Lcom/hozon/widget/TextInputView;->isKeepEditTextCenter:Z

    .line 72
    iput-boolean p3, p0, Lcom/hozon/widget/TextInputView;->mInputTypeVisible:Z

    const/16 p4, 0x81

    .line 73
    iput p4, p0, Lcom/hozon/widget/TextInputView;->unSelectedInputType:I

    const/16 p4, 0x91

    .line 74
    iput p4, p0, Lcom/hozon/widget/TextInputView;->selectedInputType:I

    .line 83
    iput p3, p0, Lcom/hozon/widget/TextInputView;->MODE_ICON:I

    const/4 p4, 0x1

    .line 84
    iput p4, p0, Lcom/hozon/widget/TextInputView;->MODE_BUTTON:I

    .line 86
    iput-boolean p4, p0, Lcom/hozon/widget/TextInputView;->mRightImageVisible:Z

    .line 102
    invoke-virtual {p0, p3}, Landroid/widget/FrameLayout;->setWillNotDraw(Z)V

    .line 103
    invoke-virtual {p0, p4}, Landroid/widget/FrameLayout;->setAddStatesFromChildren(Z)V

    .line 104
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/hozon/R$styleable;->TextInputView:[I

    invoke-virtual {v0, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    .line 108
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget-object p1, p1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    iput-object p1, p0, Lcom/hozon/widget/TextInputView;->mDisplayLocale:Ljava/util/Locale;

    .line 109
    sget p1, Lcom/hozon/R$styleable;->TextInputView_hint:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/TextInputView;->mHint:Ljava/lang/String;

    .line 110
    sget p1, Lcom/hozon/R$styleable;->TextInputView_icon_left_width:I

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->edit_icon_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TextInputView;->mIconLeftWidth:I

    .line 111
    sget p1, Lcom/hozon/R$styleable;->TextInputView_icon_left_height:I

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->edit_icon_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TextInputView;->mIconLeftHeight:I

    .line 112
    sget p1, Lcom/hozon/R$styleable;->TextInputView_drawable_left:I

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TextInputView;->mDrawableLeftResId:I

    .line 113
    sget p1, Lcom/hozon/R$styleable;->TextInputView_rightDisplayMode:I

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TextInputView;->mRightDisplayMode:I

    .line 114
    sget p1, Lcom/hozon/R$styleable;->TextInputView_enable:I

    invoke-virtual {p2, p1, p4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozon/widget/TextInputView;->mEnable:Z

    .line 115
    sget p1, Lcom/hozon/R$styleable;->TextInputView_drawable_right:I

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TextInputView;->mDrawableRightResId:I

    if-nez p1, :cond_1

    .line 117
    sget p1, Lcom/hozon/R$drawable;->ic_edit_input_wrong:I

    iput p1, p0, Lcom/hozon/widget/TextInputView;->mDrawableRightResId:I

    .line 119
    :cond_1
    sget p1, Lcom/hozon/R$styleable;->TextInputView_drawable_padding:I

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TextInputView;->mDrawablePadding:I

    .line 120
    sget p1, Lcom/hozon/R$styleable;->TextInputView_text_size:I

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p4, Lcom/hozon/R$dimen;->body_medium:I

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p3

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p1, p3

    float-to-int p1, p1

    iput p1, p0, Lcom/hozon/widget/TextInputView;->mTextSize:I

    .line 121
    sget p1, Lcom/hozon/R$styleable;->TextInputView_text_color:I

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p4, Lcom/hozon/R$color;->text_color_gray_100:I

    const/4 v0, 0x0

    invoke-virtual {p3, p4, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p3

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TextInputView;->mTextColor:I

    .line 122
    invoke-direct {p0}, Lcom/hozon/widget/TextInputView;->initView()V

    .line 123
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/TextInputView;)Landroid/widget/ImageView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozon/widget/TextInputView;)I
    .locals 0

    .line 34
    iget p0, p0, Lcom/hozon/widget/TextInputView;->mDrawableRightResId:I

    return p0
.end method

.method static synthetic access$200(Lcom/hozon/widget/TextInputView;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/hozon/widget/TextInputView;->mInputTypeVisible:Z

    return p0
.end method

.method static synthetic access$300(Lcom/hozon/widget/TextInputView;)Landroid/widget/ImageView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozon/widget/TextInputView;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/hozon/widget/TextInputView;->mRightOnClickListener:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozon/widget/TextInputView;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/hozon/widget/TextInputView;->mRightImageVisible:Z

    return p0
.end method

.method static synthetic access$600(Lcom/hozon/widget/TextInputView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/hozon/widget/TextInputView;->updateEditTextPadding()V

    return-void
.end method

.method static synthetic access$700(Lcom/hozon/widget/TextInputView;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/hozon/widget/TextInputView;->isKeepEditTextCenter:Z

    return p0
.end method

.method private initView()V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UseCompatLoadingForDrawables"
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/hozon/R$layout;->view_input_text:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 129
    sget v1, Lcom/hozon/R$id;->et_input:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    .line 130
    sget v1, Lcom/hozon/R$id;->iv_input_visible:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    .line 131
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mHint:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 132
    new-instance v1, Landroid/text/SpannableStringBuilder;

    const-string v2, "   "

    invoke-direct {v1, v2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 133
    iget-object v2, p0, Lcom/hozon/widget/TextInputView;->mHint:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 134
    iget-object v2, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 136
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mDisplayLocale:Ljava/util/Locale;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u4e2d\u6587"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mDisplayLocale:Ljava/util/Locale;

    .line 137
    invoke-virtual {v1}, Ljava/util/Locale;->getDisplayCountry()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u4e2d\u56fd"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 138
    :cond_1
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    new-instance v2, Ljava/util/Locale;

    const-string v3, "English"

    invoke-direct {v2, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextLocale(Ljava/util/Locale;)V

    .line 140
    :cond_2
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    iget-boolean v2, p0, Lcom/hozon/widget/TextInputView;->mEnable:Z

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 141
    iget v1, p0, Lcom/hozon/widget/TextInputView;->mDrawableLeftResId:I

    if-eqz v1, :cond_3

    .line 142
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/hozon/widget/TextInputView;->mDrawableLeftResId:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/hozon/widget/TextInputView;->setDrawableLeft(Landroid/graphics/drawable/Drawable;)V

    .line 144
    :cond_3
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    iget v2, p0, Lcom/hozon/widget/TextInputView;->mTextSize:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 145
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    iget v2, p0, Lcom/hozon/widget/TextInputView;->mTextColor:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 146
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    new-instance v2, Lcom/hozon/widget/-$$Lambda$TextInputView$Pz34OAqY_yvtaRJL-6pih_Y-zog;

    invoke-direct {v2, p0}, Lcom/hozon/widget/-$$Lambda$TextInputView$Pz34OAqY_yvtaRJL-6pih_Y-zog;-><init>(Lcom/hozon/widget/TextInputView;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 153
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    new-instance v2, Lcom/hozon/widget/TextInputView$2;

    invoke-direct {v2, p0}, Lcom/hozon/widget/TextInputView$2;-><init>(Lcom/hozon/widget/TextInputView;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 180
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    new-instance v2, Lcom/hozon/widget/-$$Lambda$TextInputView$UspyQXtxH0DCMxUlPbTyNzQCCK4;

    invoke-direct {v2, p0}, Lcom/hozon/widget/-$$Lambda$TextInputView$UspyQXtxH0DCMxUlPbTyNzQCCK4;-><init>(Lcom/hozon/widget/TextInputView;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 190
    sget v1, Lcom/hozon/R$id;->tv_error:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    .line 191
    sget v1, Lcom/hozon/R$id;->iv_input_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/hozon/widget/TextInputView;->mInputIcon:Landroid/widget/ImageView;

    .line 192
    sget v1, Lcom/hozon/R$id;->right_icon_layout:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/hozon/widget/TextInputView;->mRightIconView:Landroid/view/View;

    .line 193
    sget v1, Lcom/hozon/R$id;->right_text_layout:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/hozon/widget/TextInputView;->mRightButtonView:Landroid/view/View;

    .line 194
    sget v2, Lcom/hozon/R$id;->right_text_btn:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/hozon/widget/TextInputView;->mRightTextButton:Landroid/widget/Button;

    .line 195
    iget v1, p0, Lcom/hozon/widget/TextInputView;->mRightDisplayMode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    .line 196
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mRightIconView:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 197
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mRightButtonView:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 198
    sget v1, Lcom/hozon/R$id;->iv_right_input:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    .line 199
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    new-instance v2, Lcom/hozon/widget/-$$Lambda$TextInputView$I43qK2IkwBdECudJw8h5kUgWl2A;

    invoke-direct {v2, p0}, Lcom/hozon/widget/-$$Lambda$TextInputView$I43qK2IkwBdECudJw8h5kUgWl2A;-><init>(Lcom/hozon/widget/TextInputView;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 201
    :cond_4
    sget v1, Lcom/hozon/R$id;->iv_input:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    .line 203
    :goto_0
    iget v1, p0, Lcom/hozon/widget/TextInputView;->mDrawableRightResId:I

    if-eqz v1, :cond_5

    .line 204
    iget-object v2, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 206
    :cond_5
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/hozon/widget/TextInputView;->mRightOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 207
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private isLaidOut(Landroid/view/View;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 430
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private refreshResource()V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UseCompatLoadingForColorStateLists",
            "UseCompatLoadingForDrawables"
        }
    .end annotation

    .line 479
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundResource(I)V

    .line 480
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    iget v1, p0, Lcom/hozon/widget/TextInputView;->mEditTextBgResId:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundResource(I)V

    .line 481
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/hozon/widget/TextInputView;->mEditTextTextColorResId:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 482
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    .line 483
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/hozon/widget/TextInputView;->mTextCursorResId:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextCursorDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 485
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/hozon/widget/TextInputView;->mHintTextColorResId:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(Landroid/content/res/ColorStateList;)V

    .line 486
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/hozon/widget/TextInputView;->mDrawableRightResId:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 487
    iget v0, p0, Lcom/hozon/widget/TextInputView;->mInputIconResId:I

    if-eqz v0, :cond_1

    .line 488
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mInputIcon:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/hozon/widget/TextInputView;->mInputIconResId:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 490
    :cond_1
    iget v0, p0, Lcom/hozon/widget/TextInputView;->mDrawableLeftResId:I

    if-eqz v0, :cond_2

    .line 491
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/hozon/widget/TextInputView;->mDrawableLeftResId:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozon/widget/TextInputView;->setDrawableLeft(Landroid/graphics/drawable/Drawable;)V

    .line 493
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/hozon/widget/TextInputView;->mInputVisibleResId:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private setError(Ljava/lang/CharSequence;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "error",
            "animate"
        }
    .end annotation

    .line 315
    iget v0, p0, Lcom/hozon/widget/TextInputView;->mEditTextErrorBgResId:I

    iput v0, p0, Lcom/hozon/widget/TextInputView;->mEditTextBgResId:I

    .line 316
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setBackgroundResource(I)V

    .line 317
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 318
    iget v0, p0, Lcom/hozon/widget/TextInputView;->mErrorTextColorResId:I

    iput v0, p0, Lcom/hozon/widget/TextInputView;->mEditTextTextColorResId:I

    .line 319
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v3, p0, Lcom/hozon/widget/TextInputView;->mEditTextTextColorResId:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 320
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    new-instance v2, Lcom/hozon/widget/TextInputView$3;

    invoke-direct {v2, p0}, Lcom/hozon/widget/TextInputView$3;-><init>(Lcom/hozon/widget/TextInputView;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 327
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/hozon/widget/TextInputView;->mErrorShown:Z

    .line 328
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 329
    iget-boolean v0, p0, Lcom/hozon/widget/TextInputView;->mErrorShown:Z

    const-wide/16 v2, 0xc8

    const/4 v4, 0x0

    if-eqz v0, :cond_2

    .line 330
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 p1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_1

    .line 333
    iget-object p2, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getAlpha()F

    move-result p2

    cmpl-float p2, p2, p1

    if-nez p2, :cond_0

    .line 334
    iget-object p2, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 336
    :cond_0
    iget-object p2, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lcom/hozon/widget/TextInputView$4;

    invoke-direct {p2, p0}, Lcom/hozon/widget/TextInputView$4;-><init>(Lcom/hozon/widget/TextInputView;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 341
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_1

    .line 343
    :cond_1
    iget-object p2, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_1

    .line 346
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_5

    if-eqz p2, :cond_3

    .line 348
    iget-object p2, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance v0, Lcom/hozon/widget/TextInputView$5;

    invoke-direct {v0, p0, p1}, Lcom/hozon/widget/TextInputView$5;-><init>(Lcom/hozon/widget/TextInputView;Ljava/lang/CharSequence;)V

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 354
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_1

    .line 356
    :cond_3
    iget-object p2, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 357
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    iget-boolean p2, p0, Lcom/hozon/widget/TextInputView;->isKeepEditTextCenter:Z

    if-eqz p2, :cond_4

    const/4 p2, 0x4

    goto :goto_0

    :cond_4
    const/16 p2, 0x8

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_5
    :goto_1
    return-void
.end method

.method private setInputType(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "select"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 280
    iget p1, p0, Lcom/hozon/widget/TextInputView;->selectedInputType:I

    invoke-virtual {p0, p1}, Lcom/hozon/widget/TextInputView;->setInputType(I)V

    goto :goto_0

    .line 282
    :cond_0
    iget p1, p0, Lcom/hozon/widget/TextInputView;->unSelectedInputType:I

    invoke-virtual {p0, p1}, Lcom/hozon/widget/TextInputView;->setInputType(I)V

    :goto_0
    return-void
.end method

.method private updateEditTextPadding()V
    .locals 4

    .line 460
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->dp_8:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    .line 462
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mRightButtonView:Landroid/view/View;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    .line 463
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mRightButtonView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    goto :goto_0

    .line 465
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mRightIconView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->dp_8:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 467
    :goto_0
    iget-object v2, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    add-int/2addr v1, v0

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3, v1, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    return-void
.end method


# virtual methods
.method public cleanErrorState()V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UseCompatLoadingForColorStateLists"
        }
    .end annotation

    .line 365
    iget-boolean v0, p0, Lcom/hozon/widget/TextInputView;->mErrorShow:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 366
    iput-boolean v0, p0, Lcom/hozon/widget/TextInputView;->mErrorShow:Z

    .line 367
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    iget v1, p0, Lcom/hozon/widget/TextInputView;->mDrawableRightResId:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 368
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/hozon/widget/TextInputView;->isKeepEditTextCenter:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 369
    iget v0, p0, Lcom/hozon/widget/TextInputView;->mNormalTextColorResId:I

    iput v0, p0, Lcom/hozon/widget/TextInputView;->mEditTextTextColorResId:I

    .line 370
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/hozon/widget/TextInputView;->mEditTextTextColorResId:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 371
    iget v0, p0, Lcom/hozon/widget/TextInputView;->mEditTextNormalBgResId:I

    iput v0, p0, Lcom/hozon/widget/TextInputView;->mEditTextBgResId:I

    .line 372
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setBackgroundResource(I)V

    :cond_1
    return-void
.end method

.method public getEditText()Landroid/widget/EditText;
    .locals 1

    .line 391
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    return-object v0
.end method

.method public getErrorView()Landroid/widget/TextView;
    .locals 1

    .line 387
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    return-object v0
.end method

.method public getInputIcon()Landroid/widget/ImageView;
    .locals 1

    .line 255
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mInputIcon:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getInputText()Ljava/lang/String;
    .locals 1

    .line 442
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRightImage()Landroid/widget/ImageView;
    .locals 1

    .line 395
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getRightTextButton()Landroid/widget/Button;
    .locals 1

    .line 405
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mRightTextButton:Landroid/widget/Button;

    return-object v0
.end method

.method public isEnable()Z
    .locals 1

    .line 211
    iget-boolean v0, p0, Lcom/hozon/widget/TextInputView;->mEnable:Z

    return v0
.end method

.method public synthetic lambda$initView$0$TextInputView(Landroid/view/View;Z)V
    .locals 3

    .line 147
    iget-boolean p1, p0, Lcom/hozon/widget/TextInputView;->mInputTypeVisible:Z

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_2

    .line 148
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    if-nez p2, :cond_1

    iget-object v2, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v2, v0

    :goto_1
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 150
    :cond_2
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    iget-boolean v2, p0, Lcom/hozon/widget/TextInputView;->mRightImageVisible:Z

    if-eqz v2, :cond_3

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 151
    invoke-direct {p0}, Lcom/hozon/widget/TextInputView;->updateEditTextPadding()V

    return-void
.end method

.method public synthetic lambda$initView$1$TextInputView(Landroid/view/View;)V
    .locals 1

    .line 181
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->isSelected()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 182
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->isSelected()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/hozon/widget/TextInputView;->setInputType(Z)V

    .line 183
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->isSelected()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 184
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/HideReturnsTransformationMethod;->getInstance()Landroid/text/method/HideReturnsTransformationMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    goto :goto_0

    .line 186
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    new-instance v0, Lcom/hozon/widget/TextInputView$BiggerDotPasswordTransformationMethod;

    invoke-direct {v0, p0}, Lcom/hozon/widget/TextInputView$BiggerDotPasswordTransformationMethod;-><init>(Lcom/hozon/widget/TextInputView;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 188
    :goto_0
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method public synthetic lambda$initView$2$TextInputView()V
    .locals 0

    .line 199
    invoke-direct {p0}, Lcom/hozon/widget/TextInputView;->updateEditTextPadding()V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UseCompatLoadingForColorStateLists",
            "UseCompatLoadingForDrawables"
        }
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 473
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 474
    invoke-direct {p0}, Lcom/hozon/widget/TextInputView;->refreshResource()V

    return-void
.end method

.method public setDrawableLeft(Landroid/graphics/drawable/Drawable;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "left"
        }
    .end annotation

    .line 449
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 453
    iget v0, p0, Lcom/hozon/widget/TextInputView;->mIconLeftWidth:I

    iget v1, p0, Lcom/hozon/widget/TextInputView;->mIconLeftHeight:I

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 455
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, v1, v1}, Landroid/widget/EditText;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 456
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    iget v0, p0, Lcom/hozon/widget/TextInputView;->mDrawablePadding:I

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setCompoundDrawablePadding(I)V

    return-void
.end method

.method public setEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 215
    iput-boolean p1, p0, Lcom/hozon/widget/TextInputView;->mEnable:Z

    .line 216
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    return-void
.end method

.method public setError(Ljava/lang/CharSequence;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "error"
        }
    .end annotation

    const/4 v0, 0x1

    .line 310
    iput-boolean v0, p0, Lcom/hozon/widget/TextInputView;->mErrorShow:Z

    .line 311
    invoke-direct {p0, p0}, Lcom/hozon/widget/TextInputView;->isLaidOut(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/TextInputView;->setError(Ljava/lang/CharSequence;Z)V

    return-void
.end method

.method public setErrorBackground(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isError"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 415
    iget p1, p0, Lcom/hozon/widget/TextInputView;->mEditTextErrorBgResId:I

    iput p1, p0, Lcom/hozon/widget/TextInputView;->mEditTextBgResId:I

    goto :goto_0

    .line 417
    :cond_0
    iget p1, p0, Lcom/hozon/widget/TextInputView;->mEditTextNormalBgResId:I

    iput p1, p0, Lcom/hozon/widget/TextInputView;->mEditTextBgResId:I

    .line 419
    :goto_0
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    iget v0, p0, Lcom/hozon/widget/TextInputView;->mEditTextBgResId:I

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setBackgroundResource(I)V

    return-void
.end method

.method public setInputIconResource(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 264
    iput p1, p0, Lcom/hozon/widget/TextInputView;->mInputIconResId:I

    .line 265
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mInputIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public setInputRight()V
    .locals 2

    const/4 v0, 0x0

    .line 380
    invoke-virtual {p0, v0}, Lcom/hozon/widget/TextInputView;->setRightClickEnable(Z)V

    .line 381
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/hozon/widget/TextInputView;->isKeepEditTextCenter:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 382
    iget v0, p0, Lcom/hozon/widget/TextInputView;->mEditTextRightBgResId:I

    iput v0, p0, Lcom/hozon/widget/TextInputView;->mEditTextBgResId:I

    .line 383
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setBackgroundResource(I)V

    return-void
.end method

.method public setInputType(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inputType"
        }
    .end annotation

    .line 272
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    return-void
.end method

.method public setInputTypeVisible()V
    .locals 2

    const/4 v0, 0x1

    .line 223
    iput-boolean v0, p0, Lcom/hozon/widget/TextInputView;->mInputTypeVisible:Z

    .line 224
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->isFocused()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 225
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isSelected()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/hozon/widget/TextInputView;->setInputType(Z)V

    .line 226
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mHint:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 227
    new-instance v0, Landroid/text/SpannableStringBuilder;

    const-string v1, " "

    invoke-direct {v0, v1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 228
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mHint:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 229
    iget-object v1, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 231
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isSelected()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 232
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/HideReturnsTransformationMethod;->getInstance()Landroid/text/method/HideReturnsTransformationMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    goto :goto_2

    .line 234
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    new-instance v1, Lcom/hozon/widget/TextInputView$BiggerDotPasswordTransformationMethod;

    invoke-direct {v1, p0}, Lcom/hozon/widget/TextInputView$BiggerDotPasswordTransformationMethod;-><init>(Lcom/hozon/widget/TextInputView;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    :goto_2
    return-void
.end method

.method public setInputTypeVisible(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inputTypeUnVisible",
            "inputTypeVisible"
        }
    .end annotation

    const/4 v0, 0x1

    .line 291
    iput-boolean v0, p0, Lcom/hozon/widget/TextInputView;->mInputTypeVisible:Z

    .line 292
    iput p1, p0, Lcom/hozon/widget/TextInputView;->unSelectedInputType:I

    .line 293
    iput p2, p0, Lcom/hozon/widget/TextInputView;->selectedInputType:I

    .line 294
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->isFocused()Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/16 p2, 0x8

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 295
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->isSelected()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/hozon/widget/TextInputView;->setInputType(Z)V

    return-void
.end method

.method public setInputTypeVisibleSelect(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "select"
        }
    .end annotation

    .line 302
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mIvInputVisible:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 303
    invoke-direct {p0, p1}, Lcom/hozon/widget/TextInputView;->setInputType(Z)V

    return-void
.end method

.method public setKeepEditTextCenter(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keep"
        }
    .end annotation

    .line 242
    iput-boolean p1, p0, Lcom/hozon/widget/TextInputView;->isKeepEditTextCenter:Z

    if-eqz p1, :cond_0

    .line 244
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingTop()I

    move-result v0

    add-int/lit8 v0, v0, 0x32

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingBottom()I

    move-result v2

    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 245
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    .line 246
    iget-object p1, p0, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public setRightClickEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rightClickEnable"
        }
    .end annotation

    .line 426
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    return-void
.end method

.method public setRightImageVisible(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isVisible"
        }
    .end annotation

    .line 399
    iput-boolean p1, p0, Lcom/hozon/widget/TextInputView;->mRightImageVisible:Z

    .line 400
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 401
    invoke-direct {p0}, Lcom/hozon/widget/TextInputView;->updateEditTextPadding()V

    return-void
.end method

.method public setRightOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rightOnClickListener"
        }
    .end annotation

    .line 437
    iput-object p1, p0, Lcom/hozon/widget/TextInputView;->mRightOnClickListener:Landroid/view/View$OnClickListener;

    .line 438
    iget-object v0, p0, Lcom/hozon/widget/TextInputView;->mRightImage:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
