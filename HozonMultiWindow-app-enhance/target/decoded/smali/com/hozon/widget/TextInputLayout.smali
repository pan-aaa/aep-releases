.class public Lcom/hozon/widget/TextInputLayout;
.super Landroid/widget/LinearLayout;
.source "TextInputLayout.java"


# static fields
.field private static final ANIMATION_DURATION:I = 0xc8


# instance fields
.field private mBtClear:Landroid/widget/ImageView;

.field mEditText:Landroid/widget/EditText;

.field private mEnable:Z

.field private mErrorShow:Z

.field private mHint:Ljava/lang/String;

.field private mInputTypeVisible:Z

.field private mIvInputVisible:Landroid/widget/ImageView;

.field private selectedInputType:I

.field private unSelectedInputType:I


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

    .line 32
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/TextInputLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 36
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/TextInputLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 40
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/TextInputLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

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

    .line 44
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x0

    .line 22
    iput-boolean p1, p0, Lcom/hozon/widget/TextInputLayout;->mErrorShow:Z

    .line 27
    iput-boolean p1, p0, Lcom/hozon/widget/TextInputLayout;->mInputTypeVisible:Z

    const/16 p3, 0x81

    .line 28
    iput p3, p0, Lcom/hozon/widget/TextInputLayout;->unSelectedInputType:I

    const/16 p3, 0x91

    .line 29
    iput p3, p0, Lcom/hozon/widget/TextInputLayout;->selectedInputType:I

    .line 45
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setWillNotDraw(Z)V

    const/4 p1, 0x1

    .line 46
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setAddStatesFromChildren(Z)V

    .line 47
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    sget-object p4, Lcom/hozon/R$styleable;->TextInputLayout:[I

    invoke-virtual {p3, p2, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    .line 51
    :cond_0
    sget p3, Lcom/hozon/R$styleable;->TextInputLayout_hint:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/hozon/widget/TextInputLayout;->mHint:Ljava/lang/String;

    .line 52
    sget p3, Lcom/hozon/R$styleable;->TextInputView_enable:I

    invoke-virtual {p2, p3, p1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozon/widget/TextInputLayout;->mEnable:Z

    .line 53
    invoke-direct {p0}, Lcom/hozon/widget/TextInputLayout;->initView()V

    .line 54
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/TextInputLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/hozon/widget/TextInputLayout;->mBtClear:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozon/widget/TextInputLayout;)Z
    .locals 0

    .line 19
    iget-boolean p0, p0, Lcom/hozon/widget/TextInputLayout;->mInputTypeVisible:Z

    return p0
.end method

.method static synthetic access$200(Lcom/hozon/widget/TextInputLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/hozon/widget/TextInputLayout;->mIvInputVisible:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozon/widget/TextInputLayout;Z)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/hozon/widget/TextInputLayout;->setInputType(Z)V

    return-void
.end method

.method private initView()V
    .locals 3

    .line 58
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/hozon/R$layout;->view_input_text_layout:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 59
    sget v0, Lcom/hozon/R$id;->et_input:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    .line 60
    sget v0, Lcom/hozon/R$id;->iv_input_visible:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mIvInputVisible:Landroid/widget/ImageView;

    .line 61
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mHint:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 62
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/hozon/widget/TextInputLayout;->mHint:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 64
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    iget-boolean v1, p0, Lcom/hozon/widget/TextInputLayout;->mEnable:Z

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 65
    sget v0, Lcom/hozon/R$id;->iv_input_clear:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mBtClear:Landroid/widget/ImageView;

    .line 66
    new-instance v1, Lcom/hozon/widget/TextInputLayout$1;

    invoke-direct {v1, p0}, Lcom/hozon/widget/TextInputLayout$1;-><init>(Lcom/hozon/widget/TextInputLayout;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    new-instance v1, Lcom/hozon/widget/TextInputLayout$2;

    invoke-direct {v1, p0}, Lcom/hozon/widget/TextInputLayout$2;-><init>(Lcom/hozon/widget/TextInputLayout;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 99
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mIvInputVisible:Landroid/widget/ImageView;

    new-instance v1, Lcom/hozon/widget/TextInputLayout$3;

    invoke-direct {v1, p0}, Lcom/hozon/widget/TextInputLayout$3;-><init>(Lcom/hozon/widget/TextInputLayout;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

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

    .line 208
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

.method private setError(Ljava/lang/CharSequence;Z)V
    .locals 0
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

    .line 175
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    sget p2, Lcom/hozon/R$drawable;->bg_input_error:I

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setBackgroundResource(I)V

    .line 176
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout;->mBtClear:Landroid/widget/ImageView;

    new-instance p2, Lcom/hozon/widget/TextInputLayout$4;

    invoke-direct {p2, p0}, Lcom/hozon/widget/TextInputLayout$4;-><init>(Lcom/hozon/widget/TextInputLayout;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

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

    .line 143
    iget p1, p0, Lcom/hozon/widget/TextInputLayout;->selectedInputType:I

    invoke-virtual {p0, p1}, Lcom/hozon/widget/TextInputLayout;->setInputType(I)V

    goto :goto_0

    .line 145
    :cond_0
    iget p1, p0, Lcom/hozon/widget/TextInputLayout;->unSelectedInputType:I

    invoke-virtual {p0, p1}, Lcom/hozon/widget/TextInputLayout;->setInputType(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public cleanErrorState()V
    .locals 2

    .line 186
    iget-boolean v0, p0, Lcom/hozon/widget/TextInputLayout;->mErrorShow:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 187
    iput-boolean v0, p0, Lcom/hozon/widget/TextInputLayout;->mErrorShow:Z

    .line 188
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    sget v1, Lcom/hozon/R$drawable;->bg_input_selector:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method public getClearButton()Landroid/widget/ImageView;
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mBtClear:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getEditText()Landroid/widget/EditText;
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    return-object v0
.end method

.method public getInputText()Ljava/lang/String;
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isEnable()Z
    .locals 1

    .line 110
    iget-boolean v0, p0, Lcom/hozon/widget/TextInputLayout;->mEnable:Z

    return v0
.end method

.method public setClearButtonEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mBtClear:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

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

    .line 114
    iput-boolean p1, p0, Lcom/hozon/widget/TextInputLayout;->mEnable:Z

    .line 115
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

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

    .line 135
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    return-void
.end method

.method public setInputTypeVisible()V
    .locals 2

    const/4 v0, 0x1

    .line 122
    iput-boolean v0, p0, Lcom/hozon/widget/TextInputLayout;->mInputTypeVisible:Z

    .line 123
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 124
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mIvInputVisible:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mIvInputVisible:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 128
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mIvInputVisible:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isSelected()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/hozon/widget/TextInputLayout;->setInputType(Z)V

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

    .line 154
    iput-boolean v0, p0, Lcom/hozon/widget/TextInputLayout;->mInputTypeVisible:Z

    .line 155
    iput p1, p0, Lcom/hozon/widget/TextInputLayout;->unSelectedInputType:I

    .line 156
    iput p2, p0, Lcom/hozon/widget/TextInputLayout;->selectedInputType:I

    .line 157
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 158
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout;->mIvInputVisible:Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 160
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout;->mIvInputVisible:Landroid/widget/ImageView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 162
    :goto_0
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout;->mIvInputVisible:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->isSelected()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/hozon/widget/TextInputLayout;->setInputType(Z)V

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

    .line 169
    iget-object v0, p0, Lcom/hozon/widget/TextInputLayout;->mIvInputVisible:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 170
    invoke-direct {p0, p1}, Lcom/hozon/widget/TextInputLayout;->setInputType(Z)V

    return-void
.end method
