.class public Lcom/hozon/widget/DropdownView;
.super Ljava/lang/Object;
.source "DropdownView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/DropdownView$DropdownAdapter;,
        Lcom/hozon/widget/DropdownView$OnItemClickListener;
    }
.end annotation


# instance fields
.field private mAffectSystemUI:Z

.field private mBeanList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozon/bean/DropdownBean;",
            ">;"
        }
    .end annotation
.end field

.field private mCommonDecoration:Lcom/hozon/widget/CommonDecoration;

.field private mContext:Landroid/content/Context;

.field private mCurrentSelectedPosition:I

.field private mDropdownAdapter:Lcom/hozon/widget/DropdownView$DropdownAdapter;

.field private mDropdownTitle:Ljava/lang/String;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mListPop:Lcom/hozon/widget/PopupWindow;

.field private mLlNoItem:Landroid/widget/LinearLayout;

.field private mLlRoot:Landroid/widget/LinearLayout;

.field private mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

.field private mOnItemClickListener:Lcom/hozon/widget/DropdownView$OnItemClickListener;

.field private mTvDropdownTitle:Landroid/widget/TextView;

.field private mTvNoItem:Landroid/widget/TextView;

.field private mView:Landroid/view/View;

.field private mWindowType:I

.field private noItemNotice:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "dropdownTitle",
            "list"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lcom/hozon/widget/DropdownView;->mAffectSystemUI:Z

    const/4 v0, -0x1

    .line 49
    iput v0, p0, Lcom/hozon/widget/DropdownView;->mCurrentSelectedPosition:I

    const/16 v0, 0x3e8

    .line 51
    iput v0, p0, Lcom/hozon/widget/DropdownView;->mWindowType:I

    .line 67
    iput-object p1, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    .line 68
    iput-object p2, p0, Lcom/hozon/widget/DropdownView;->mDropdownTitle:Ljava/lang/String;

    .line 69
    invoke-direct {p0, p3}, Lcom/hozon/widget/DropdownView;->refreshListData(Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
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

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lcom/hozon/widget/DropdownView;->mAffectSystemUI:Z

    const/4 v0, -0x1

    .line 49
    iput v0, p0, Lcom/hozon/widget/DropdownView;->mCurrentSelectedPosition:I

    const/16 v0, 0x3e8

    .line 51
    iput v0, p0, Lcom/hozon/widget/DropdownView;->mWindowType:I

    .line 58
    iput-object p1, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    .line 59
    iput-object p2, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "list",
            "dropdownTitle"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/hozon/bean/DropdownBean;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lcom/hozon/widget/DropdownView;->mAffectSystemUI:Z

    const/4 v0, -0x1

    .line 49
    iput v0, p0, Lcom/hozon/widget/DropdownView;->mCurrentSelectedPosition:I

    const/16 v0, 0x3e8

    .line 51
    iput v0, p0, Lcom/hozon/widget/DropdownView;->mWindowType:I

    .line 78
    iput-object p1, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    .line 79
    iput-object p2, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    .line 80
    iput-object p3, p0, Lcom/hozon/widget/DropdownView;->mDropdownTitle:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/DropdownView;)Ljava/lang/String;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/hozon/widget/DropdownView;->mDropdownTitle:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozon/widget/DropdownView;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/hozon/widget/DropdownView;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozon/widget/DropdownView;)Landroid/view/LayoutInflater;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/hozon/widget/DropdownView;->mInflater:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozon/widget/DropdownView;)Ljava/util/List;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozon/widget/DropdownView;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/hozon/widget/DropdownView;->mCurrentSelectedPosition:I

    return p0
.end method

.method static synthetic access$402(Lcom/hozon/widget/DropdownView;I)I
    .locals 0

    .line 33
    iput p1, p0, Lcom/hozon/widget/DropdownView;->mCurrentSelectedPosition:I

    return p1
.end method

.method static synthetic access$600(Lcom/hozon/widget/DropdownView;)Landroid/content/Context;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozon/widget/DropdownView;)Lcom/hozon/widget/DropdownView$OnItemClickListener;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/hozon/widget/DropdownView;->mOnItemClickListener:Lcom/hozon/widget/DropdownView$OnItemClickListener;

    return-object p0
.end method

