.class public Lcom/hozon/widget/ListPopupWindow;
.super Ljava/lang/Object;
.source "ListPopupWindow.java"

# interfaces
.implements Lcom/android/internal/view/menu/ShowableListMenu;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;,
        Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;,
        Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;,
        Lcom/hozon/widget/ListPopupWindow$ListSelectorHider;,
        Lcom/hozon/widget/ListPopupWindow$PopupDataSetObserver;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final EXPAND_LIST_TIMEOUT:I = 0xfa

.field public static final INPUT_METHOD_FROM_FOCUSABLE:I = 0x0

.field public static final INPUT_METHOD_NEEDED:I = 0x1

.field public static final INPUT_METHOD_NOT_NEEDED:I = 0x2

.field public static final MATCH_PARENT:I = -0x1

.field public static final POSITION_PROMPT_ABOVE:I = 0x0

.field public static final POSITION_PROMPT_BELOW:I = 0x1

.field private static final TAG:Ljava/lang/String; = "ListPopupWindow"

.field public static final WRAP_CONTENT:I = -0x2


# instance fields
.field private mAdapter:Landroid/widget/ListAdapter;

.field private mContext:Landroid/content/Context;

.field private mDropDownAlwaysVisible:Z

.field private mDropDownAnchorView:Landroid/view/View;

.field private mDropDownGravity:I

.field private mDropDownHeight:I

.field private mDropDownHorizontalOffset:I

.field private mDropDownList:Landroid/widget/DropDownListView;

.field private mDropDownListHighlight:Landroid/graphics/drawable/Drawable;

.field private mDropDownVerticalOffset:I

.field private mDropDownVerticalOffsetSet:Z

.field private mDropDownWidth:I

.field private mDropDownWindowLayoutType:I

.field private mEpicenterBounds:Landroid/graphics/Rect;

.field private mForceIgnoreOutsideTouch:Z

.field private final mHandler:Landroid/os/Handler;

.field private final mHideSelector:Lcom/hozon/widget/ListPopupWindow$ListSelectorHider;

.field private mIsAnimatedFromAnchor:Z

.field private mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private mItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

.field mListItemExpandMaximum:I

.field private mModal:Z

.field private mObserver:Landroid/database/DataSetObserver;

.field private mOverlapAnchor:Z

.field private mOverlapAnchorSet:Z

.field mPopup:Lcom/hozon/widget/PopupWindow;

.field private mPromptPosition:I

.field private mPromptView:Landroid/view/View;

.field private final mResizePopupRunnable:Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;

.field private final mScrollListener:Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;

.field private mShowDropDownRunnable:Ljava/lang/Runnable;

.field private final mTempRect:Landroid/graphics/Rect;

