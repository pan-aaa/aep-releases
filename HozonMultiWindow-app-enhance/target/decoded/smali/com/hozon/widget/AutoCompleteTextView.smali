.class public Lcom/hozon/widget/AutoCompleteTextView;
.super Landroid/widget/EditText;
.source "AutoCompleteTextView.java"

# interfaces
.implements Lcom/hozon/widget/Filter$FilterListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;,
        Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;,
        Lcom/hozon/widget/AutoCompleteTextView$OnDismissListener;,
        Lcom/hozon/widget/AutoCompleteTextView$Validator;,
        Lcom/hozon/widget/AutoCompleteTextView$DropDownItemClickListener;,
        Lcom/hozon/widget/AutoCompleteTextView$InputMethodMode;,
        Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;
    }
.end annotation


# static fields
.field static final DEBUG:Z = false

.field static final EXPAND_MAX:I = 0x3

.field static final TAG:Ljava/lang/String; = "AutoCompleteTextView"


# instance fields
.field private mAdapter:Landroid/widget/ListAdapter;

.field private mAutoCompleteTextWatcher:Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;

.field private mBlockCompletion:Z

.field private mDropDownAnchorId:I

.field private mDropDownDismissedOnCompletion:Z

.field private mFilter:Lcom/hozon/widget/Filter;

.field private mHintResource:I

.field private mHintText:Ljava/lang/CharSequence;

.field private mHintView:Landroid/widget/TextView;

.field private mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private mItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

.field private mLastKeyCode:I

.field private mObserver:Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;

.field private final mPassThroughClickListener:Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;

.field private final mPopup:Lcom/hozon/widget/ListPopupWindow;

.field private mPopupCanBeUpdated:Z

.field private final mPopupContext:Landroid/content/Context;

.field private mThreshold:I