.method private noEnoughSpaceShow(Landroid/view/View;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "anchor"
        }
    .end annotation

    .line 342
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 343
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 344
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 346
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 347
    iget-object v1, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v1}, Lcom/hozon/widget/PopupWindow;->getHeight()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_0

    .line 348
    iget-object v3, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/hozon/utils/ScreenUtils;->getScreenHeight(Landroid/content/Context;)I

    move-result v3

    if-gt v3, v1, :cond_1

    .line 349
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    iget-object v3, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/hozon/utils/ScreenUtils;->getScreenHeight(Landroid/content/Context;)I

    move-result v3

    aget v4, v0, v2

    sub-int/2addr v3, v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {v1, v3}, Lcom/hozon/widget/PopupWindow;->setHeight(I)V

    .line 351
    :cond_1
    iget-object v1, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    const/4 v3, 0x0

    aget v4, v0, v3

    aget v0, v0, v2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {v1, p1, v3, v4, v0}, Lcom/hozon/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 352
    iget-object p1, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {p1}, Lcom/hozon/widget/PopupWindow;->update()V

    return-void
.end method

.method private refreshListData(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "list"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    .line 85
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 86
    iget-object v1, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    new-instance v2, Lcom/hozon/bean/DropdownBean;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lcom/hozon/bean/DropdownBean;-><init>(Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private show(Landroid/view/View;III)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "anchor",
            "xoff",
            "yoff",
            "gravity"
        }
    .end annotation

    .line 359
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/hozon/widget/PopupWindow;->showAsDropDown(Landroid/view/View;III)V

    return-void
.end method

.method private showViewTop(Landroid/view/View;IIZ)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "x",
            "y",
            "fromTop"
        }
    .end annotation

    .line 302
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    sub-int v0, p2, v0

    .line 303
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    iget-object v2, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v2}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    add-int/2addr v1, v2

    neg-int v1, v1

    iget-object v2, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/hozon/utils/ViewUtils;->getDropDownSpace(Landroid/content/Context;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v1, p3

    if-eqz p4, :cond_0

    .line 305
    iget-object p4, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {p4}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p4

    invoke-static {p1, p4}, Lcom/hozon/utils/ViewUtils;->hasTopSpace(Landroid/view/View;Landroid/view/View;)Z

    move-result p4

    if-nez p4, :cond_0

    .line 306
    invoke-virtual {p0, p1, p2, p3}, Lcom/hozon/widget/DropdownView;->showAsDropDown(Landroid/view/View;II)V

    return-void

    :cond_0
    const p2, 0x800003

    .line 310
    invoke-direct {p0, p1, v0, v1, p2}, Lcom/hozon/widget/DropdownView;->show(Landroid/view/View;III)V

    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    if-nez p1, :cond_0

    const-string p1, "View is null"

    .line 493
    invoke-static {p1}, Lcom/hozon/utils/FLog;->e(Ljava/lang/String;)V

    return-void

    .line 496
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string p1, "View parent is not null!"

    .line 497
    invoke-static {p1}, Lcom/hozon/utils/FLog;->e(Ljava/lang/String;)V

    return-void

    .line 500
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mLlRoot:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    .line 501
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2
    return-void
.end method

.method public addView(Landroid/view/View;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "view",
            "position"
        }
    .end annotation

    if-nez p1, :cond_0

    const-string p1, "View is null"

    .line 507
    invoke-static {p1}, Lcom/hozon/utils/FLog;->e(Ljava/lang/String;)V

    return-void

    .line 510
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string p1, "View parent is not null!"

    .line 511
    invoke-static {p1}, Lcom/hozon/utils/FLog;->e(Ljava/lang/String;)V

    return-void

    .line 514
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mLlRoot:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    .line 515
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    :cond_2
    return-void
.end method

.method public create(Lcom/hozon/widget/DropdownView$OnItemClickListener;)Lcom/hozon/widget/DropdownView;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onItemClickListener"
        }
    .end annotation

    .line 134
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/DropdownView;->mInflater:Landroid/view/LayoutInflater;

    .line 135
    sget v1, Lcom/hozon/R$layout;->view_dropdown:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/DropdownView;->mView:Landroid/view/View;

    .line 136
    new-instance v0, Lcom/hozon/widget/PopupWindow;

    iget-object v1, p0, Lcom/hozon/widget/DropdownView;->mView:Landroid/view/View;

    const/4 v2, -0x2

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v2, v3}, Lcom/hozon/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    iput-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    .line 137
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->tv_dropdown_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozon/widget/DropdownView;->mTvDropdownTitle:Landroid/widget/TextView;

    .line 138
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->tv_no_item:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozon/widget/DropdownView;->mTvNoItem:Landroid/widget/TextView;

    .line 139
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->ll_root:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozon/widget/DropdownView;->mLlRoot:Landroid/widget/LinearLayout;

    .line 140
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->ll_no_item:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozon/widget/DropdownView;->mLlNoItem:Landroid/widget/LinearLayout;

    .line 141
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->ls_dropdown:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/hozon/widget/DropdownView;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    .line 142
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v3, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 143
    new-instance v0, Lcom/hozon/widget/DropdownView$DropdownAdapter;

    invoke-direct {v0, p0}, Lcom/hozon/widget/DropdownView$DropdownAdapter;-><init>(Lcom/hozon/widget/DropdownView;)V

    iput-object v0, p0, Lcom/hozon/widget/DropdownView;->mDropdownAdapter:Lcom/hozon/widget/DropdownView$DropdownAdapter;

    .line 144
    iget-object v1, p0, Lcom/hozon/widget/DropdownView;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 145
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 146
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mLlNoItem:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 148
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    iget v1, p0, Lcom/hozon/widget/DropdownView;->mWindowType:I

    invoke-virtual {v0, v1}, Lcom/hozon/widget/PopupWindow;->setWindowLayoutType(I)V

    .line 149
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    iget-boolean v1, p0, Lcom/hozon/widget/DropdownView;->mAffectSystemUI:Z

    invoke-virtual {v0, v1}, Lcom/hozon/widget/PopupWindow;->setAffectSystemUI(Z)V

    .line 150
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mDropdownTitle:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/hozon/widget/DropdownView;->setDropdownTitle(Ljava/lang/String;)V

    .line 151
    iput-object p1, p0, Lcom/hozon/widget/DropdownView;->mOnItemClickListener:Lcom/hozon/widget/DropdownView$OnItemClickListener;

    .line 152
    iget-object p1, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {p1}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    invoke-static {v2}, Lcom/hozon/utils/MeasureUtil;->makeMeasureSpec(I)I

    move-result v0

    invoke-static {v2}, Lcom/hozon/utils/MeasureUtil;->makeMeasureSpec(I)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/view/View;->measure(II)V

    return-object p0
