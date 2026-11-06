.class public Lcom/hozon/widget/SearchView$SearchAutoComplete;
.super Lcom/hozon/widget/AutoCompleteTextView;
.source "SearchView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/SearchView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SearchAutoComplete"
.end annotation


# instance fields
.field private mHasPendingShowSoftInputRequest:Z

.field final mRunShowSoftInputIfNecessary:Ljava/lang/Runnable;

.field private mSearchView:Lcom/hozon/widget/SearchView;

.field private mThreshold:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 1995
    invoke-direct {p0, p1}, Lcom/hozon/widget/AutoCompleteTextView;-><init>(Landroid/content/Context;)V

    .line 1987
    new-instance p1, Lcom/hozon/widget/SearchView$SearchAutoComplete$1;

    invoke-direct {p1, p0}, Lcom/hozon/widget/SearchView$SearchAutoComplete$1;-><init>(Lcom/hozon/widget/SearchView$SearchAutoComplete;)V

    iput-object p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mRunShowSoftInputIfNecessary:Ljava/lang/Runnable;

    .line 1996
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->getThreshold()I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mThreshold:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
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

    .line 2001
    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/AutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 1987
    new-instance p1, Lcom/hozon/widget/SearchView$SearchAutoComplete$1;

    invoke-direct {p1, p0}, Lcom/hozon/widget/SearchView$SearchAutoComplete$1;-><init>(Lcom/hozon/widget/SearchView$SearchAutoComplete;)V

    iput-object p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mRunShowSoftInputIfNecessary:Ljava/lang/Runnable;

    .line 2002
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->getThreshold()I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mThreshold:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttrs"
        }
    .end annotation

    .line 2006
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/AutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 1987
    new-instance p1, Lcom/hozon/widget/SearchView$SearchAutoComplete$1;

    invoke-direct {p1, p0}, Lcom/hozon/widget/SearchView$SearchAutoComplete$1;-><init>(Lcom/hozon/widget/SearchView$SearchAutoComplete;)V

    iput-object p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mRunShowSoftInputIfNecessary:Ljava/lang/Runnable;

    .line 2007
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->getThreshold()I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mThreshold:I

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
            "defStyleAttrs",
            "defStyleRes"
        }
    .end annotation

    .line 2011
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/hozon/widget/AutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 1987
    new-instance p1, Lcom/hozon/widget/SearchView$SearchAutoComplete$1;

    invoke-direct {p1, p0}, Lcom/hozon/widget/SearchView$SearchAutoComplete$1;-><init>(Lcom/hozon/widget/SearchView$SearchAutoComplete;)V

    iput-object p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mRunShowSoftInputIfNecessary:Ljava/lang/Runnable;

    .line 2012
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->getThreshold()I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mThreshold:I

    return-void
.end method

.method static synthetic access$2000(Lcom/hozon/widget/SearchView$SearchAutoComplete;)Z
    .locals 0

    .line 1981
    invoke-direct {p0}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->isEmpty()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2500(Lcom/hozon/widget/SearchView$SearchAutoComplete;)V
    .locals 0

    .line 1981
    invoke-direct {p0}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->showSoftInputIfNecessary()V

    return-void
.end method

.method static synthetic access$500(Lcom/hozon/widget/SearchView$SearchAutoComplete;Z)V
    .locals 0

    .line 1981
    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->setImeVisibility(Z)V

    return-void
.end method

.method private getSearchViewTextMinWidthDp()I
    .locals 4

    .line 2110
    invoke-virtual {p0}, Landroid/widget/EditText;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 2111
    iget v1, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 2112
    iget v2, v0, Landroid/content/res/Configuration;->screenHeightDp:I

    .line 2113
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/16 v3, 0x3c0

    if-lt v1, v3, :cond_0

    const/16 v3, 0x2d0

    if-lt v2, v3, :cond_0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    const/16 v0, 0x100

    return v0

    :cond_0
    const/16 v0, 0x258

    if-ge v1, v0, :cond_2

    const/16 v0, 0x280

    if-lt v1, v0, :cond_1

    const/16 v0, 0x1e0

    if-lt v2, v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0xa0

    return v0

    :cond_2
    :goto_0
    const/16 v0, 0xc0

    return v0
.end method