.field private mValidator:Lcom/hozon/widget/AutoCompleteTextView$Validator;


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

    .line 156
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/AutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 168
    sget v0, Lcom/hozon/R$attr;->autoCompleteTextViewStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/AutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 184
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/AutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 6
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

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 205
    invoke-direct/range {v0 .. v5}, Lcom/hozon/widget/AutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILandroid/content/res/Resources$Theme;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILandroid/content/res/Resources$Theme;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr",
            "defStyleRes",
            "popupTheme"
        }
    .end annotation

    .line 231
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 v0, 0x1

    .line 132
    iput-boolean v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mDropDownDismissedOnCompletion:Z

    const/4 v1, 0x0

    .line 134
    iput v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mLastKeyCode:I

    const/4 v2, 0x0

    .line 137
    iput-object v2, p0, Lcom/hozon/widget/AutoCompleteTextView;->mValidator:Lcom/hozon/widget/AutoCompleteTextView$Validator;

    .line 144
    iput-boolean v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopupCanBeUpdated:Z

    .line 233
    sget-object v3, Lcom/hozon/R$styleable;->AutoCompleteTextView:[I

    invoke-virtual {p1, p2, v3, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v3

    if-eqz p5, :cond_0

    .line 237
    new-instance v1, Landroid/view/ContextThemeWrapper;

    invoke-direct {v1, p1, p5}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;Landroid/content/res/Resources$Theme;)V

    iput-object v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopupContext:Landroid/content/Context;

    goto :goto_0

    .line 239
    :cond_0
    sget p5, Lcom/hozon/R$styleable;->AutoCompleteTextView_popupTheme:I

    invoke-virtual {v3, p5, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p5

    if-eqz p5, :cond_1

    .line 242
    new-instance v1, Landroid/view/ContextThemeWrapper;

    invoke-direct {v1, p1, p5}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopupContext:Landroid/content/Context;

    goto :goto_0

    .line 244
    :cond_1
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopupContext:Landroid/content/Context;

    .line 250
    :goto_0
    iget-object p5, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopupContext:Landroid/content/Context;

    if-eq p5, p1, :cond_2

    .line 251
    sget-object p1, Lcom/hozon/R$styleable;->AutoCompleteTextView:[I

    invoke-virtual {p5, p2, p1, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    goto :goto_1

    :cond_2
    move-object p1, v3

    .line 257
    :goto_1
    sget p5, Lcom/hozon/R$styleable;->AutoCompleteTextView_dropDownSelector:I

    invoke-virtual {p1, p5}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p5

    .line 259
    sget v1, Lcom/hozon/R$styleable;->AutoCompleteTextView_dropDownWidth:I

    const/4 v4, -0x2

    invoke-virtual {p1, v1, v4}, Landroid/content/res/TypedArray;->getLayoutDimension(II)I

    move-result v1

    .line 261
    sget v5, Lcom/hozon/R$styleable;->AutoCompleteTextView_dropDownHeight:I

    invoke-virtual {p1, v5, v4}, Landroid/content/res/TypedArray;->getLayoutDimension(II)I

    move-result v4

    .line 263
    sget v5, Lcom/hozon/R$styleable;->AutoCompleteTextView_completionHintView:I

    sget v6, Lcom/hozon/R$layout;->simple_dropdown_hint:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    .line 265
    sget v6, Lcom/hozon/R$styleable;->AutoCompleteTextView_completionHint:I

    invoke-virtual {p1, v6}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v6

    if-eq p1, v3, :cond_3

    .line 269
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 272
    :cond_3
    new-instance p1, Lcom/hozon/widget/ListPopupWindow;

    iget-object v7, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopupContext:Landroid/content/Context;

    invoke-direct {p1, v7, p2, p3, p4}, Lcom/hozon/widget/ListPopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    const/16 p2, 0x10

    .line 273
    invoke-virtual {p1, p2}, Lcom/hozon/widget/ListPopupWindow;->setSoftInputMode(I)V

    .line 274
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1, v0}, Lcom/hozon/widget/ListPopupWindow;->setPromptPosition(I)V

    .line 275
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1, p5}, Lcom/hozon/widget/ListPopupWindow;->setListSelector(Landroid/graphics/drawable/Drawable;)V

    .line 276
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    new-instance p2, Lcom/hozon/widget/AutoCompleteTextView$DropDownItemClickListener;

    invoke-direct {p2, p0, v2}, Lcom/hozon/widget/AutoCompleteTextView$DropDownItemClickListener;-><init>(Lcom/hozon/widget/AutoCompleteTextView;Lcom/hozon/widget/AutoCompleteTextView$1;)V

    invoke-virtual {p1, p2}, Lcom/hozon/widget/ListPopupWindow;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 281
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1, v1}, Lcom/hozon/widget/ListPopupWindow;->setWidth(I)V

    .line 282
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1, v4}, Lcom/hozon/widget/ListPopupWindow;->setHeight(I)V

    .line 285
    iput v5, p0, Lcom/hozon/widget/AutoCompleteTextView;->mHintResource:I

    .line 286
    invoke-virtual {p0, v6}, Lcom/hozon/widget/AutoCompleteTextView;->setCompletionHint(Ljava/lang/CharSequence;)V

    .line 293
    sget p1, Lcom/hozon/R$styleable;->AutoCompleteTextView_dropDownAnchor:I

    const/4 p2, -0x1

    invoke-virtual {v3, p1, p2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mDropDownAnchorId:I

    .line 296
    sget p1, Lcom/hozon/R$styleable;->AutoCompleteTextView_completionThreshold:I

    const/4 p2, 0x2

    invoke-virtual {v3, p1, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mThreshold:I

    .line 298
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    .line 302
    invoke-virtual {p0}, Landroid/widget/EditText;->getInputType()I

    move-result p1

    and-int/lit8 p2, p1, 0xf

    if-ne p2, v0, :cond_4

    const/high16 p2, 0x10000

    or-int/2addr p1, p2

    .line 305
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setRawInputType(I)V

    .line 308
    :cond_4
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 310
    new-instance p1, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;

    invoke-direct {p1, p0, v2}, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;-><init>(Lcom/hozon/widget/AutoCompleteTextView;Lcom/hozon/widget/AutoCompleteTextView$1;)V

    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mAutoCompleteTextWatcher:Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;

    .line 311
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 313
    new-instance p1, Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;

    invoke-direct {p1, p0, v2}, Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;-><init>(Lcom/hozon/widget/AutoCompleteTextView;Lcom/hozon/widget/AutoCompleteTextView$1;)V

    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPassThroughClickListener:Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;

    .line 314
    invoke-super {p0, p1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/hozon/widget/AutoCompleteTextView;I)V
    .locals 0

    .line 104
    invoke-direct {p0, p1}, Lcom/hozon/widget/AutoCompleteTextView;->updateDropDownForFilter(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/hozon/widget/AutoCompleteTextView;)Z
    .locals 0

    .line 104
    iget-boolean p0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mBlockCompletion:Z

    return p0
.end method

.method static synthetic access$600(Lcom/hozon/widget/AutoCompleteTextView;Landroid/view/View;IJ)V
    .locals 0

    .line 104
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/hozon/widget/AutoCompleteTextView;->performCompletion(Landroid/view/View;IJ)V

    return-void
.end method

.method static synthetic access$700(Lcom/hozon/widget/AutoCompleteTextView;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lcom/hozon/widget/AutoCompleteTextView;->onClickImpl()V

    return-void
.end method

.method static synthetic access$800(Lcom/hozon/widget/AutoCompleteTextView;)Landroid/widget/ListAdapter;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mAdapter:Landroid/widget/ListAdapter;

    return-object p0
.end method

.method private buildImeCompletions()V
    .locals 11

    .line 1331
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_3

    .line 1333
    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v1, :cond_3

    .line 1335
    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v2

    const/16 v3, 0x14

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1336
    new-array v3, v2, [Landroid/view/inputmethod/CompletionInfo;

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_0
    if-ge v5, v2, :cond_1

    .line 1340
    invoke-interface {v0, v5}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 1341
    invoke-interface {v0, v5}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v7

    .line 1342
    invoke-interface {v0, v5}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v8

    .line 1343
    new-instance v10, Landroid/view/inputmethod/CompletionInfo;

    .line 1344
    invoke-virtual {p0, v7}, Lcom/hozon/widget/AutoCompleteTextView;->convertSelectionToString(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-direct {v10, v8, v9, v6, v7}, Landroid/view/inputmethod/CompletionInfo;-><init>(JILjava/lang/CharSequence;)V

    aput-object v10, v3, v6

    add-int/lit8 v6, v6, 0x1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    if-eq v6, v2, :cond_2

    .line 1350
    new-array v0, v6, [Landroid/view/inputmethod/CompletionInfo;

    .line 1351
    invoke-static {v3, v4, v0, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v3, v0

    .line 1355
    :cond_2
    invoke-virtual {v1, p0, v3}, Landroid/view/inputmethod/InputMethodManager;->displayCompletions(Landroid/view/View;[Landroid/view/inputmethod/CompletionInfo;)V

    :cond_3
    return-void
.end method

.method private onClickImpl()V
    .locals 1

    .line 328
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 329
    invoke-virtual {p0, v0}, Lcom/hozon/widget/AutoCompleteTextView;->ensureImeVisible(Z)V

    :cond_0
    return-void
.end method

.method private performCompletion(Landroid/view/View;IJ)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "selectedView",
            "position",
            "id"
        }
    .end annotation

    .line 1044
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result v0

    if-eqz v0, :cond_4

    if-gez p2, :cond_0

    .line 1047
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 1049
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0, p2}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    const-string p1, "AutoCompleteTextView"

    const-string p2, "performCompletion: no selected item"

    .line 1052
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 1056
    iput-boolean v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mBlockCompletion:Z

    .line 1057
    invoke-virtual {p0, v0}, Lcom/hozon/widget/AutoCompleteTextView;->convertSelectionToString(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozon/widget/AutoCompleteTextView;->replaceText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 1058
    iput-boolean v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mBlockCompletion:Z

    .line 1060
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    if-eqz v0, :cond_4

    .line 1061
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    if-eqz p1, :cond_2

    if-gez p2, :cond_3

    .line 1064
    :cond_2
    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getSelectedView()Landroid/view/View;

    move-result-object p1

    .line 1065
    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getSelectedItemPosition()I

    move-result p2

    .line 1066
    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getSelectedItemId()J

    move-result-wide p3

    :cond_3
    move-object v3, p1

    move v4, p2

    move-wide v5, p3

    .line 1068
    iget-object v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getListView()Landroid/widget/ListView;

    move-result-object v2

    invoke-interface/range {v1 .. v6}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 1072
    :cond_4
    iget-boolean p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mDropDownDismissedOnCompletion:Z

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1}, Lcom/hozon/widget/ListPopupWindow;->isDropDownAlwaysVisible()Z

    move-result p1

    if-nez p1, :cond_5

    .line 1073
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->dismissDropDown()V

    :cond_5
    return-void
.end method

.method private updateDropDownForFilter(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "count"
        }
    .end annotation

    .line 1124
    invoke-virtual {p0}, Landroid/widget/EditText;->getWindowVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    return-void

    .line 1133
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->isDropDownAlwaysVisible()Z

    move-result v0

    .line 1134
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->enoughToFilter()Z

    move-result v1

    if-gtz p1, :cond_1

    if-eqz v0, :cond_2

    :cond_1
    if-eqz v1, :cond_2

    .line 1136
    invoke-virtual {p0}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Landroid/widget/EditText;->hasWindowFocus()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopupCanBeUpdated:Z

    if-eqz p1, :cond_3

    .line 1137
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->showDropDown()V

    goto :goto_0

    :cond_2
    if-nez v0, :cond_3

    .line 1139
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1140
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->dismissDropDown()V

    const/4 p1, 0x1

    .line 1144
    iput-boolean p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopupCanBeUpdated:Z

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public clearListSelection()V
    .locals 1

    .line 986
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->clearListSelection()V

    return-void
.end method

.method protected convertSelectionToString(Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectedItem"
        }
    .end annotation

    .line 978
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mFilter:Lcom/hozon/widget/Filter;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/Filter;->convertResultToString(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public dismissDropDown()V
    .locals 2

    .line 1201
    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1203
    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->displayCompletions(Landroid/view/View;[Landroid/view/inputmethod/CompletionInfo;)V

    .line 1205
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->dismiss()V

    const/4 v0, 0x0

    .line 1206
    iput-boolean v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopupCanBeUpdated:Z

    return-void
.end method

.method doAfterTextChanged()V
    .locals 2

    .line 931
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mAutoCompleteTextWatcher:Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;->afterTextChanged(Landroid/text/Editable;)V

    return-void
.end method

.method doBeforeTextChanged()V
    .locals 3

    .line 922
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mAutoCompleteTextWatcher:Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v1, v1}, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;->beforeTextChanged(Ljava/lang/CharSequence;III)V

    return-void
.end method

.method public enoughToFilter()Z
    .locals 2

    .line 878
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    iget v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mThreshold:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public ensureImeVisible(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visible"
        }
    .end annotation

    .line 1245
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    :goto_0
    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setInputMethodMode(I)V

    .line 1247
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1}, Lcom/hozon/widget/ListPopupWindow;->isDropDownAlwaysVisible()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mFilter:Lcom/hozon/widget/Filter;

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->enoughToFilter()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1248
    :cond_1
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->showDropDown()V

    :cond_2
    return-void
.end method

.method public getAdapter()Landroid/widget/ListAdapter;
    .locals 1

    .line 747
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mAdapter:Landroid/widget/ListAdapter;

    return-object v0
.end method

.method public getCompletionHint()Ljava/lang/CharSequence;
    .locals 1

    .line 373
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mHintText:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getDropDownAnchor()I
    .locals 1

    .line 446
    iget v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mDropDownAnchorId:I

    return v0
.end method

.method public getDropDownAnimationStyle()I
    .locals 1

    .line 569
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getAnimationStyle()I

    move-result v0

    return v0
.end method

.method public getDropDownBackground()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 472
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getDropDownHeight()I
    .locals 1

    .line 420
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getHeight()I

    move-result v0

    return v0
.end method

.method public getDropDownHorizontalOffset()I
    .locals 1

    .line 540
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getHorizontalOffset()I

    move-result v0

    return v0
.end method

.method public getDropDownVerticalOffset()I
    .locals 1

    .line 517
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getVerticalOffset()I

    move-result v0

    return v0
.end method

.method public getDropDownWidth()I
    .locals 1

    .line 389
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getWidth()I

    move-result v0

    return v0
.end method

.method protected getFilter()Lcom/hozon/widget/Filter;
    .locals 1

    .line 1406
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mFilter:Lcom/hozon/widget/Filter;

    return-object v0
.end method

.method public getInputMethodMode()I
    .locals 1

    .line 1277
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getInputMethodMode()I

    move-result v0

    return v0
.end method

.method public getItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 688
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    return-object v0
.end method

.method public getItemSelectedListener()Landroid/widget/AdapterView$OnItemSelectedListener;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 701
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

    return-object v0
.end method

.method public getListSelection()I
    .locals 1

    .line 1009
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getSelectedItemPosition()I

    move-result v0

    return v0
.end method

.method public getOnItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;
    .locals 1

    .line 711
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    return-object v0
.end method

.method public getOnItemSelectedListener()Landroid/widget/AdapterView$OnItemSelectedListener;
    .locals 1

    .line 721
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

    return-object v0
.end method

.method public getThreshold()I
    .locals 1

    .line 633
    iget v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mThreshold:I

    return v0
.end method

.method public getValidator()Lcom/hozon/widget/AutoCompleteTextView$Validator;
    .locals 1

    .line 1380
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mValidator:Lcom/hozon/widget/AutoCompleteTextView$Validator;

    return-object v0
.end method

.method public isDropDownAlwaysVisible()Z
    .locals 1

    .line 578
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->isDropDownAlwaysVisible()Z

    move-result v0

    return v0
.end method

.method public isDropDownDismissedOnCompletion()Z
    .locals 1

    .line 605
    iget-boolean v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mDropDownDismissedOnCompletion:Z

    return v0
.end method

.method public isInputMethodNotNeeded()Z
    .locals 2

    .line 1259
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getInputMethodMode()I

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

.method public isPerformingCompletion()Z
    .locals 1

    .line 1082
    iget-boolean v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mBlockCompletion:Z

    return v0
.end method

.method public isPopupShowing()Z
    .locals 1

    .line 966
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->isShowing()Z

    move-result v0

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 1188
    invoke-super {p0}, Landroid/widget/EditText;->onAttachedToWindow()V

    return-void
.end method

.method public onCommitCompletion(Landroid/view/inputmethod/CompletionInfo;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "completion"
        }
    .end annotation

    .line 1038
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1039
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1}, Landroid/view/inputmethod/CompletionInfo;->getPosition()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->performItemClick(I)Z

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 1193
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->dismissDropDown()V

    .line 1194
    invoke-super {p0}, Landroid/widget/EditText;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDisplayHint(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hint"
        }
    .end annotation

    .line 1158
    invoke-super {p0, p1}, Landroid/widget/EditText;->onDisplayHint(I)V

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 1161
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1}, Lcom/hozon/widget/ListPopupWindow;->isDropDownAlwaysVisible()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1162
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->dismissDropDown()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onFilterComplete(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "count"
        }
    .end annotation

    .line 1119
    invoke-direct {p0, p1}, Lcom/hozon/widget/AutoCompleteTextView;->updateDropDownForFilter(I)V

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

    .line 1170
    invoke-super {p0, p1, p2, p3}, Landroid/widget/EditText;->onFocusChanged(ZILandroid/graphics/Rect;)V

    .line 1172
    invoke-virtual {p0}, Landroid/widget/EditText;->isTemporarilyDetached()Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 1179
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->performValidation()V

    :cond_1
    if-nez p1, :cond_2

    .line 1181
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1}, Lcom/hozon/widget/ListPopupWindow;->isDropDownAlwaysVisible()Z

    move-result p1

    if-nez p1, :cond_2

    .line 1182
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->dismissDropDown()V

    :cond_2
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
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

    .line 841
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1, p2}, Lcom/hozon/widget/ListPopupWindow;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 845
    :cond_0
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result v0

    if-nez v0, :cond_2

    const/16 v0, 0x14

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 848
    :cond_1
    invoke-virtual {p2}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 849
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->performValidation()V

    .line 854
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0x3d

    if-ne p1, v0, :cond_3

    invoke-virtual {p2}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    .line 858
    :cond_3
    iput p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mLastKeyCode:I

    .line 859
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    const/4 p2, 0x0

    .line 860
    iput p2, p0, Lcom/hozon/widget/AutoCompleteTextView;->mLastKeyCode:I

    if-eqz p1, :cond_4

    .line 862
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 863
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->clearListSelection()V

    :cond_4
    return p1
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

    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 788
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    .line 789
    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->isDropDownAlwaysVisible()Z

    move-result v0

    if-nez v0, :cond_3

    .line 792
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_1

    .line 793
    invoke-virtual {p0}, Landroid/widget/EditText;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 795
    invoke-virtual {p1, p2, p0}, Landroid/view/KeyEvent$DispatcherState;->startTracking(Landroid/view/KeyEvent;Ljava/lang/Object;)V

    :cond_0
    return v1

    .line 798
    :cond_1
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_3

    .line 799
    invoke-virtual {p0}, Landroid/widget/EditText;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 801
    invoke-virtual {v0, p2}, Landroid/view/KeyEvent$DispatcherState;->handleUpEvent(Landroid/view/KeyEvent;)V

    .line 803
    :cond_2
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isTracking()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_3

    .line 804
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->dismissDropDown()V

    return v1

    .line 809
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 3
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

    .line 814
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1, p2}, Lcom/hozon/widget/ListPopupWindow;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x3d

    if-eqz v0, :cond_2

    const/16 v0, 0x17

    if-eq p1, v0, :cond_0

    if-eq p1, v2, :cond_0

    const/16 v0, 0x42

    if-eq p1, v0, :cond_0

    const/16 v0, 0xa0

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 824
    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 825
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->performCompletion()V

    :cond_1
    return v1

    .line 831
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    if-ne p1, v2, :cond_3

    invoke-virtual {p2}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 832
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->performCompletion()V

    return v1

    .line 836
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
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

    .line 1150
    invoke-super {p0, p1}, Landroid/widget/EditText;->onWindowFocusChanged(Z)V

    if-nez p1, :cond_0

    .line 1151
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1}, Lcom/hozon/widget/ListPopupWindow;->isDropDownAlwaysVisible()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1152
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->dismissDropDown()V

    :cond_0
    return-void
