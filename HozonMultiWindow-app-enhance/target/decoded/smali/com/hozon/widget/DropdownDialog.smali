.class public Lcom/hozon/widget/DropdownDialog;
.super Ljava/lang/Object;
.source "DropdownDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/DropdownDialog$DropdownAdapter;,
        Lcom/hozon/widget/DropdownDialog$OnDismissListener;,
        Lcom/hozon/widget/DropdownDialog$OnItemClickListener;
    }
.end annotation


# instance fields
.field private final DISMISS_MSG:I

.field private final INDICATOR_TRANSLATION_TIME:I

.field private dropdownLayout:I

.field private enterAnimator:I

.field private gravity:I

.field private iconSize:I

.field private isItemClickable:Z

.field private isShowIndicator:Z

.field private limitIconStyle:Z

.field private mAffectSystemUI:Z

.field private mAnimatorEnter:Landroid/animation/Animator;

.field private mBeanList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozon/bean/DropdownBean;",
            ">;"
        }
    .end annotation
.end field

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mCancelable:Z

.field private mContext:Landroid/content/Context;

.field private mCurrentFocusedPosition:I

.field private mCurrentSelectedPosition:I

.field private mDecor:Landroid/view/View;

.field private mDropdownAdapter:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

.field private mFlDropdown:Landroid/widget/FrameLayout;

.field private mHandler:Landroid/os/Handler;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

.field private mOnDismissListener:Lcom/hozon/widget/DropdownDialog$OnDismissListener;

.field private mOnItemClickListener:Lcom/hozon/widget/DropdownDialog$OnItemClickListener;

.field private mShowing:Z

.field private mStart:I

.field private mTop:I

.field private mVSelectedIndicator:Landroid/view/View;

.field private mView:Landroid/view/View;

.field private mWBackground:Landroid/graphics/drawable/Drawable;

.field private mWindow:Landroid/view/Window;

.field private mWindowLayoutType:I

.field private mWindowManager:Landroid/view/WindowManager;

.field private needShowForeground:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "list"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/hozon/bean/DropdownBean;",
            ">;)V"
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lcom/hozon/widget/DropdownDialog;->mAffectSystemUI:Z

    const/4 v1, 0x0

    .line 46
    iput v1, p0, Lcom/hozon/widget/DropdownDialog;->mCurrentSelectedPosition:I

    .line 47
    iput v1, p0, Lcom/hozon/widget/DropdownDialog;->mCurrentFocusedPosition:I

    const/16 v2, 0x3e8

    .line 48
    iput v2, p0, Lcom/hozon/widget/DropdownDialog;->mWindowLayoutType:I

    .line 50
    iput-boolean v0, p0, Lcom/hozon/widget/DropdownDialog;->mCancelable:Z

    .line 53
    iput-boolean v1, p0, Lcom/hozon/widget/DropdownDialog;->mShowing:Z

    const/16 v2, 0x66

    .line 56
    iput v2, p0, Lcom/hozon/widget/DropdownDialog;->DISMISS_MSG:I

    const/16 v2, 0xc8

    .line 57
    iput v2, p0, Lcom/hozon/widget/DropdownDialog;->INDICATOR_TRANSLATION_TIME:I

    .line 58
    iput-boolean v1, p0, Lcom/hozon/widget/DropdownDialog;->needShowForeground:Z

    .line 59
    iput-boolean v1, p0, Lcom/hozon/widget/DropdownDialog;->isShowIndicator:Z

    .line 60
    sget v2, Lcom/hozon/R$animator;->dropdown_dialog_view_enter:I

    iput v2, p0, Lcom/hozon/widget/DropdownDialog;->enterAnimator:I

    .line 62
    iput-boolean v0, p0, Lcom/hozon/widget/DropdownDialog;->isItemClickable:Z

    .line 64
    sget v2, Lcom/hozon/R$layout;->view_dropdown_dialog:I

    iput v2, p0, Lcom/hozon/widget/DropdownDialog;->dropdownLayout:I

    .line 66
    iput-boolean v1, p0, Lcom/hozon/widget/DropdownDialog;->limitIconStyle:Z

    .line 67
    iput v0, p0, Lcom/hozon/widget/DropdownDialog;->gravity:I

    .line 68
    iput v1, p0, Lcom/hozon/widget/DropdownDialog;->mTop:I

    .line 69
    iput v1, p0, Lcom/hozon/widget/DropdownDialog;->mStart:I

    .line 149
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/hozon/widget/DropdownDialog$1;

    invoke-direct {v1, p0}, Lcom/hozon/widget/DropdownDialog$1;-><init>(Lcom/hozon/widget/DropdownDialog;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mHandler:Landroid/os/Handler;

    .line 385
    new-instance v0, Lcom/hozon/widget/DropdownDialog$5;

    invoke-direct {v0, p0}, Lcom/hozon/widget/DropdownDialog$5;-><init>(Lcom/hozon/widget/DropdownDialog;)V

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 77
    iput-object p1, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    .line 78
    iput-object p2, p0, Lcom/hozon/widget/DropdownDialog;->mBeanList:Ljava/util/List;

    .line 79
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozon/R$dimen;->dropdown_icon_size:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/DropdownDialog;->iconSize:I

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/DropdownDialog;)Landroid/os/Handler;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/hozon/widget/DropdownDialog;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozon/widget/DropdownDialog;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lcom/hozon/widget/DropdownDialog;->mCancelable:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/hozon/widget/DropdownDialog;)Landroid/content/Context;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/hozon/widget/DropdownDialog;)I
    .locals 0

    .line 37
    iget p0, p0, Lcom/hozon/widget/DropdownDialog;->mCurrentSelectedPosition:I

    return p0