.method private isEmpty()Z
    .locals 1

    .line 2036
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->getTrimmedLength(Ljava/lang/CharSequence;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private setImeVisibility(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "visible"
        }
    .end annotation

    .line 2151
    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 2153
    iput-boolean v1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mHasPendingShowSoftInputRequest:Z

    .line 2154
    iget-object p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mRunShowSoftInputIfNecessary:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2155
    invoke-virtual {p0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void

    .line 2159
    :cond_0
    invoke-virtual {v0, p0}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2162
    iput-boolean v1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mHasPendingShowSoftInputRequest:Z

    .line 2163
    iget-object p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mRunShowSoftInputIfNecessary:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2164
    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void

    :cond_1
    const/4 p1, 0x1

    .line 2170
    iput-boolean p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mHasPendingShowSoftInputRequest:Z

    return-void
.end method

.method private showSoftInputIfNecessary()V
    .locals 2

    .line 2143
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mHasPendingShowSoftInputRequest:Z

    if-eqz v0, :cond_0

    .line 2144
    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v1, 0x0

    .line 2145
    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 2146
    iput-boolean v1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mHasPendingShowSoftInputRequest:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public checkInputConnectionProxy(Landroid/view/View;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 2139
    iget-object v0, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mSearchView:Lcom/hozon/widget/SearchView;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public enoughToFilter()Z
    .locals 1

    .line 2091
    iget v0, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mThreshold:I

    if-lez v0, :cond_1

    invoke-super {p0}, Lcom/hozon/widget/AutoCompleteTextView;->enoughToFilter()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "editorInfo"
        }
    .end annotation

    .line 2129
    invoke-super {p0, p1}, Landroid/widget/EditText;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    move-result-object p1

    .line 2130
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mHasPendingShowSoftInputRequest:Z

    if-eqz v0, :cond_0

    .line 2131
    iget-object v0, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mRunShowSoftInputIfNecessary:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2132
    iget-object v0, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mRunShowSoftInputIfNecessary:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-object p1
.end method

.method protected onFinishInflate()V
    .locals 3

    .line 2017
    invoke-super {p0}, Landroid/widget/EditText;->onFinishInflate()V

    .line 2018
    invoke-virtual {p0}, Landroid/widget/EditText;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2019
    invoke-direct {p0}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->getSearchViewTextMinWidthDp()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x1

    invoke-static {v2, v1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setMinWidth(I)V

    return-void
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "focused",
            "direction",
            "previouslyFocusedRect"
        }
    .end annotation

    .line 2081
    invoke-super {p0, p1, p2, p3}, Lcom/hozon/widget/AutoCompleteTextView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    .line 2082
    iget-object p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mSearchView:Lcom/hozon/widget/SearchView;

    invoke-virtual {p1}, Lcom/hozon/widget/SearchView;->onTextFocusChanged()V

    return-void
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 2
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

    .line 2096
    invoke-super {p0, p1, p2}, Lcom/hozon/widget/AutoCompleteTextView;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    if-ne p1, v1, :cond_0

    .line 2097
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    const/4 p1, 0x0

    .line 2101
    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->setImeVisibility(Z)V

    :cond_0
    return v0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hasWindowFocus"
        }
    .end annotation

    .line 2063
    invoke-super {p0, p1}, Lcom/hozon/widget/AutoCompleteTextView;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 2065
    iget-object p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mSearchView:Lcom/hozon/widget/SearchView;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->hasFocus()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/widget/EditText;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 2070
    iget-object p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mSearchView:Lcom/hozon/widget/SearchView;

    invoke-static {p1}, Lcom/hozon/widget/SearchView;->access$2600(Lcom/hozon/widget/SearchView;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mHasPendingShowSoftInputRequest:Z

    :cond_0
    return-void
.end method

.method public performCompletion()V
    .locals 0

    return-void
.end method

.method protected replaceText(Ljava/lang/CharSequence;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    return-void
.end method

.method setSearchView(Lcom/hozon/widget/SearchView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "searchView"
        }
    .end annotation

    .line 2023
    iput-object p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mSearchView:Lcom/hozon/widget/SearchView;

    return-void
.end method

.method public setThreshold(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "threshold"
        }
    .end annotation

    .line 2028
    invoke-super {p0, p1}, Lcom/hozon/widget/AutoCompleteTextView;->setThreshold(I)V

    .line 2029
    iput p1, p0, Lcom/hozon/widget/SearchView$SearchAutoComplete;->mThreshold:I

    return-void
.end method