.field private final mTouchInterceptor:Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 194
    sget v0, Lcom/hozon/R$attr;->listPopupWindowStyle:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/hozon/widget/ListPopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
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

    .line 205
    sget v0, Lcom/hozon/R$attr;->listPopupWindowStyle:I

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/hozon/widget/ListPopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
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

    .line 217
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/ListPopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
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

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x2

    .line 83
    iput v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownHeight:I

    .line 84
    iput v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWidth:I

    const/16 v0, 0x3ea

    .line 87
    iput v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWindowLayoutType:I

    const/4 v0, 0x1

    .line 89
    iput-boolean v0, p0, Lcom/hozon/widget/ListPopupWindow;->mIsAnimatedFromAnchor:Z

    const/4 v1, 0x0

    .line 93
    iput v1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownGravity:I

    .line 95
    iput-boolean v1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownAlwaysVisible:Z

    .line 96
    iput-boolean v1, p0, Lcom/hozon/widget/ListPopupWindow;->mForceIgnoreOutsideTouch:Z

    const v2, 0x7fffffff

    .line 97
    iput v2, p0, Lcom/hozon/widget/ListPopupWindow;->mListItemExpandMaximum:I

    .line 100
    iput v1, p0, Lcom/hozon/widget/ListPopupWindow;->mPromptPosition:I

    .line 111
    new-instance v2, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;-><init>(Lcom/hozon/widget/ListPopupWindow;Lcom/hozon/widget/ListPopupWindow$1;)V

    iput-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mResizePopupRunnable:Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;

    .line 112
    new-instance v2, Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;

    invoke-direct {v2, p0, v3}, Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;-><init>(Lcom/hozon/widget/ListPopupWindow;Lcom/hozon/widget/ListPopupWindow$1;)V

    iput-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mTouchInterceptor:Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;

    .line 113
    new-instance v2, Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;

    invoke-direct {v2, p0, v3}, Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;-><init>(Lcom/hozon/widget/ListPopupWindow;Lcom/hozon/widget/ListPopupWindow$1;)V

    iput-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mScrollListener:Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;

    .line 114
    new-instance v2, Lcom/hozon/widget/ListPopupWindow$ListSelectorHider;

    invoke-direct {v2, p0, v3}, Lcom/hozon/widget/ListPopupWindow$ListSelectorHider;-><init>(Lcom/hozon/widget/ListPopupWindow;Lcom/hozon/widget/ListPopupWindow$1;)V

    iput-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mHideSelector:Lcom/hozon/widget/ListPopupWindow$ListSelectorHider;

    .line 119
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mTempRect:Landroid/graphics/Rect;

    .line 230
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow;->mContext:Landroid/content/Context;

    .line 231
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mHandler:Landroid/os/Handler;

    .line 233
    sget-object v2, Lcom/hozon/R$styleable;->ListPopupWindow:[I

    invoke-virtual {p1, p2, v2, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v2

    .line 234
    sget v3, Lcom/hozon/R$styleable;->ListPopupWindow_dropDownHorizontalOffset:I

    invoke-virtual {v2, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v3

    iput v3, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownHorizontalOffset:I

    .line 235
    sget v3, Lcom/hozon/R$styleable;->ListPopupWindow_dropDownVerticalOffset:I

    invoke-virtual {v2, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v1

    iput v1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownVerticalOffset:I

    if-eqz v1, :cond_0

    .line 237
    iput-boolean v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownVerticalOffsetSet:Z

    .line 239
    :cond_0
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    .line 241
    new-instance v1, Lcom/hozon/widget/PopupWindow;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/hozon/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iput-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    .line 242
    invoke-virtual {v1, v0}, Lcom/hozon/widget/PopupWindow;->setInputMethodMode(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/hozon/widget/ListPopupWindow;)Landroid/widget/DropDownListView;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozon/widget/ListPopupWindow;)Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/hozon/widget/ListPopupWindow;->mResizePopupRunnable:Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozon/widget/ListPopupWindow;)Landroid/os/Handler;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/hozon/widget/ListPopupWindow;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private buildDropDown()I
    .locals 9

    .line 1151
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    const/high16 v1, -0x80000000

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_6

    .line 1152
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mContext:Landroid/content/Context;

    .line 1160
    new-instance v5, Lcom/hozon/widget/ListPopupWindow$2;

    invoke-direct {v5, p0}, Lcom/hozon/widget/ListPopupWindow$2;-><init>(Lcom/hozon/widget/ListPopupWindow;)V

    iput-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mShowDropDownRunnable:Ljava/lang/Runnable;

    .line 1170
    iget-boolean v5, p0, Lcom/hozon/widget/ListPopupWindow;->mModal:Z

    xor-int/2addr v5, v3

    invoke-virtual {p0, v0, v5}, Lcom/hozon/widget/ListPopupWindow;->createDropDownListView(Landroid/content/Context;Z)Landroid/widget/DropDownListView;

    move-result-object v5

    iput-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    .line 1171
    iget-object v6, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownListHighlight:Landroid/graphics/drawable/Drawable;

    if-eqz v6, :cond_0

    .line 1172
    invoke-virtual {v5, v6}, Landroid/widget/DropDownListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 1174
    :cond_0
    iget-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    iget-object v6, p0, Lcom/hozon/widget/ListPopupWindow;->mAdapter:Landroid/widget/ListAdapter;

    invoke-virtual {v5, v6}, Landroid/widget/DropDownListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1175
    iget-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    iget-object v6, p0, Lcom/hozon/widget/ListPopupWindow;->mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v5, v6}, Landroid/widget/DropDownListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1176
    iget-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v5, v3}, Landroid/widget/DropDownListView;->setFocusable(Z)V

    .line 1177
    iget-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v5, v3}, Landroid/widget/DropDownListView;->setFocusableInTouchMode(Z)V

    .line 1178
    iget-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    new-instance v6, Lcom/hozon/widget/ListPopupWindow$3;

    invoke-direct {v6, p0}, Lcom/hozon/widget/ListPopupWindow$3;-><init>(Lcom/hozon/widget/ListPopupWindow;)V

    invoke-virtual {v5, v6}, Landroid/widget/DropDownListView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 1193
    iget-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    iget-object v6, p0, Lcom/hozon/widget/ListPopupWindow;->mScrollListener:Lcom/hozon/widget/ListPopupWindow$PopupScrollListener;

    invoke-virtual {v5, v6}, Landroid/widget/DropDownListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 1195
    iget-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

    if-eqz v5, :cond_1

    .line 1196
    iget-object v6, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v6, v5}, Landroid/widget/DropDownListView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 1199
    :cond_1
    iget-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    .line 1201
    iget-object v6, p0, Lcom/hozon/widget/ListPopupWindow;->mPromptView:Landroid/view/View;

    if-eqz v6, :cond_5

    .line 1205
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1206
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1208
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1210
    iget v8, p0, Lcom/hozon/widget/ListPopupWindow;->mPromptPosition:I

    if-eqz v8, :cond_3

    if-eq v8, v3, :cond_2

    .line 1222
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid hint position "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/hozon/widget/ListPopupWindow;->mPromptPosition:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "ListPopupWindow"

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1212
    :cond_2
    invoke-virtual {v7, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1213
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 1217
    :cond_3
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1218
    invoke-virtual {v7, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1230
    :goto_0
    iget v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWidth:I

    if-ltz v0, :cond_4

    move v5, v1

    goto :goto_1

    :cond_4
    move v0, v4

    move v5, v0

    .line 1237
    :goto_1
    invoke-static {v0, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 1239
    invoke-virtual {v6, v0, v4}, Landroid/view/View;->measure(II)V

    .line 1241
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 1242
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    iget v6, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    add-int/2addr v5, v6

    iget v0, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v5, v0

    move v0, v5

    move-object v5, v7

    goto :goto_2

    :cond_5
    move v0, v4

    .line 1247
    :goto_2
    iget-object v6, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v6, v5}, Lcom/hozon/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    goto :goto_3

    .line 1249
    :cond_6
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPromptView:Landroid/view/View;

    if-eqz v0, :cond_7

    .line 1251
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 1252
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    add-int/2addr v0, v6

    iget v5, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v0, v5

    goto :goto_3

    :cond_7
    move v0, v4

    .line 1259
    :goto_3
    iget-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v5}, Lcom/hozon/widget/PopupWindow;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_8

    .line 1261
    iget-object v6, p0, Lcom/hozon/widget/ListPopupWindow;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 1262
    iget-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mTempRect:Landroid/graphics/Rect;

    iget v6, v5, Landroid/graphics/Rect;->top:I

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v5, v6

    .line 1266
    iget-boolean v7, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownVerticalOffsetSet:Z

    if-nez v7, :cond_9

    neg-int v6, v6

    .line 1267
    iput v6, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownVerticalOffset:I

    goto :goto_4

    .line 1270
    :cond_8
    iget-object v5, p0, Lcom/hozon/widget/ListPopupWindow;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->setEmpty()V

    move v5, v4

    .line 1275
    :cond_9
    :goto_4
    iget-object v6, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v6}, Lcom/hozon/widget/PopupWindow;->getInputMethodMode()I

    move-result v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_a

    goto :goto_5

    :cond_a
    move v3, v4

    .line 1276
    :goto_5
    iget-object v4, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->getAnchorView()Landroid/view/View;

    move-result-object v6

    iget v7, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownVerticalOffset:I

    invoke-virtual {v4, v6, v7, v3}, Lcom/hozon/widget/PopupWindow;->getMaxAvailableHeight(Landroid/view/View;IZ)I

    move-result v3

    .line 1277
    iget-boolean v4, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownAlwaysVisible:Z

    if-nez v4, :cond_e

    iget v4, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownHeight:I

    if-ne v4, v2, :cond_b

    goto :goto_7

    .line 1282
    :cond_b
    iget v3, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWidth:I

    const/4 v4, -0x2

    if-eq v3, v4, :cond_d

    const/high16 v1, 0x40000000    # 2.0f

    if-eq v3, v2, :cond_c

    .line 1290
    invoke-static {v3, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    goto :goto_6

    .line 1287
    :cond_c
    iget-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v3, p0, Lcom/hozon/widget/ListPopupWindow;->mTempRect:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    iget v3, v3, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v3

    sub-int/2addr v2, v4

    invoke-static {v2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    goto :goto_6

    .line 1284
    :cond_d
    iget-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v3, p0, Lcom/hozon/widget/ListPopupWindow;->mTempRect:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    iget v3, v3, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v3

    sub-int/2addr v2, v4

    invoke-static {v2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    :goto_6
    return v0

    :cond_e
    :goto_7
    add-int/2addr v3, v5

    return v3
.end method

.method private removePromptView()V
    .locals 2

    .line 777
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPromptView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 778
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 779
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    .line 780
    check-cast v0, Landroid/view/ViewGroup;

    .line 781
    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mPromptView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public clearListSelection()V
    .locals 2

    .line 833
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 836
    invoke-virtual {v0, v1}, Landroid/widget/DropDownListView;->setListSelectionHidden(Z)V

    .line 837
    invoke-virtual {v0}, Landroid/widget/DropDownListView;->requestLayout()V

    :cond_0
    return-void
.end method

.method public createDragToOpenListener(Landroid/view/View;)Landroid/view/View$OnTouchListener;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "src"
        }
    .end annotation

    .line 1132
    new-instance v0, Lcom/hozon/widget/ListPopupWindow$1;

    invoke-direct {v0, p0, p1}, Lcom/hozon/widget/ListPopupWindow$1;-><init>(Lcom/hozon/widget/ListPopupWindow;Landroid/view/View;)V

    return-object v0
.end method

.method createDropDownListView(Landroid/content/Context;Z)Landroid/widget/DropDownListView;
    .locals 1
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "hijackFocus"
        }
    .end annotation

    .line 937
    new-instance v0, Landroid/widget/DropDownListView;

    invoke-direct {v0, p1, p2}, Landroid/widget/DropDownListView;-><init>(Landroid/content/Context;Z)V

    return-object v0
.end method

.method public dismiss()V
    .locals 2

    .line 750
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->dismiss()V

    .line 751
    invoke-direct {p0}, Lcom/hozon/widget/ListPopupWindow;->removePromptView()V

    .line 752
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozon/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 753
    iput-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    .line 754
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mResizePopupRunnable:Lcom/hozon/widget/ListPopupWindow$ResizePopupRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public dismissImmediate()V
    .locals 2

    .line 763
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozon/widget/PopupWindow;->setExitTransition(Landroid/transition/Transition;)V

    .line 764
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->dismiss()V

    return-void
.end method

.method public getAnchorView()Landroid/view/View;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 423
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownAnchorView:Landroid/view/View;

    return-object v0
.end method

.method public getAnimationStyle()I
    .locals 1

    .line 413
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getAnimationStyle()I

    move-result v0

    return v0
.end method

.method public getBackground()Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 384
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getEpicenterBounds()Landroid/graphics/Rect;
    .locals 2
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 496
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mEpicenterBounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_0

    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mEpicenterBounds:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 546
    iget v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownHeight:I

    return v0
.end method

.method public getHorizontalOffset()I
    .locals 1

    .line 441
    iget v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownHorizontalOffset:I

    return v0
.end method

.method public getInputMethodMode()I
    .locals 1

    .line 808
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getInputMethodMode()I

    move-result v0

    return v0
.end method

.method public getListView()Landroid/widget/ListView;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 932
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    return-object v0
.end method

.method public getPromptPosition()I
    .locals 1

    .line 285
    iget v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPromptPosition:I

    return v0
.end method

.method public getSelectedItem()Ljava/lang/Object;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 882
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 885
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getSelectedItemId()J
    .locals 2

    .line 906
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    .line 909
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->getSelectedItemId()J

    move-result-wide v0

    return-wide v0
.end method

.method public getSelectedItemPosition()I
    .locals 1

    .line 894
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 897
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->getSelectedItemPosition()I

    move-result v0

    return v0
.end method

.method public getSelectedView()Landroid/view/View;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 919
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 922
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->getSelectedView()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getSoftInputMode()I
    .locals 1

    .line 367
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getSoftInputMode()I

    move-result v0

    return v0
.end method

.method public getVerticalOffset()I
    .locals 1

    .line 459
    iget-boolean v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownVerticalOffsetSet:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 462
    :cond_0
    iget v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownVerticalOffset:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 513
    iget v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWidth:I

    return v0
.end method

.method public final isConfirmKey(I)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keyCode"
        }
    .end annotation

    const/16 v0, 0x17

    if-eq p1, v0, :cond_0

    const/16 v0, 0x3e

    if-eq p1, v0, :cond_0

    const/16 v0, 0x42

    if-eq p1, v0, :cond_0

    const/16 v0, 0xa0

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public isDropDownAlwaysVisible()Z
    .locals 1

    .line 344
    iget-boolean v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownAlwaysVisible:Z

    return v0