.end method

.method public dismiss()V
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 367
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->dismiss()V

    :cond_0
    return-void
.end method

.method public getListPop()Lcom/hozon/widget/PopupWindow;
    .locals 1

    .line 247
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    return-object v0
.end method

.method public isShowing()Z
    .locals 1

    .line 386
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 389
    :cond_0
    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    return v0
.end method

.method public onConfigurationChanged()V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NotifyDataSetChanged"
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 159
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 160
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$drawable;->bg_hud:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mDropdownAdapter:Lcom/hozon/widget/DropdownView$DropdownAdapter;

    if-eqz v0, :cond_1

    .line 163
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    .line 165
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mTvDropdownTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 166
    iget-object v1, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    sget v2, Lcom/hozon/R$color;->neutral_color_text_text5:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2
    return-void
.end method

.method public refreshDataWithPosition(Lcom/hozon/bean/DropdownBean;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dropdownBean",
            "position"
        }
    .end annotation

    .line 111
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    if-ltz p2, :cond_1

    .line 112
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p2, v0, :cond_0

    goto :goto_0

    .line 115
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 116
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    invoke-interface {v0, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 117
    iget-object p1, p0, Lcom/hozon/widget/DropdownView;->mDropdownAdapter:Lcom/hozon/widget/DropdownView$DropdownAdapter;

    if-eqz p1, :cond_1

    .line 118
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    nop

    :cond_1
    :goto_0
    return-void
.end method

.method public release()V
    .locals 2

    .line 375
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 376
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 377
    iput-object v1, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    .line 379
    :cond_0
    iput-object v1, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    return-void
.end method

.method public setAffectSystemUI(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "affect"
        }
    .end annotation

    .line 332
    iput-boolean p1, p0, Lcom/hozon/widget/DropdownView;->mAffectSystemUI:Z

    .line 333
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 334
    invoke-virtual {v0, p1}, Lcom/hozon/widget/PopupWindow;->setAffectSystemUI(Z)V

    :cond_0
    return-void
.end method

.method public setContentDescription(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "list"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 97
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 98
    iget-object v1, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozon/bean/DropdownBean;

    .line 99
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/hozon/bean/DropdownBean;->setContentDescription(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 101
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/DropdownView;->mDropdownAdapter:Lcom/hozon/widget/DropdownView$DropdownAdapter;

    if-eqz p1, :cond_2

    .line 102
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_2
    :goto_1
    return-void
.end method

.method public setCurrentSelectedPosition(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "currentSelectedPosition"
        }
    .end annotation

    .line 127
    iput p1, p0, Lcom/hozon/widget/DropdownView;->mCurrentSelectedPosition:I

    .line 128
    iget-object p1, p0, Lcom/hozon/widget/DropdownView;->mDropdownAdapter:Lcom/hozon/widget/DropdownView$DropdownAdapter;

    if-eqz p1, :cond_0

    .line 129
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public setDropdownTitle(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dropdownTitle"
        }
    .end annotation

    .line 204
    iput-object p1, p0, Lcom/hozon/widget/DropdownView;->mDropdownTitle:Ljava/lang/String;

    .line 205
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mTvDropdownTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_0

    goto :goto_0

    .line 208
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 209
    iget-object p1, p0, Lcom/hozon/widget/DropdownView;->mTvDropdownTitle:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mDropdownTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 210
    iget-object p1, p0, Lcom/hozon/widget/DropdownView;->mTvDropdownTitle:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 211
    iget-object p1, p0, Lcom/hozon/widget/DropdownView;->mTvDropdownTitle:Landroid/widget/TextView;

    new-instance v0, Lcom/hozon/widget/DropdownView$1;

    invoke-direct {v0, p0}, Lcom/hozon/widget/DropdownView$1;-><init>(Lcom/hozon/widget/DropdownView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 218
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/DropdownView;->mTvDropdownTitle:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setItemList(Ljava/util/List;)Lcom/hozon/widget/DropdownView;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/hozon/widget/DropdownView;"
        }
    .end annotation

    .line 396
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 399
    :cond_0
    invoke-direct {p0, p1}, Lcom/hozon/widget/DropdownView;->refreshListData(Ljava/util/List;)V

    .line 400
    iget-object p1, p0, Lcom/hozon/widget/DropdownView;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 402
    :try_start_0
    new-instance p1, Lcom/hozon/widget/DropdownView$DropdownAdapter;

    invoke-direct {p1, p0}, Lcom/hozon/widget/DropdownView$DropdownAdapter;-><init>(Lcom/hozon/widget/DropdownView;)V

    iput-object p1, p0, Lcom/hozon/widget/DropdownView;->mDropdownAdapter:Lcom/hozon/widget/DropdownView$DropdownAdapter;

    .line 403
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 405
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-object p0
.end method

.method public setNoItemNotice(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "noItemNotice"
        }
    .end annotation

    .line 184
    iput-object p1, p0, Lcom/hozon/widget/DropdownView;->noItemNotice:Ljava/lang/String;

    .line 185
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    return-void

    .line 188
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mLlNoItem:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 189
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mLlNoItem:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 190
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mTvNoItem:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public setOnDismissListener(Lcom/hozon/widget/PopupWindow$OnDismissListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onDismissListener"
        }
    .end annotation

    .line 195
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {v0, p1}, Lcom/hozon/widget/PopupWindow;->setOnDismissListener(Lcom/hozon/widget/PopupWindow$OnDismissListener;)V

    :cond_0
    return-void
.end method

.method public setWindowType(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowType"
        }
    .end annotation

    .line 174
    iput p1, p0, Lcom/hozon/widget/DropdownView;->mWindowType:I

    .line 175
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 176
    invoke-virtual {v0, p1}, Lcom/hozon/widget/PopupWindow;->setWindowLayoutType(I)V

    :cond_0
    return-void
.end method

.method public showAsDropDown(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "anchor"
        }
    .end annotation

    const/4 v0, 0x0

    .line 254
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/DropdownView;->showAsDropDown(Landroid/view/View;I)V

    return-void
.end method

.method public showAsDropDown(Landroid/view/View;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "anchor",
            "xoff"
        }
    .end annotation

    const/4 v0, 0x0

    .line 261
    invoke-virtual {p0, p1, p2, v0}, Lcom/hozon/widget/DropdownView;->showAsDropDown(Landroid/view/View;II)V

    return-void
.end method

.method public showAsDropDown(Landroid/view/View;II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "anchor",
            "xoff",
            "yoff"
        }
    .end annotation

    .line 268
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p2, v0

    .line 269
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/hozon/utils/ViewUtils;->getDropDownSpace(Landroid/content/Context;)I

    move-result v0

    sub-int/2addr p3, v0

    .line 270
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v1}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v1

    invoke-static {v0, p1, v1, p3}, Lcom/hozon/utils/ViewUtils;->hasBottomSpace(Landroid/content/Context;Landroid/view/View;Landroid/view/View;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x800033

    .line 271
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/DropdownView;->show(Landroid/view/View;III)V

    goto :goto_0

    .line 272
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozon/utils/ViewUtils;->hasTopSpace(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    neg-int p3, p3

    .line 273
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/hozon/utils/ViewUtils;->getDropDownSpace(Landroid/content/Context;)I

    move-result v0

    add-int/2addr p3, v0

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/DropdownView;->showViewTop(Landroid/view/View;IIZ)V

    goto :goto_0

    .line 275
    :cond_1
    invoke-direct {p0, p1}, Lcom/hozon/widget/DropdownView;->noEnoughSpaceShow(Landroid/view/View;)V

    :goto_0
    return-void
.end method

.method public showAtViewTop(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    const/4 v0, 0x0

    .line 284
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/DropdownView;->showAtViewTop(Landroid/view/View;I)V

    return-void
.end method

.method public showAtViewTop(Landroid/view/View;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "view",
            "x"
        }
    .end annotation

    const/4 v0, 0x0

    .line 291
    invoke-virtual {p0, p1, p2, v0}, Lcom/hozon/widget/DropdownView;->showAtViewTop(Landroid/view/View;II)V

    return-void
.end method

.method public showAtViewTop(Landroid/view/View;II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "x",
            "y"
        }
    .end annotation

    const/4 v0, 0x1

    .line 298
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/DropdownView;->showViewTop(Landroid/view/View;IIZ)V

    return-void
.end method

.method public showNoAttachedViewBottom(II)V
    .locals 3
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

    .line 327
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    sget v1, Lcom/hozon/R$animator;->anim_pop_enter_bottom:I

    invoke-virtual {v0, v1}, Lcom/hozon/widget/PopupWindow;->setViewEnterAnimator(I)V

    .line 328
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    const v1, 0x800003

    const/4 v2, 0x0

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/hozon/widget/PopupWindow;->showAtLocation(IIIZ)V

    return-void
.end method

.method public showNoAttachedViewTop(II)V
    .locals 3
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

    .line 318
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    sget v1, Lcom/hozon/R$animator;->anim_pop_enter_top:I

    invoke-virtual {v0, v1}, Lcom/hozon/widget/PopupWindow;->setViewEnterAnimator(I)V

    .line 319
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    const v1, 0x800003

    const/4 v2, 0x1

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/hozon/widget/PopupWindow;->showAtLocation(IIIZ)V

    return-void
.end method

.method public updateDropDownBeans(Ljava/util/List;)Lcom/hozon/widget/DropdownView;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozon/bean/DropdownBean;",
            ">;)",
            "Lcom/hozon/widget/DropdownView;"
        }
    .end annotation

    .line 415
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mListPop:Lcom/hozon/widget/PopupWindow;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 418
    :cond_0
    iput-object p1, p0, Lcom/hozon/widget/DropdownView;->mBeanList:Ljava/util/List;

    .line 419
    iget-object p1, p0, Lcom/hozon/widget/DropdownView;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 421
    :try_start_0
    new-instance p1, Lcom/hozon/widget/DropdownView$DropdownAdapter;

    invoke-direct {p1, p0}, Lcom/hozon/widget/DropdownView$DropdownAdapter;-><init>(Lcom/hozon/widget/DropdownView;)V

    iput-object p1, p0, Lcom/hozon/widget/DropdownView;->mDropdownAdapter:Lcom/hozon/widget/DropdownView$DropdownAdapter;

    .line 422
    iget-object v0, p0, Lcom/hozon/widget/DropdownView;->mLsDropdown:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 424
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-object p0
.end method
