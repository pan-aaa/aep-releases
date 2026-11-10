.class public abstract Lcom/hozonauto/widget/dialog/BaseDialogFragment;
.super Landroidx/fragment/app/NoLeakDialogFragment;
.source "BaseDialogFragment.java"


# instance fields
.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field protected inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

.field protected inputFilters:[Landroid/text/InputFilter;

.field private keyBoardIsShowing:Z

.field protected lastDismissMillionSec:J

.field private mBtnContainer:Landroid/widget/LinearLayout;

.field protected mBtnIndexEnterKeyEqualsWith:I

.field protected mBtnNum:I

.field protected mBtnStyleArray:[I

.field protected mBtnTextArray:[Ljava/lang/String;

.field protected mCancelable:Z

.field protected mCharCountHanOccupy:I

.field private mContainerLayout:Landroid/widget/LinearLayout;

.field protected mContent:Ljava/lang/String;

.field protected mContentView:Landroid/view/View;

.field protected mDialogTouchListener:Landroid/view/View$OnTouchListener;

.field protected mEditBg:Landroid/widget/LinearLayout;

.field protected mEditText:Landroid/widget/EditText;

.field protected mErrorWarn:Ljava/lang/String;

.field protected mHeight:I

.field protected mInputType:I

.field protected mIsPrimaryBtnClickable:Z

.field protected mIsSecondaryBtnClickable:Z

.field private mKeyBoardShowCount:I

.field protected mMaskType:I

.field private mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

.field private mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

.field protected mPrimaryBtnListener:Landroid/view/View$OnClickListener;

.field protected mPrimaryBtnStyle:I

.field protected mPrimaryBtnText:Ljava/lang/String;

.field protected mSecondaryBtnListener:Landroid/view/View$OnClickListener;

.field protected mSecondaryBtnStyle:I

.field protected mSecondaryBtnText:Ljava/lang/String;

.field private mShadeLayout:Landroid/widget/LinearLayout;

.field private mSoftKeyBoardHelper:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

.field protected mSubTitle:Ljava/lang/String;

.field protected mTextWatcher:Landroid/text/TextWatcher;

.field protected mTitle:Ljava/lang/String;

.field private mTopMargin:I

.field protected mTvWarn:Landroid/widget/TextView;

.field protected mTvWarnOccupy:Landroid/widget/TextView;

.field protected mWarnTextIsVisible:Z

.field protected mWidth:I

.field protected mWindow:Landroid/view/Window;

.field private mWindowDisplayHeight:I

.field private scrollY:I


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 130
    invoke-direct {p0}, Landroidx/fragment/app/NoLeakDialogFragment;-><init>()V

    const-string v0, ""

    .line 79
    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mErrorWarn:Ljava/lang/String;

    const/4 v0, 0x0

    .line 86
    iput v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mPrimaryBtnStyle:I

    const/4 v1, 0x1

    .line 87
    iput v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSecondaryBtnStyle:I

    .line 92
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 98
    iput v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mKeyBoardShowCount:I

    .line 104
    iput v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnNum:I

    const/4 v2, -0x1

    .line 105
    iput v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnIndexEnterKeyEqualsWith:I

    .line 109
    iput-boolean v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mCancelable:Z

    .line 112
    iput-boolean v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->keyBoardIsShowing:Z

    .line 114
    iput-boolean v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mIsPrimaryBtnClickable:Z

    .line 115
    iput-boolean v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mIsSecondaryBtnClickable:Z

    .line 116
    iput v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mInputType:I

    .line 117
    iput v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mMaskType:I

    .line 118
    iput v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mCharCountHanOccupy:I

    const-wide/16 v0, -0x1

    .line 810
    iput-wide v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->lastDismissMillionSec:J

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)Landroid/widget/LinearLayout;
    .registers 1

    .line 71
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContainerLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I
    .registers 1

    .line 71
    iget p0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTopMargin:I

    return p0
.end method

.method static synthetic access$102(Lcom/hozonauto/widget/dialog/BaseDialogFragment;I)I
    .registers 2

    .line 71
    iput p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTopMargin:I

    return p1
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)Z
    .registers 1

    .line 71
    iget-boolean p0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->keyBoardIsShowing:Z

    return p0
.end method

.method static synthetic access$202(Lcom/hozonauto/widget/dialog/BaseDialogFragment;Z)Z
    .registers 2

    .line 71
    iput-boolean p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->keyBoardIsShowing:Z

    return p1
.end method

.method static synthetic access$300(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I
    .registers 1

    .line 71
    iget p0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mWindowDisplayHeight:I

    return p0
.end method

.method static synthetic access$400(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I
    .registers 1

    .line 71
    iget p0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->scrollY:I

    return p0
.end method

.method static synthetic access$402(Lcom/hozonauto/widget/dialog/BaseDialogFragment;I)I
    .registers 2

    .line 71
    iput p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->scrollY:I

    return p1
.end method

.method static synthetic access$500(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I
    .registers 1

    .line 71
    iget p0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mKeyBoardShowCount:I

    return p0
.end method

.method static synthetic access$508(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)I
    .registers 3

    .line 71
    iget v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mKeyBoardShowCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mKeyBoardShowCount:I

    return v0
.end method

.method static synthetic access$600(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)V
    .registers 1

    .line 71
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->translateAnimUp()V

    return-void
.end method

.method static synthetic access$700(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)V
    .registers 1

    .line 71
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->translateAnimDown()V

    return-void
.end method

.method static synthetic access$800(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)Landroid/widget/LinearLayout;
    .registers 1

    .line 71
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnContainer:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;
    .registers 1

    .line 71
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

    return-object p0
.end method

.method private bindUI(Landroid/view/View;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 527
    sget v0, Lcom/hozon/R$id;->standard_dialog:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/dialog/InputDialogView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    .line 528
    sget v0, Lcom/hozon/R$id;->topview:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 529
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mDialogTouchListener:Landroid/view/View$OnTouchListener;

    const-string v2, "BaseDialogFragment"

    if-eqz v1, :cond_22

    if-eqz v0, :cond_22

    const-string v1, "mDialogTouchListener != null"

    .line 530
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mDialogTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 533
    :cond_22
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/widget/dialog/InputDialogView;->setIsUsedInFragment(Z)V

    .line 534
    sget v0, Lcom/hozon/R$id;->layout_inner:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContainerLayout:Landroid/widget/LinearLayout;

    .line 535
    sget v0, Lcom/hozon/R$id;->dialog_btn_layout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnContainer:Landroid/widget/LinearLayout;

    .line 536
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/widget/dialog/InputDialogView;->startDialogInAnim(Landroid/content/Context;)V

    .line 537
    sget v0, Lcom/hozon/R$id;->layout_shade:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mShadeLayout:Landroid/widget/LinearLayout;

    .line 538
    iget p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mMaskType:I

    if-eqz p1, :cond_67

    .line 539
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v0, 0x0

    .line 540
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 541
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 542
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 543
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 544
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mShadeLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 546
    :cond_67
    iget-boolean p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mCancelable:Z

    if-eqz p1, :cond_75

    .line 547
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mShadeLayout:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/hozonauto/widget/dialog/-$$Lambda$BaseDialogFragment$gpEu1bTXv__icPXOGFL1E-niWZk;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/dialog/-$$Lambda$BaseDialogFragment$gpEu1bTXv__icPXOGFL1E-niWZk;-><init>(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 551
    :cond_75
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mShadeLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->startAlphaInAnim(Landroid/view/View;)V

    .line 552
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mPrimaryBtnListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->setOnPrimaryBtnClickListener(Landroid/view/View$OnClickListener;)V

    .line 553
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSecondaryBtnListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->setOnSecondaryBtnClickListener(Landroid/view/View$OnClickListener;)V

    .line 554
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->registerMultiBtnClickListener(Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;)V

    .line 555
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->setTitle(Ljava/lang/String;)V

    .line 556
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSubTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->setSubTitle(Ljava/lang/String;)V

    .line 557
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContentView:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->addContentView(Landroid/view/View;)V

    .line 558
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    iget v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mWidth:I

    iget v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mHeight:I

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/widget/dialog/InputDialogView;->setWidthAndHeight(II)V

    .line 559
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "bindUI: mWdith ="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mWidth:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "mHeight="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mHeight:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->handleBtn()V

    .line 561
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->registerEnterKeyListener()V

    .line 562
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->handleWarnText()V

    .line 563
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContent:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->setContent(Ljava/lang/String;)V

    .line 564
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputFilters:[Landroid/text/InputFilter;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->setInputFilter([Landroid/text/InputFilter;)V

    return-void
.end method

.method private handleBtn()V
    .registers 12

    .line 657
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnStyleArray:[I

    if-eqz v0, :cond_13

    array-length v1, v0

    if-lez v1, :cond_13

    iget v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnNum:I

    if-lez v1, :cond_13

    .line 658
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    iget-object v3, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mBtnTextArray:[Ljava/lang/String;

    invoke-virtual {v2, v0, v3, v1}, Lcom/hozonauto/widget/dialog/InputDialogView;->handleMultiBtn([I[Ljava/lang/String;I)V

    goto :goto_24

    .line 660
    :cond_13
    iget-object v4, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    iget-object v5, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mPrimaryBtnText:Ljava/lang/String;

    iget v6, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mPrimaryBtnStyle:I

    iget-object v7, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSecondaryBtnText:Ljava/lang/String;

    iget v8, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSecondaryBtnStyle:I

    iget-boolean v9, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mIsPrimaryBtnClickable:Z

    iget-boolean v10, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mIsSecondaryBtnClickable:Z

    invoke-virtual/range {v4 .. v10}, Lcom/hozonauto/widget/dialog/InputDialogView;->handleLimitedBtn(Ljava/lang/String;ILjava/lang/String;IZZ)V

    :goto_24
    return-void
.end method

.method private handleWarnText()V
    .registers 4

    .line 574
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarn:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 577
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mErrorWarn:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 578
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mErrorWarn:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 580
    :cond_14
    iget-boolean v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mWarnTextIsVisible:Z

    if-eqz v0, :cond_38

    .line 581
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarnOccupy:Landroid/widget/TextView;

    if-eqz v0, :cond_21

    const/16 v1, 0x8

    .line 582
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 584
    :cond_21
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarn:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 586
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditBg:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_38

    .line 587
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$drawable;->bg_edittext_has_line_error:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_38
    return-void
.end method

.method private isVoiceApp()Z
    .registers 4

    .line 846
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 848
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 849
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isVoiceApp  pckName ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BaseDialogFragment"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "com.hozonauto.integrate"

    .line 850
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    return v0

    :cond_27
    const/4 v0, 0x0

    return v0
.end method

.method private registerEnterKeyListener()V
    .registers 3

    .line 597
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    new-instance v1, Lcom/hozonauto/widget/dialog/BaseDialogFragment$4;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment$4;-><init>(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private registerSoftKeyBoardListener(Landroid/app/Activity;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "activity"
        }
    .end annotation

    const-string v0, "BaseDialogFragment"

    const-string v1, "dialogpop registerSoftKeyBoardListener: is called"

    .line 380
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    invoke-static {p1}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->getInstance(Landroid/app/Activity;)Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSoftKeyBoardHelper:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    .line 382
    new-instance v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment$2;-><init>(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)V

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->setOnSoftKeyBoardChangeListener(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;)V

    .line 430
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSoftKeyBoardHelper:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-virtual {p1}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->addOnGlobalLayoutListener()V

    return-void
.end method

.method private static setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "target",
            "field",
            "value"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;,
            Ljava/lang/SecurityException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 224
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 225
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    .line 226
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 227
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private translateAnimDown()V
    .registers 5

    .line 437
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContainerLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v3, v1, v2

    iget v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->scrollY:I

    int-to-float v2, v2

    const/4 v3, 0x1

    aput v2, v1, v3

    const-string v2, "translationY"

    invoke-static {v0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0xfa

    .line 438
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 439
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    const-string v0, "BaseDialogFragment"

    const-string v1, "dialogpop translateAnimDown: "

    .line 440
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private translateAnimUp()V
    .registers 5

    .line 447
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContainerLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v1, v1, [F

    iget v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->scrollY:I

    int-to-float v2, v2

    const/4 v3, 0x0

    aput v2, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    aput v3, v1, v2

    const-string v2, "translationY"

    invoke-static {v0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0xfa

    .line 448
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 449
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    const-string v0, "BaseDialogFragment"

    const-string v1, "dialogpop translateAnimUp: "

    .line 450
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method protected changeWindowSize()V
    .registers 5

    .line 479
    invoke-virtual {p0}, Landroidx/fragment/app/NoLeakDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x40020

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 481
    invoke-virtual {p0}, Landroidx/fragment/app/NoLeakDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 482
    invoke-virtual {p0}, Landroidx/fragment/app/NoLeakDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mWindow:Landroid/view/Window;

    .line 483
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 484
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 485
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mWindow:Landroid/view/Window;

    invoke-virtual {v2}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 487
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 497
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_5c

    const-string v2, "BaseDialogFragment"

    const-string v3, "changeWindow Size screen splite"

    .line 498
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, 0x118

    .line 499
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    const/16 v2, 0x4b0

    .line 500
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 501
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    goto :goto_81

    .line 502
    :cond_5c
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_81

    const/16 v1, 0x3d8

    .line 503
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 504
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_438:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, 0x5

    .line 505
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 510
    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->setShiftType(Landroid/view/WindowManager$LayoutParams;)V

    :cond_81
    :goto_81
    const/4 v1, 0x0

    .line 513
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 514
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mWindow:Landroid/view/Window;

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public dismiss()V
    .registers 7

    .line 814
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dialogpop dismiss:lastDismissMillionSec= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->lastDismissMillionSec:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BaseDialogFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 815
    iget-wide v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->lastDismissMillionSec:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_33

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->lastDismissMillionSec:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x12c

    cmp-long v0, v2, v4

    if-gez v0, :cond_33

    const-string v0, "dismiss: return"

    .line 816
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 822
    :cond_33
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    if-eqz v0, :cond_3a

    .line 823
    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 826
    :cond_3a
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->isVoiceApp()Z

    move-result v0

    if-eqz v0, :cond_55

    instance-of v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    if-eqz v0, :cond_55

    .line 827
    invoke-virtual {p0}, Landroidx/fragment/app/NoLeakDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_63

    .line 829
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v2, 0x0

    .line 830
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 831
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    goto :goto_63

    .line 834
    :cond_55
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/hozonauto/widget/dialog/InputDialogView;->startDialogOutAnim(Landroid/content/Context;)V

    .line 835
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mShadeLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->startAlphaOutAnim(Landroid/view/View;)V

    .line 838
    :cond_63
    :goto_63
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSoftKeyBoardHelper:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    if-eqz v0, :cond_6a

    .line 839
    invoke-virtual {v0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->release()V

    .line 841
    :cond_6a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->lastDismissMillionSec:J

    .line 842
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dismiss:  lastDismissMillionSec2 ="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->lastDismissMillionSec:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public synthetic lambda$bindUI$0$BaseDialogFragment(Landroid/view/View;)V
    .registers 2

    .line 548
    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->dismiss()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 6
    .param p1    # Landroid/content/res/Configuration;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 153
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged config:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " title:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BaseDialogFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_75

    .line 156
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    if-eqz v0, :cond_4c

    .line 157
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 158
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_tertiary:I

    invoke-virtual {v1, v2, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 160
    :cond_4c
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mShadeLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5d

    .line 161
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$drawable;->neutral_color_background_system_mask:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 163
    :cond_5d
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditBg:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_75

    .line 164
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-boolean v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mWarnTextIsVisible:Z

    if-eqz v2, :cond_6c

    sget v2, Lcom/hozon/R$drawable;->bg_edittext_has_line_error:I

    goto :goto_6e

    :cond_6c
    sget v2, Lcom/hozon/R$drawable;->bg_edittext_has_line_normal:I

    :goto_6e
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 167
    :cond_75
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_8c

    .line 168
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    if-eqz v0, :cond_8c

    .line 169
    sget v1, Lcom/hozon/R$dimen;->button_medium:I

    const/4 v2, 0x1

    new-array v2, v2, [Landroid/widget/TextView;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 172
    :cond_8c
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputDialogView:Lcom/hozonauto/widget/dialog/InputDialogView;

    if-eqz v0, :cond_93

    .line 173
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/dialog/InputDialogView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_93
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 4
    .param p1    # Landroid/view/LayoutInflater;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "inflater",
            "container",
            "savedInstanceState"
        }
    .end annotation

    .line 137
    new-instance p1, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 138
    invoke-virtual {p0}, Landroidx/fragment/app/NoLeakDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 139
    invoke-virtual {p0}, Landroidx/fragment/app/NoLeakDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance p3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p3, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 140
    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->changeWindowSize()V

    .line 141
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mWindow:Landroid/view/Window;

    .line 142
    invoke-static {p1}, Lcom/hozonauto/widget/utils/ScreenUtils;->getWindowVisibleDiplayHeight(Landroid/view/Window;)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mWindowDisplayHeight:I

    .line 143
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/hozon/R$layout;->fragment_standard_dialog:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 144
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->bindUI(Landroid/view/View;)V

    const-string p2, "BaseDialogFragment"

    const-string p3, "dialogpop onCreateView: is called"

    .line 145
    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->registerSoftKeyBoardListener(Landroid/app/Activity;)V

    const-string p2, ""

    .line 147
    invoke-virtual {p0, p2}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->setContentDescription(Ljava/lang/String;)V

    return-object p1
.end method

.method public onDestroy()V
    .registers 1

    .line 244
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dialog"
        }
    .end annotation

    .line 369
    invoke-super {p0, p1}, Landroidx/fragment/app/NoLeakDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    .line 370
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    if-eqz v0, :cond_a

    .line 371
    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnDismissListener;->onDismiss(Landroid/content/DialogInterface;)V

    :cond_a
    return-void
.end method

.method public setContent(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "content"
        }
    .end annotation

    .line 630
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    if-nez v0, :cond_5

    return-void

    .line 633
    :cond_5
    iget v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mInputType:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_d

    .line 634
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 636
    :cond_d
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 637
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 638
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_41

    .line 640
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 641
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_41

    .line 642
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    goto :goto_41

    .line 646
    :cond_34
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 647
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_41
    :goto_41
    return-void
.end method

.method protected abstract setContentDescription(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "content"
        }
    .end annotation
.end method

.method protected setDialogLocation()V
    .registers 3

    .line 327
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContainerLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment$1;-><init>(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public setInputFilter([Landroid/text/InputFilter;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "filters"
        }
    .end annotation

    .line 618
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    if-eqz v0, :cond_b

    if-eqz p1, :cond_b

    .line 619
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputFilters:[Landroid/text/InputFilter;

    .line 620
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    :cond_b
    return-void
.end method

.method protected setShiftType(Landroid/view/WindowManager$LayoutParams;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowLayoutParams"
        }
    .end annotation

    const-string v0, "BaseDialogFragment"

    :try_start_2
    const-string v1, "before setObjectField1"

    .line 202
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "shiftType"

    const/16 v2, 0xc

    .line 203
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "after setObjectField1"

    .line 204
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_17} :catch_18

    goto :goto_21

    :catch_18
    move-exception p1

    .line 206
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string p1, "setObjectField error1"

    .line 207
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_21
    return-void
.end method

.method protected showSoftKeyBoard(Landroid/widget/EditText;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "editText"
        }
    .end annotation

    const/4 v0, 0x1

    .line 457
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 458
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 459
    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 460
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/widget/dialog/BaseDialogFragment$3;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment$3;-><init>(Lcom/hozonauto/widget/dialog/BaseDialogFragment;Landroid/widget/EditText;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public startAlphaInAnim(Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 681
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    sget v1, Lcom/hozon/R$anim;->dialog_alpha_in:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    check-cast v0, Landroid/view/animation/AlphaAnimation;

    .line 682
    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public startAlphaOutAnim(Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 691
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    sget v1, Lcom/hozon/R$anim;->dialog_alpha_out:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    check-cast v0, Landroid/view/animation/AlphaAnimation;

    .line 692
    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 693
    new-instance p1, Lcom/hozonauto/widget/dialog/BaseDialogFragment$5;

    invoke-direct {p1, p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment$5;-><init>(Lcom/hozonauto/widget/dialog/BaseDialogFragment;)V

    invoke-virtual {v0, p1}, Landroid/view/animation/AlphaAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method