.end method

.method public isInputMethodNotNeeded()Z
    .locals 2

    .line 854
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getInputMethodMode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isModal()Z
    .locals 1

    .line 308
    iget-boolean v0, p0, Lcom/hozon/widget/ListPopupWindow;->mModal:Z

    return v0
.end method

.method public isShowing()Z
    .locals 1

    .line 846
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    return v0
.end method

.method mlookForSelectablePosition(IZ)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "position",
            "lookDown"
        }
    .end annotation

    .line 726
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    .line 727
    iget-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v2}, Landroid/widget/DropDownListView;->isInTouchMode()Z

    move-result v2

    if-nez v2, :cond_2

    .line 728
    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v2

    .line 729
    iget-object v3, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v3}, Landroid/widget/DropDownListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    invoke-interface {v3}, Landroid/widget/ListAdapter;->areAllItemsEnabled()Z

    move-result v3

    if-nez v3, :cond_1

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 731
    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_0
    if-ge p1, v2, :cond_1

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result p2

    if-nez p2, :cond_1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 p2, v2, -0x1

    .line 734
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_1
    if-ltz p1, :cond_1

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result p2

    if-nez p2, :cond_1

    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    :cond_1
    if-ltz p1, :cond_2

    if-ge p1, v2, :cond_2

    move v1, p1

    :cond_2
    return v1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 9
    .param p2    # Landroid/view/KeyEvent;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keyCode",
            "event"
        }
    .end annotation

    .line 963
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    const/16 v0, 0x3e

    if-eq p1, v0, :cond_a

    .line 969
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->getSelectedItemPosition()I

    move-result v0

    if-gez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/hozon/widget/ListPopupWindow;->isConfirmKey(I)Z

    move-result v0

    if-nez v0, :cond_a

    .line 970
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->getSelectedItemPosition()I

    move-result v0

    .line 973
    iget-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v2}, Lcom/hozon/widget/PopupWindow;->isAboveAnchor()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    .line 975
    iget-object v4, p0, Lcom/hozon/widget/ListPopupWindow;->mAdapter:Landroid/widget/ListAdapter;

    const v5, 0x7fffffff

    const/high16 v6, -0x80000000

    if-eqz v4, :cond_3

    .line 982
    invoke-interface {v4}, Landroid/widget/ListAdapter;->areAllItemsEnabled()Z

    move-result v5

    if-eqz v5, :cond_1

    move v6, v1

    goto :goto_0

    .line 983
    :cond_1
    invoke-virtual {p0, v1, v3}, Lcom/hozon/widget/ListPopupWindow;->mlookForSelectablePosition(IZ)I

    move-result v6

    .line 984
    :goto_0
    invoke-interface {v4}, Landroid/widget/ListAdapter;->getCount()I

    move-result v4

    sub-int/2addr v4, v3

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v4, v1}, Lcom/hozon/widget/ListPopupWindow;->mlookForSelectablePosition(IZ)I

    move-result v4

    :goto_1
    move v5, v6

    move v6, v4

    :cond_3
    const/16 v4, 0x13

    if-eqz v2, :cond_4

    if-ne p1, v4, :cond_4

    if-le v0, v5, :cond_5

    :cond_4
    const/16 v7, 0x14

    if-nez v2, :cond_6

    if-ne p1, v7, :cond_6

    if-lt v0, v6, :cond_6

    .line 990
    :cond_5
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->clearListSelection()V

    .line 991
    iget-object p1, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {p1, v3}, Lcom/hozon/widget/PopupWindow;->setInputMethodMode(I)V

    .line 992
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->show()V

    return v3

    .line 997
    :cond_6
    iget-object v8, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v8, v1}, Landroid/widget/DropDownListView;->setListSelectionHidden(Z)V

    .line 1000
    iget-object v8, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v8, p1, p2}, Landroid/widget/DropDownListView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p2

    if-eqz p2, :cond_8

    .line 1006
    iget-object p2, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Lcom/hozon/widget/PopupWindow;->setInputMethodMode(I)V

    .line 1011
    iget-object p2, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {p2}, Landroid/widget/DropDownListView;->requestFocusFromTouch()Z

    .line 1012
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->show()V

    if-eq p1, v4, :cond_7

    if-eq p1, v7, :cond_7

    const/16 p2, 0x17

    if-eq p1, p2, :cond_7

    const/16 p2, 0x42

    if-eq p1, p2, :cond_7

    const/16 p2, 0xa0

    if-eq p1, p2, :cond_7

    goto :goto_2

    :cond_7
    return v3

    :cond_8
    if-eqz v2, :cond_9

    if-ne p1, v7, :cond_9

    if-ne v0, v6, :cond_a

    return v3

    :cond_9
    if-nez v2, :cond_a

    if-ne p1, v4, :cond_a

    if-ne v0, v5, :cond_a

    return v3

    :cond_a
    :goto_2
    return v1
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 2
    .param p2    # Landroid/view/KeyEvent;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keyCode",
            "event"
        }
    .end annotation

    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 1087
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1090
    iget-object p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownAnchorView:Landroid/view/View;

    .line 1091
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_1

    .line 1092
    invoke-virtual {p1}, Landroid/view/View;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1094
    invoke-virtual {p1, p2, p0}, Landroid/view/KeyEvent$DispatcherState;->startTracking(Landroid/view/KeyEvent;Ljava/lang/Object;)V

    :cond_0
    return v1

    .line 1097
    :cond_1
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_3

    .line 1098
    invoke-virtual {p1}, Landroid/view/View;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1100
    invoke-virtual {p1, p2}, Landroid/view/KeyEvent$DispatcherState;->handleUpEvent(Landroid/view/KeyEvent;)V

    .line 1102
    :cond_2
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isTracking()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result p1

    if-nez p1, :cond_3

    .line 1103
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->dismiss()V

    return v1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p2    # Landroid/view/KeyEvent;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keyCode",
            "event"
        }
    .end annotation

    .line 1052
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->getSelectedItemPosition()I

    move-result v0

    if-ltz v0, :cond_1

    .line 1053
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v0, p1, p2}, Landroid/widget/DropDownListView;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1054
    invoke-virtual {p0, p1}, Lcom/hozon/widget/ListPopupWindow;->isConfirmKey(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1057
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->dismiss()V

    :cond_0
    return p2

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public performItemClick(I)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 865
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 866
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    if-eqz v0, :cond_0

    .line 867
    iget-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    .line 868
    invoke-virtual {v2}, Landroid/widget/DropDownListView;->getFirstVisiblePosition()I

    move-result v0

    sub-int v0, p1, v0

    invoke-virtual {v2, v0}, Landroid/widget/DropDownListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 869
    invoke-virtual {v2}, Landroid/widget/DropDownListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    .line 870
    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v5

    move v4, p1

    invoke-interface/range {v1 .. v6}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public postShow()V
    .locals 2

    .line 620
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mShowDropDownRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
    .locals 2
    .param p1    # Landroid/widget/ListAdapter;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "adapter"
        }
    .end annotation

    .line 252
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mObserver:Landroid/database/DataSetObserver;

    if-nez v0, :cond_0

    .line 253
    new-instance v0, Lcom/hozon/widget/ListPopupWindow$PopupDataSetObserver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/hozon/widget/ListPopupWindow$PopupDataSetObserver;-><init>(Lcom/hozon/widget/ListPopupWindow;Lcom/hozon/widget/ListPopupWindow$1;)V

    iput-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mObserver:Landroid/database/DataSetObserver;

    goto :goto_0

    .line 254
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v1, :cond_1

    .line 255
    invoke-interface {v1, v0}, Landroid/widget/ListAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 257
    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz p1, :cond_2

    .line 259
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mObserver:Landroid/database/DataSetObserver;

    invoke-interface {p1, v0}, Landroid/widget/ListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 262
    :cond_2
    iget-object p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    if-eqz p1, :cond_3

    .line 263
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mAdapter:Landroid/widget/ListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/DropDownListView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_3
    return-void