.end method

.method static synthetic access$1300(Lcom/hozon/widget/DropdownDialog;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lcom/hozon/widget/DropdownDialog;->limitIconStyle:Z

    return p0
.end method

.method static synthetic access$1400(Lcom/hozon/widget/DropdownDialog;)I
    .locals 0

    .line 37
    iget p0, p0, Lcom/hozon/widget/DropdownDialog;->iconSize:I

    return p0
.end method

.method static synthetic access$1500(Lcom/hozon/widget/DropdownDialog;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lcom/hozon/widget/DropdownDialog;->isItemClickable:Z

    return p0
.end method

.method static synthetic access$1600(Lcom/hozon/widget/DropdownDialog;)Lcom/hozon/widget/DropdownDialog$OnItemClickListener;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/hozon/widget/DropdownDialog;->mOnItemClickListener:Lcom/hozon/widget/DropdownDialog$OnItemClickListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozon/widget/DropdownDialog;)I
    .locals 0

    .line 37
    iget p0, p0, Lcom/hozon/widget/DropdownDialog;->mCurrentFocusedPosition:I

    return p0
.end method

.method static synthetic access$300(Lcom/hozon/widget/DropdownDialog;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/hozon/widget/DropdownDialog;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozon/widget/DropdownDialog;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lcom/hozon/widget/DropdownDialog;->needShowForeground:Z

    return p0
.end method

.method static synthetic access$402(Lcom/hozon/widget/DropdownDialog;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, Lcom/hozon/widget/DropdownDialog;->needShowForeground:Z

    return p1
.end method

.method static synthetic access$500(Lcom/hozon/widget/DropdownDialog;)Lcom/hozon/widget/DropdownDialog$DropdownAdapter;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/hozon/widget/DropdownDialog;->mDropdownAdapter:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozon/widget/DropdownDialog;)Landroid/view/View;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/hozon/widget/DropdownDialog;->mVSelectedIndicator:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozon/widget/DropdownDialog;)Landroid/view/LayoutInflater;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/hozon/widget/DropdownDialog;->mInflater:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method static synthetic access$800(Lcom/hozon/widget/DropdownDialog;)Ljava/util/List;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/hozon/widget/DropdownDialog;->mBeanList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozon/widget/DropdownDialog;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lcom/hozon/widget/DropdownDialog;->isShowIndicator:Z

    return p0
.end method

.method private initLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 3

    .line 334
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/high16 v1, 0x40000

    .line 335
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 336
    iget v1, p0, Lcom/hozon/widget/DropdownDialog;->mWindowLayoutType:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/4 v1, 0x0

    .line 337
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 338
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->dp_20:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 339
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    const/4 v1, -0x2

    .line 340
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 341
    iget-object v2, p0, Lcom/hozon/widget/DropdownDialog;->mWBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 342
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/16 v1, 0x31

    .line 343
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 344
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    iput-object v1, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    .line 345
    sget v1, Lcom/hozon/R$style;->HozonTheme_Widget_DropDownDialog:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 346
    iget-boolean v1, p0, Lcom/hozon/widget/DropdownDialog;->mAffectSystemUI:Z

    if-nez v1, :cond_0

    .line 347
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x8

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    .line 349
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DropdownDialog:|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    :goto_0
    return-object v0
.end method

.method private translationFocusIndicator()V
    .locals 3

    .line 162
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    iget v1, p0, Lcom/hozon/widget/DropdownDialog;->mCurrentFocusedPosition:I

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 164
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mVSelectedIndicator:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/View;->getY()F

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_0
    return-void
.end method


# virtual methods
.method public create(Lcom/hozon/widget/DropdownDialog$OnItemClickListener;)Lcom/hozon/widget/DropdownDialog;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onItemClickListener"
        }
    .end annotation

    .line 196
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mInflater:Landroid/view/LayoutInflater;

    .line 197
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mWindowManager:Landroid/view/WindowManager;

    .line 198
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mInflater:Landroid/view/LayoutInflater;

    iget v1, p0, Lcom/hozon/widget/DropdownDialog;->dropdownLayout:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mView:Landroid/view/View;

    .line 199
    sget v1, Lcom/hozon/R$id;->ls_dropdown:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    .line 200
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->fl_dropdown:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mFlDropdown:Landroid/widget/FrameLayout;

    .line 201
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 202
    iget v1, p0, Lcom/hozon/widget/DropdownDialog;->mStart:I

    iget v3, p0, Lcom/hozon/widget/DropdownDialog;->mTop:I

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 203
    iget v1, p0, Lcom/hozon/widget/DropdownDialog;->gravity:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 204
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->v_selected_indicator:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mVSelectedIndicator:Landroid/view/View;

    .line 205
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v3, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 206
    new-instance v0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    invoke-direct {v0, p0}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;-><init>(Lcom/hozon/widget/DropdownDialog;)V

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mDropdownAdapter:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    .line 207
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 208
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mView:Landroid/view/View;

    new-instance v1, Lcom/hozon/widget/DropdownDialog$2;

    invoke-direct {v1, p0}, Lcom/hozon/widget/DropdownDialog$2;-><init>(Lcom/hozon/widget/DropdownDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    new-instance v0, Lcom/android/internal/policy/PhoneWindow;

    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/internal/policy/PhoneWindow;-><init>(Landroid/content/Context;)V

    .line 217
    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mWindow:Landroid/view/Window;

    const/4 v1, 0x1

    .line 218
    invoke-virtual {v0, v1}, Landroid/view/Window;->requestFeature(I)Z

    .line 219
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mWindow:Landroid/view/Window;

    iget-object v3, p0, Lcom/hozon/widget/DropdownDialog;->mView:Landroid/view/View;

    new-instance v4, Landroid/view/WindowManager$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/view/WindowManager$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/view/Window;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/hozon/R$drawable;->ic_transparent_thumb:I

    invoke-static {v1, v3, v2}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mWBackground:Landroid/graphics/drawable/Drawable;

    .line 221
    iget-object v3, p0, Lcom/hozon/widget/DropdownDialog;->mWindow:Landroid/view/Window;

    invoke-virtual {v3, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 224
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mWindowManager:Landroid/view/WindowManager;

    invoke-virtual {v0, v1, v2, v2}, Landroid/view/Window;->setWindowManager(Landroid/view/WindowManager;Landroid/os/IBinder;Ljava/lang/String;)V

    const/16 v1, 0x11

    .line 225
    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 226
    iput-object p1, p0, Lcom/hozon/widget/DropdownDialog;->mOnItemClickListener:Lcom/hozon/widget/DropdownDialog$OnItemClickListener;

    return-object p0
.end method

.method public dismiss()V
    .locals 2

    .line 366
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mDecor:Landroid/view/View;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/hozon/widget/DropdownDialog;->mShowing:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 370
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 372
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 374
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mDecor:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    .line 375
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mOnDismissListener:Lcom/hozon/widget/DropdownDialog$OnDismissListener;

    if-eqz v0, :cond_1

    .line 376
    invoke-interface {v0}, Lcom/hozon/widget/DropdownDialog$OnDismissListener;->onDismiss()V

    :cond_1
    const/4 v0, 0x0

    .line 378
    iput-boolean v0, p0, Lcom/hozon/widget/DropdownDialog;->mShowing:Z

    :cond_2
    :goto_1
    return-void
.end method

.method public getCurrentFocusedPosition()I
    .locals 1

    .line 181
    iget v0, p0, Lcom/hozon/widget/DropdownDialog;->mCurrentFocusedPosition:I

    return v0
.end method

.method public getCurrentSelectedPosition()I
    .locals 1

    .line 185
    iget v0, p0, Lcom/hozon/widget/DropdownDialog;->mCurrentSelectedPosition:I

    return v0
.end method

.method public isShowing()Z
    .locals 1

    .line 382
    iget-boolean v0, p0, Lcom/hozon/widget/DropdownDialog;->mShowing:Z

    return v0
.end method

.method public onConfigurationChanged()V
    .locals 2

    .line 107
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mDropdownAdapter:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    if-eqz v0, :cond_0

    .line 108
    new-instance v0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    invoke-direct {v0, p0}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;-><init>(Lcom/hozon/widget/DropdownDialog;)V

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mDropdownAdapter:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    .line 109
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mFlDropdown:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 112
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 113
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mFlDropdown:Landroid/widget/FrameLayout;

    sget v1, Lcom/hozon/R$drawable;->bg_dropdown:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    :cond_1
    return-void
.end method

.method public release()V
    .locals 2

    .line 406
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mBeanList:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 407
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 408
    iput-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mBeanList:Ljava/util/List;

    .line 410
    :cond_0
    iput-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    return-void
.end method

.method public setAffectSystemUI(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "affectSystemUI"
        }
    .end annotation

    .line 355
    iput-boolean p1, p0, Lcom/hozon/widget/DropdownDialog;->mAffectSystemUI:Z

    return-void
.end method

.method public setBackgroundTransition(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "backgroundTransition"
        }
    .end annotation

    return-void
.end method

.method public setCanceledOnTouchOutside(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cancel"
        }
    .end annotation

    .line 192
    iput-boolean p1, p0, Lcom/hozon/widget/DropdownDialog;->mCancelable:Z

    return-void
.end method

.method public setCurrentFocusedPosition(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "currentFocusedPosition"
        }
    .end annotation

    .line 121
    iput p1, p0, Lcom/hozon/widget/DropdownDialog;->mCurrentFocusedPosition:I

    .line 122
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mDropdownAdapter:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    .line 123
    invoke-virtual {v0}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->getItemCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 124
    invoke-direct {p0}, Lcom/hozon/widget/DropdownDialog;->translationFocusIndicator()V

    :cond_0
    return-void
.end method

.method public setCurrentSelectedPosition(I)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NotifyDataSetChanged"
        }
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "currentSelectedPosition"
        }
    .end annotation

    .line 99
    iput p1, p0, Lcom/hozon/widget/DropdownDialog;->mCurrentSelectedPosition:I

    .line 100
    iget-object p1, p0, Lcom/hozon/widget/DropdownDialog;->mDropdownAdapter:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    if-eqz p1, :cond_0

    .line 101
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    .line 102
    iget p1, p0, Lcom/hozon/widget/DropdownDialog;->mCurrentSelectedPosition:I

    invoke-virtual {p0, p1}, Lcom/hozon/widget/DropdownDialog;->setCurrentFocusedPosition(I)V

    :cond_0
    return-void