.end method

.method public performCompletion()V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, -0x1

    const-wide/16 v2, -0x1

    .line 1033
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/hozon/widget/AutoCompleteTextView;->performCompletion(Landroid/view/View;IJ)V

    return-void
.end method

.method protected performFiltering(Ljava/lang/CharSequence;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "text",
            "keyCode"
        }
    .end annotation

    .line 1024
    iget-object p2, p0, Lcom/hozon/widget/AutoCompleteTextView;->mFilter:Lcom/hozon/widget/Filter;

    invoke-virtual {p2, p1, p0}, Lcom/hozon/widget/Filter;->filter(Ljava/lang/CharSequence;Lcom/hozon/widget/Filter$FilterListener;)V

    return-void
.end method

.method public performValidation()V
    .locals 2

    .line 1391
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mValidator:Lcom/hozon/widget/AutoCompleteTextView$Validator;

    if-nez v0, :cond_0

    return-void

    .line 1393
    :cond_0
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 1395
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mValidator:Lcom/hozon/widget/AutoCompleteTextView$Validator;

    invoke-interface {v1, v0}, Lcom/hozon/widget/AutoCompleteTextView$Validator;->isValid(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1396
    iget-object v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mValidator:Lcom/hozon/widget/AutoCompleteTextView$Validator;

    invoke-interface {v1, v0}, Lcom/hozon/widget/AutoCompleteTextView$Validator;->fixText(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public final refreshAutoCompleteResults()V
    .locals 2

    .line 943
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->enoughToFilter()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 944
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mFilter:Lcom/hozon/widget/Filter;

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    .line 945
    iput-boolean v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopupCanBeUpdated:Z

    .line 946
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    iget v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mLastKeyCode:I

    invoke-virtual {p0, v0, v1}, Lcom/hozon/widget/AutoCompleteTextView;->performFiltering(Ljava/lang/CharSequence;I)V

    goto :goto_0

    .line 951
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->isDropDownAlwaysVisible()Z

    move-result v0

    if-nez v0, :cond_1

    .line 952
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->dismissDropDown()V

    .line 954
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mFilter:Lcom/hozon/widget/Filter;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 955
    invoke-virtual {v0, v1}, Lcom/hozon/widget/Filter;->filter(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected replaceText(Ljava/lang/CharSequence;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 1109
    invoke-virtual {p0}, Landroid/widget/EditText;->clearComposingText()V

    .line 1111
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1113
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 1114
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-static {p1, v0}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "adapter"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/widget/ListAdapter;",
            ":",
            "Lcom/hozon/widget/Filterable;",
            ">(TT;)V"
        }
    .end annotation

    .line 769
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mObserver:Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 770
    new-instance v0, Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;

    invoke-direct {v0, p0, v1}, Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;-><init>(Lcom/hozon/widget/AutoCompleteTextView;Lcom/hozon/widget/AutoCompleteTextView$1;)V

    iput-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mObserver:Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;

    goto :goto_0

    .line 771
    :cond_0
    iget-object v2, p0, Lcom/hozon/widget/AutoCompleteTextView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v2, :cond_1

    .line 772
    invoke-interface {v2, v0}, Landroid/widget/ListAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 774
    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz p1, :cond_2

    .line 777
    move-object v0, p1

    check-cast v0, Lcom/hozon/widget/Filterable;

    invoke-interface {v0}, Lcom/hozon/widget/Filterable;->getFilter()Lcom/hozon/widget/Filter;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mFilter:Lcom/hozon/widget/Filter;

    .line 778
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mObserver:Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;

    invoke-interface {p1, v0}, Landroid/widget/ListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    goto :goto_1

    .line 780
    :cond_2
    iput-object v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mFilter:Lcom/hozon/widget/Filter;

    .line 783
    :goto_1
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-virtual {p1, v0}, Lcom/hozon/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setCompletionHint(Ljava/lang/CharSequence;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hint"
        }
    .end annotation

    .line 345
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mHintText:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 347
    iget-object v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mHintView:Landroid/widget/TextView;

    if-nez v1, :cond_0

    .line 348
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopupContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iget v1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mHintResource:I

    invoke-virtual {p1, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    sget v0, Lcom/hozon/R$id;->text1:I

    .line 349
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 350
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mHintText:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mHintView:Landroid/widget/TextView;

    .line 352
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setPromptView(Landroid/view/View;)V

    goto :goto_0

    .line 354
    :cond_0
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 357
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1, v0}, Lcom/hozon/widget/ListPopupWindow;->setPromptView(Landroid/view/View;)V

    .line 358
    iput-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mHintView:Landroid/widget/TextView;

    :goto_0
    return-void
.end method

.method public setDropDownAlwaysVisible(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dropDownAlwaysVisible"
        }
    .end annotation

    .line 596
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setDropDownAlwaysVisible(Z)V

    return-void
.end method

.method public setDropDownAnchor(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 459
    iput p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mDropDownAnchorId:I

    .line 460
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/hozon/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V

    return-void
.end method

.method public setDropDownAnimationStyle(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animationStyle"
        }
    .end annotation

    .line 557
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setAnimationStyle(I)V

    return-void
.end method

.method public setDropDownBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    .line 483
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setDropDownBackgroundResource(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 494
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setDropDownDismissedOnCompletion(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dropDownDismissedOnCompletion"
        }
    .end annotation

    .line 618
    iput-boolean p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mDropDownDismissedOnCompletion:Z

    return-void
.end method

.method public setDropDownHeight(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 435
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setHeight(I)V

    return-void
.end method

.method public setDropDownHorizontalOffset(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "offset"
        }
    .end annotation

    .line 528
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setHorizontalOffset(I)V

    return-void
.end method

.method public setDropDownVerticalOffset(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "offset"
        }
    .end annotation

    .line 505
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setVerticalOffset(I)V

    return-void
.end method

.method public setDropDownWidth(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 404
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setWidth(I)V

    return-void
.end method

.method protected setFrame(IIII)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0,
            0x10,
            0x0
        }
        names = {
            "l",
            "t",
            "r",
            "b"
        }
    .end annotation

    .line 1211
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/EditText;->setFrame(IIII)Z

    move-result p1

    .line 1213
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1214
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->showDropDown()V

    :cond_0
    return p1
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

    .line 1293
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setInputMethodMode(I)V

    return-void
.end method

.method public setListSelection(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 995
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/ListPopupWindow;->setSelection(I)V

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 319
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPassThroughClickListener:Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;

    invoke-static {v0, p1}, Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;->access$302(Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setOnDismissListener(Lcom/hozon/widget/AutoCompleteTextView$OnDismissListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "dismissListener"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 732
    new-instance v0, Lcom/hozon/widget/AutoCompleteTextView$1;

    invoke-direct {v0, p0, p1}, Lcom/hozon/widget/AutoCompleteTextView$1;-><init>(Lcom/hozon/widget/AutoCompleteTextView;Lcom/hozon/widget/AutoCompleteTextView$OnDismissListener;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 738
    :goto_0
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p1, v0}, Lcom/hozon/widget/ListPopupWindow;->setOnDismissListener(Lcom/hozon/widget/PopupWindow$OnDismissListener;)V

    return-void
.end method

.method public setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "l"
        }
    .end annotation

    .line 665
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    return-void
.end method

.method public setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "l"
        }
    .end annotation

    .line 675
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "text",
            "filter"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 1093
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    .line 1095
    iput-boolean p2, p0, Lcom/hozon/widget/AutoCompleteTextView;->mBlockCompletion:Z

    .line 1096
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 1097
    iput-boolean p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mBlockCompletion:Z

    :goto_0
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

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    .line 655
    :cond_0
    iput p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mThreshold:I

    return-void
.end method

.method public setValidator(Lcom/hozon/widget/AutoCompleteTextView$Validator;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "validator"
        }
    .end annotation

    .line 1369
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView;->mValidator:Lcom/hozon/widget/AutoCompleteTextView$Validator;

    return-void
.end method

.method public showDropDown()V
    .locals 3

    .line 1300
    invoke-direct {p0}, Lcom/hozon/widget/AutoCompleteTextView;->buildImeCompletions()V

    .line 1302
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getAnchorView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1303
    iget v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mDropDownAnchorId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1304
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {p0}, Landroid/widget/EditText;->getRootView()Landroid/view/View;

    move-result-object v1

    iget v2, p0, Lcom/hozon/widget/AutoCompleteTextView;->mDropDownAnchorId:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V

    goto :goto_0

    .line 1306
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0, p0}, Lcom/hozon/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V

    .line 1309
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1311
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/ListPopupWindow;->setInputMethodMode(I)V

    .line 1312
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/hozon/widget/ListPopupWindow;->setListItemExpandMax(I)V

    .line 1314
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->show()V

    .line 1315
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->getListView()Landroid/widget/ListView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOverScrollMode(I)V

    return-void
.end method

.method public showDropDownAfterLayout()V
    .locals 1

    .line 1227
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView;->mPopup:Lcom/hozon/widget/ListPopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/ListPopupWindow;->postShow()V

    return-void
.end method