.end method

.method public setAnchorView(Landroid/view/View;)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "anchor"
        }
    .end annotation

    .line 433
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownAnchorView:Landroid/view/View;

    return-void
.end method

.method public setAnimationStyle(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animationStyle"
        }
    .end annotation

    .line 402
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/PopupWindow;->setAnimationStyle(I)V

    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    .line 393
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setContentWidth(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 533
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 535
    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 536
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mTempRect:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v0, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v0

    add-int/2addr v1, p1

    iput v1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWidth:I

    goto :goto_0

    .line 538
    :cond_0
    invoke-virtual {p0, p1}, Lcom/hozon/widget/ListPopupWindow;->setWidth(I)V

    :goto_0
    return-void
.end method

.method public setDropDownAlwaysVisible(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dropDownAlwaysVisible"
        }
    .end annotation

    .line 335
    iput-boolean p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownAlwaysVisible:Z

    return-void
.end method

.method public setDropDownGravity(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 506
    iput p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownGravity:I

    return-void
.end method

.method public setEpicenterBounds(Landroid/graphics/Rect;)V
    .locals 1
    .param p1    # Landroid/graphics/Rect;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bounds"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 484
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mEpicenterBounds:Landroid/graphics/Rect;

    return-void
.end method

.method public setForceIgnoreOutsideTouch(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "forceIgnoreOutsideTouch"
        }
    .end annotation

    .line 320
    iput-boolean p1, p0, Lcom/hozon/widget/ListPopupWindow;->mForceIgnoreOutsideTouch:Z

    return-void
.end method

.method public setHeight(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    if-gez p1, :cond_1

    const/4 v0, -0x2

    if-eq v0, p1, :cond_1

    const/4 v0, -0x1

    if-eq v0, p1, :cond_1

    .line 558
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    .line 559
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Negative value "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " passed to ListPopupWindow#setHeight produces undefined results"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ListPopupWindow"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 561
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid height. Must be a positive value, MATCH_PARENT, or WRAP_CONTENT."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 564
    :cond_1
    :goto_0
    iput p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownHeight:I

    return-void
.end method

.method public setHorizontalOffset(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "offset"
        }
    .end annotation

    .line 451
    iput p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownHorizontalOffset:I

    return-void
.end method

.method public setInputMethodMode(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .line 799
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/PopupWindow;->setInputMethodMode(I)V

    return-void
.end method

.method setListItemExpandMax(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "max"
        }
    .end annotation

    .line 948
    iput p1, p0, Lcom/hozon/widget/ListPopupWindow;->mListItemExpandMaximum:I

    return-void
.end method

.method public setListSelector(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selector"
        }
    .end annotation

    .line 376
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownListHighlight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setModal(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "modal"
        }
    .end annotation

    .line 298
    iput-boolean p1, p0, Lcom/hozon/widget/ListPopupWindow;->mModal:Z

    .line 299
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/PopupWindow;->setFocusable(Z)V

    return-void
.end method

.method public setOnDismissListener(Lcom/hozon/widget/PopupWindow$OnDismissListener;)V
    .locals 1
    .param p1    # Lcom/hozon/widget/PopupWindow$OnDismissListener;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 773
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/PopupWindow;->setOnDismissListener(Lcom/hozon/widget/PopupWindow$OnDismissListener;)V

    return-void
.end method

.method public setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 0
    .param p1    # Landroid/widget/AdapterView$OnItemClickListener;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickListener"
        }
    .end annotation

    .line 586
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow;->mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    return-void
.end method

.method public setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V
    .locals 0
    .param p1    # Landroid/widget/AdapterView$OnItemSelectedListener;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectedListener"
        }
    .end annotation

    .line 596
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow;->mItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

    return-void
.end method

.method public setOverlapAnchor(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "overlap"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1310
    iput-boolean v0, p0, Lcom/hozon/widget/ListPopupWindow;->mOverlapAnchorSet:Z

    .line 1311
    iput-boolean p1, p0, Lcom/hozon/widget/ListPopupWindow;->mOverlapAnchor:Z

    return-void
.end method

.method public setPromptPosition(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 276
    iput p1, p0, Lcom/hozon/widget/ListPopupWindow;->mPromptPosition:I

    return-void
.end method

.method public setPromptView(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "prompt"
        }
    .end annotation

    .line 606
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 608
    invoke-direct {p0}, Lcom/hozon/widget/ListPopupWindow;->removePromptView()V

    .line 610
    :cond_0
    iput-object p1, p0, Lcom/hozon/widget/ListPopupWindow;->mPromptView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 612
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->show()V

    :cond_1
    return-void
.end method

.method public setSelection(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 818
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    .line 819
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 820
    invoke-virtual {v0, v1}, Landroid/widget/DropDownListView;->setListSelectionHidden(Z)V

    .line 821
    invoke-virtual {v0, p1}, Landroid/widget/DropDownListView;->setSelection(I)V

    .line 822
    invoke-virtual {v0}, Landroid/widget/DropDownListView;->getChoiceMode()I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 823
    invoke-virtual {v0, p1, v1}, Landroid/widget/DropDownListView;->setItemChecked(IZ)V

    :cond_0
    return-void
.end method

.method public setSoftInputMode(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .line 357
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/PopupWindow;->setSoftInputMode(I)V

    return-void
.end method

.method public setVerticalOffset(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "offset"
        }
    .end annotation

    .line 472
    iput p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownVerticalOffset:I

    const/4 p1, 0x1

    .line 473
    iput-boolean p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownVerticalOffsetSet:Z

    return-void
.end method

.method public setWidth(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 523
    iput p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWidth:I

    return-void
.end method

.method public setWindowLayoutType(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutType"
        }
    .end annotation

    .line 576
    iput p1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWindowLayoutType:I

    return-void
.end method

.method public show()V
    .locals 14

    .line 629
    invoke-direct {p0}, Lcom/hozon/widget/ListPopupWindow;->buildDropDown()I

    move-result v0

    .line 631
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->isInputMethodNotNeeded()Z

    move-result v1

    .line 632
    iget-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    xor-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Lcom/hozon/widget/PopupWindow;->setAllowScrollingAnchorParent(Z)V

    .line 633
    iget-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    iget v3, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWindowLayoutType:I

    invoke-virtual {v2, v3}, Lcom/hozon/widget/PopupWindow;->setWindowLayoutType(I)V

    .line 635
    iget-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v2}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v2

    const/16 v3, 0x1a

    const/4 v4, 0x1

    const/4 v5, -0x2

    const/4 v6, 0x0

    const/4 v7, -0x1

    if-eqz v2, :cond_c

    .line 636
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->getAnchorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 641
    :cond_0
    iget v2, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWidth:I

    if-ne v2, v7, :cond_1

    move v2, v7

    goto :goto_0

    :cond_1
    if-ne v2, v5, :cond_2

    .line 646
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->getAnchorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 652
    :cond_2
    :goto_0
    iget v8, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownHeight:I

    if-ne v8, v7, :cond_7

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    move v0, v7

    :goto_1
    if-eqz v1, :cond_5

    .line 657
    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    iget v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWidth:I

    if-ne v5, v7, :cond_4

    move v5, v7

    goto :goto_2

    :cond_4
    move v5, v6

    :goto_2
    invoke-virtual {v1, v5}, Lcom/hozon/widget/PopupWindow;->setWidth(I)V

    .line 658
    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v1, v6}, Lcom/hozon/widget/PopupWindow;->setHeight(I)V

    goto :goto_4

    .line 660
    :cond_5
    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    iget v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWidth:I

    if-ne v5, v7, :cond_6

    move v5, v7

    goto :goto_3

    :cond_6
    move v5, v6

    :goto_3
    invoke-virtual {v1, v5}, Lcom/hozon/widget/PopupWindow;->setWidth(I)V

    .line 661
    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v1, v7}, Lcom/hozon/widget/PopupWindow;->setHeight(I)V

    goto :goto_4

    :cond_7
    if-ne v8, v5, :cond_8

    goto :goto_4

    :cond_8
    move v0, v8

    .line 669
    :goto_4
    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    iget-boolean v5, p0, Lcom/hozon/widget/ListPopupWindow;->mForceIgnoreOutsideTouch:Z

    if-nez v5, :cond_9

    iget-boolean v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownAlwaysVisible:Z

    if-nez v5, :cond_9

    goto :goto_5

    :cond_9
    move v4, v6

    :goto_5
    invoke-virtual {v1, v4}, Lcom/hozon/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 671
    iget-object v8, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->getAnchorView()Landroid/view/View;

    move-result-object v9

    iget v10, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownHorizontalOffset:I

    iget v11, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownVerticalOffset:I

    if-gez v2, :cond_a

    move v12, v7

    goto :goto_6

    :cond_a
    move v12, v2

    :goto_6
    if-gez v0, :cond_b

    move v13, v7

    goto :goto_7

    :cond_b
    move v13, v0

    :goto_7
    invoke-virtual/range {v8 .. v13}, Lcom/hozon/widget/PopupWindow;->update(Landroid/view/View;IIII)V

    .line 672
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v3, :cond_16

    .line 673
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->restoreDefaultFocus()Z

    goto/16 :goto_b

    .line 677
    :cond_c
    iget v1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownWidth:I

    if-ne v1, v7, :cond_d

    move v1, v7

    goto :goto_8

    :cond_d
    if-ne v1, v5, :cond_e

    .line 681
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->getAnchorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 688
    :cond_e
    :goto_8
    iget v2, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownHeight:I

    if-ne v2, v7, :cond_f

    move v0, v7

    goto :goto_9

    :cond_f
    if-ne v2, v5, :cond_10

    goto :goto_9

    :cond_10
    move v0, v2

    .line 698
    :goto_9
    iget-object v2, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v2, v1}, Lcom/hozon/widget/PopupWindow;->setWidth(I)V

    .line 699
    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v1, v0}, Lcom/hozon/widget/PopupWindow;->setHeight(I)V

    .line 704
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    iget-boolean v1, p0, Lcom/hozon/widget/ListPopupWindow;->mForceIgnoreOutsideTouch:Z

    if-nez v1, :cond_11

    iget-boolean v1, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownAlwaysVisible:Z

    if-nez v1, :cond_11

    goto :goto_a

    :cond_11
    move v4, v6

    :goto_a
    invoke-virtual {v0, v4}, Lcom/hozon/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 705
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mTouchInterceptor:Lcom/hozon/widget/ListPopupWindow$PopupTouchInterceptor;

    invoke-virtual {v0, v1}, Lcom/hozon/widget/PopupWindow;->setTouchInterceptor(Landroid/view/View$OnTouchListener;)V

    .line 706
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mEpicenterBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Lcom/hozon/widget/PopupWindow;->setEpicenterBounds(Landroid/graphics/Rect;)V

    .line 707
    iget-boolean v0, p0, Lcom/hozon/widget/ListPopupWindow;->mOverlapAnchorSet:Z

    if-eqz v0, :cond_12

    .line 708
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    iget-boolean v1, p0, Lcom/hozon/widget/ListPopupWindow;->mOverlapAnchor:Z

    invoke-virtual {v0, v1}, Lcom/hozon/widget/PopupWindow;->setOverlapAnchor(Z)V

    .line 710
    :cond_12
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->getAnchorView()Landroid/view/View;

    move-result-object v1

    iget v2, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownHorizontalOffset:I

    iget v4, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownVerticalOffset:I

    iget v5, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownGravity:I

    invoke-virtual {v0, v1, v2, v4, v5}, Lcom/hozon/widget/PopupWindow;->showAsDropDown(Landroid/view/View;III)V

    .line 711
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v0, v7}, Landroid/widget/DropDownListView;->setSelection(I)V

    .line 712
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v3, :cond_13

    .line 713
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mPopup:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->restoreDefaultFocus()Z

    .line 716
    :cond_13
    iget-boolean v0, p0, Lcom/hozon/widget/ListPopupWindow;->mModal:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mDropDownList:Landroid/widget/DropDownListView;

    invoke-virtual {v0}, Landroid/widget/DropDownListView;->isInTouchMode()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 717
    :cond_14
    invoke-virtual {p0}, Lcom/hozon/widget/ListPopupWindow;->clearListSelection()V

    .line 719
    :cond_15
    iget-boolean v0, p0, Lcom/hozon/widget/ListPopupWindow;->mModal:Z

    if-nez v0, :cond_16

    .line 720
    iget-object v0, p0, Lcom/hozon/widget/ListPopupWindow;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozon/widget/ListPopupWindow;->mHideSelector:Lcom/hozon/widget/ListPopupWindow$ListSelectorHider;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_16
    :goto_b
    return-void
.end method