.end method

.method public setDropdownLayout(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dropdownLayout"
        }
    .end annotation

    .line 169
    iput p1, p0, Lcom/hozon/widget/DropdownDialog;->dropdownLayout:I

    return-void
.end method

.method public setGravity(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 83
    iput p1, p0, Lcom/hozon/widget/DropdownDialog;->gravity:I

    return-void
.end method

.method public setIconSize(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iconSize"
        }
    .end annotation

    .line 177
    iput p1, p0, Lcom/hozon/widget/DropdownDialog;->iconSize:I

    return-void
.end method

.method public setItemClickable(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemClickable"
        }
    .end annotation

    .line 267
    iput-boolean p1, p0, Lcom/hozon/widget/DropdownDialog;->isItemClickable:Z

    return-void
.end method

.method public setLimitIconStyle(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "limitIconStyle"
        }
    .end annotation

    .line 173
    iput-boolean p1, p0, Lcom/hozon/widget/DropdownDialog;->limitIconStyle:Z

    return-void
.end method

.method public setMarginLeft(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "left"
        }
    .end annotation

    .line 91
    iput p1, p0, Lcom/hozon/widget/DropdownDialog;->mStart:I

    return-void
.end method

.method public setMarginTop(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "top"
        }
    .end annotation

    .line 87
    iput p1, p0, Lcom/hozon/widget/DropdownDialog;->mTop:I

    return-void
.end method

.method public setOnDismissListener(Lcom/hozon/widget/DropdownDialog$OnDismissListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onDismissListener"
        }
    .end annotation

    .line 329
    iput-object p1, p0, Lcom/hozon/widget/DropdownDialog;->mOnDismissListener:Lcom/hozon/widget/DropdownDialog$OnDismissListener;

    return-void
.end method

.method public setShowFromCenterTop(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "showFromCenterTop"
        }
    .end annotation

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 134
    iput-boolean p1, p0, Lcom/hozon/widget/DropdownDialog;->needShowForeground:Z

    const/4 p1, 0x0

    .line 135
    invoke-virtual {p0, p1}, Lcom/hozon/widget/DropdownDialog;->setShowIndicator(Z)V

    .line 136
    sget p1, Lcom/hozon/R$animator;->dropdown_dialog_view_top_center_enter:I

    iput p1, p0, Lcom/hozon/widget/DropdownDialog;->enterAnimator:I

    goto :goto_0

    .line 138
    :cond_0
    sget p1, Lcom/hozon/R$animator;->dropdown_dialog_view_enter:I

    iput p1, p0, Lcom/hozon/widget/DropdownDialog;->enterAnimator:I

    :goto_0
    return-void
.end method

.method public setShowIndicator(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "showIndicator"
        }
    .end annotation

    .line 146
    iput-boolean p1, p0, Lcom/hozon/widget/DropdownDialog;->isShowIndicator:Z

    return-void
.end method

.method public setWindowLayoutType(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowLayoutType"
        }
    .end annotation

    .line 234
    iput p1, p0, Lcom/hozon/widget/DropdownDialog;->mWindowLayoutType:I

    return-void
.end method

.method public show()V
    .locals 4

    .line 271
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 272
    iget-boolean v0, p0, Lcom/hozon/widget/DropdownDialog;->mShowing:Z

    if-eqz v0, :cond_2

    .line 273
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mDecor:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 274
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mWindow:Landroid/view/Window;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/Window;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 275
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mWindow:Landroid/view/Window;

    invoke-virtual {v0, v1}, Landroid/view/Window;->invalidatePanelMenu(I)V

    .line 277
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mDecor:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void

    .line 281
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mWindow:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mDecor:Landroid/view/View;

    .line 282
    new-instance v1, Lcom/hozon/widget/DropdownDialog$3;

    invoke-direct {v1, p0}, Lcom/hozon/widget/DropdownDialog$3;-><init>(Lcom/hozon/widget/DropdownDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 293
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mDecor:Landroid/view/View;

    invoke-direct {p0}, Lcom/hozon/widget/DropdownDialog;->initLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 294
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mView:Landroid/view/View;

    if-eqz v0, :cond_4

    .line 296
    :try_start_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mAnimatorEnter:Landroid/animation/Animator;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mAnimatorEnter:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 299
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/hozon/widget/DropdownDialog;->enterAnimator:I

    invoke-static {v0, v1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mAnimatorEnter:Landroid/animation/Animator;

    .line 300
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog;->mView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    .line 301
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mAnimatorEnter:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 303
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_0
    const/4 v0, 0x1

    .line 306
    iput-boolean v0, p0, Lcom/hozon/widget/DropdownDialog;->mShowing:Z

    .line 307
    iget-boolean v0, p0, Lcom/hozon/widget/DropdownDialog;->isShowIndicator:Z

    if-eqz v0, :cond_5

    .line 308
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/hozon/widget/DropdownDialog$4;

    invoke-direct {v1, p0}, Lcom/hozon/widget/DropdownDialog$4;-><init>(Lcom/hozon/widget/DropdownDialog;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    return-void
.end method
