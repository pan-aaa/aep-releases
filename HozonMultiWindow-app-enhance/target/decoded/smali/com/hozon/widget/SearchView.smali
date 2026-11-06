.class public Lcom/hozon/widget/SearchView;
.super Landroid/widget/LinearLayout;
.source "SearchView.java"

# interfaces
.implements Landroid/view/CollapsibleActionView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/SearchView$SearchAutoComplete;,
        Lcom/hozon/widget/SearchView$UpdatableTouchDelegate;,
        Lcom/hozon/widget/SearchView$SavedState;,
        Lcom/hozon/widget/SearchView$OnSuggestionListener;,
        Lcom/hozon/widget/SearchView$OnCloseListener;,
        Lcom/hozon/widget/SearchView$OnQueryTextListener;
    }
.end annotation


# static fields
.field private static final DBG:Z = false

.field private static final IME_OPTION_NO_MICROPHONE:Ljava/lang/String; = "nm"

.field private static final LOG_TAG:Ljava/lang/String; = "SearchView"


# instance fields
.field private mAppSearchData:Landroid/os/Bundle;

.field private final mBackButton:Landroid/widget/ImageView;

.field private mBackViewEnable:Z

.field private mClearingFocus:Z

.field private final mCloseButton:Landroid/widget/ImageView;

.field private mCollapsedImeOptions:I

.field private final mDropDownAnchor:Landroid/view/View;

.field private mExpandedInActionView:Z

.field private final mGoButton:Landroid/widget/ImageView;

.field private mIconified:Z

.field private mIconifiedByDefault:Z

.field private mMaxWidth:I

.field private mOldQueryText:Ljava/lang/CharSequence;

.field private mOnBackClickListener:Landroid/view/View$OnClickListener;

.field private final mOnClickListener:Landroid/view/View$OnClickListener;

.field private mOnCloseListener:Lcom/hozon/widget/SearchView$OnCloseListener;

.field private final mOnEditorActionListener:Landroid/widget/TextView$OnEditorActionListener;

.field private final mOnItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private final mOnItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

.field private mOnQueryChangeListener:Lcom/hozon/widget/SearchView$OnQueryTextListener;

.field private mOnQueryTextFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

.field private mOnSearchClickListener:Landroid/view/View$OnClickListener;

.field private mOnSuggestionListener:Lcom/hozon/widget/SearchView$OnSuggestionListener;

.field private mOnVoiceClickListener:Landroid/view/View$OnClickListener;

.field private final mOutsideDrawablesCache:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable$ConstantState;",
            ">;"
        }
    .end annotation
.end field

.field private mPendingShowSoftInput:Z

.field private mQueryHint:Ljava/lang/CharSequence;

.field private mQueryRefinement:Z

.field private mReleaseCursorRunnable:Ljava/lang/Runnable;

.field private final mSearchButton:Landroid/widget/Button;

.field private final mSearchEditFrame:Landroid/view/View;

.field private final mSearchHintIcon:Landroid/graphics/drawable/Drawable;

.field private final mSearchImg:Landroid/widget/ImageView;

.field private final mSearchPlate:Landroid/view/View;

.field private final mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

.field private mSearchSrcTextViewBounds:Landroid/graphics/Rect;

.field private mSearchSrtTextViewBoundsExpanded:Landroid/graphics/Rect;

.field private mSearchViewEnable:Z

.field private mSearchable:Lcom/hozon/utils/SearchableInfo;

.field private final mSubmitArea:Landroid/view/View;

.field private mSubmitButtonEnabled:Z

.field private final mSuggestionCommitIconResId:I

.field private final mSuggestionRowLayout:I

.field private mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

.field private mTemp:[I

.field private mTemp2:[I

.field mTextKeyListener:Landroid/view/View$OnKeyListener;

.field private mTextWatcher:Landroid/text/TextWatcher;

.field private mTouchDelegate:Lcom/hozon/widget/SearchView$UpdatableTouchDelegate;

.field private mUpdateDrawableStateRunnable:Ljava/lang/Runnable;

.field private mUserQuery:Ljava/lang/CharSequence;

.field private final mVoiceAppSearchIntent:Landroid/content/Intent;

.field private final mVoiceButton:Landroid/widget/ImageView;

.field private mVoiceButtonEnabled:Z

.field private final mVoiceWebSearchIntent:Landroid/content/Intent;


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

    .line 274
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/SearchView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 278
    sget v0, Lcom/hozon/R$attr;->searchViewStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/SearchView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 282
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/SearchView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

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

    .line 286
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 131
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextViewBounds:Landroid/graphics/Rect;

    .line 132
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrtTextViewBoundsExpanded:Landroid/graphics/Rect;

    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 133
    iput-object v1, p0, Lcom/hozon/widget/SearchView;->mTemp:[I

    new-array v0, v0, [I

    .line 134
    iput-object v0, p0, Lcom/hozon/widget/SearchView;->mTemp2:[I

    const/4 v0, 0x0

    .line 188
    iput-boolean v0, p0, Lcom/hozon/widget/SearchView;->mPendingShowSoftInput:Z

    .line 190
    new-instance v1, Lcom/hozon/widget/SearchView$1;

    invoke-direct {v1, p0}, Lcom/hozon/widget/SearchView$1;-><init>(Lcom/hozon/widget/SearchView;)V

    iput-object v1, p0, Lcom/hozon/widget/SearchView;->mUpdateDrawableStateRunnable:Ljava/lang/Runnable;

    .line 196
    new-instance v1, Lcom/hozon/widget/SearchView$2;

    invoke-direct {v1, p0}, Lcom/hozon/widget/SearchView$2;-><init>(Lcom/hozon/widget/SearchView;)V

    iput-object v1, p0, Lcom/hozon/widget/SearchView;->mReleaseCursorRunnable:Ljava/lang/Runnable;

    .line 206
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v1, p0, Lcom/hozon/widget/SearchView;->mOutsideDrawablesCache:Ljava/util/WeakHashMap;

    .line 1044
    new-instance v1, Lcom/hozon/widget/SearchView$5;

    invoke-direct {v1, p0}, Lcom/hozon/widget/SearchView$5;-><init>(Lcom/hozon/widget/SearchView;)V

    iput-object v1, p0, Lcom/hozon/widget/SearchView;->mOnClickListener:Landroid/view/View$OnClickListener;

    .line 1093
    new-instance v1, Lcom/hozon/widget/SearchView$6;

    invoke-direct {v1, p0}, Lcom/hozon/widget/SearchView$6;-><init>(Lcom/hozon/widget/SearchView;)V

    iput-object v1, p0, Lcom/hozon/widget/SearchView;->mTextKeyListener:Landroid/view/View$OnKeyListener;

    .line 1300
    new-instance v1, Lcom/hozon/widget/SearchView$7;

    invoke-direct {v1, p0}, Lcom/hozon/widget/SearchView$7;-><init>(Lcom/hozon/widget/SearchView;)V

    iput-object v1, p0, Lcom/hozon/widget/SearchView;->mOnEditorActionListener:Landroid/widget/TextView$OnEditorActionListener;

    .line 1576
    new-instance v1, Lcom/hozon/widget/SearchView$8;

    invoke-direct {v1, p0}, Lcom/hozon/widget/SearchView$8;-><init>(Lcom/hozon/widget/SearchView;)V

    iput-object v1, p0, Lcom/hozon/widget/SearchView;->mOnItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 1587
    new-instance v1, Lcom/hozon/widget/SearchView$9;

    invoke-direct {v1, p0}, Lcom/hozon/widget/SearchView$9;-><init>(Lcom/hozon/widget/SearchView;)V

    iput-object v1, p0, Lcom/hozon/widget/SearchView;->mOnItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

    .line 1869
    new-instance v1, Lcom/hozon/widget/SearchView$10;

    invoke-direct {v1, p0}, Lcom/hozon/widget/SearchView$10;-><init>(Lcom/hozon/widget/SearchView;)V

    iput-object v1, p0, Lcom/hozon/widget/SearchView;->mTextWatcher:Landroid/text/TextWatcher;

    .line 288
    sget-object v1, Lcom/hozon/R$styleable;->SearchView:[I

    invoke-virtual {p1, p2, v1, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    const-string p3, "layout_inflater"

    .line 289
    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    .line 290
    sget p3, Lcom/hozon/R$layout;->view_search_bar:I

    const/4 p4, 0x1

    .line 291
    invoke-virtual {p1, p3, p0, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 293
    sget p1, Lcom/hozon/R$id;->search_src_text:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozon/widget/SearchView$SearchAutoComplete;

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    .line 294
    invoke-virtual {p1, p0}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->setSearchView(Lcom/hozon/widget/SearchView;)V

    .line 295
    sget p1, Lcom/hozon/R$id;->search_edit_frame:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchEditFrame:Landroid/view/View;

    .line 296
    sget p1, Lcom/hozon/R$id;->search_plate:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchPlate:Landroid/view/View;

    .line 297
    sget p1, Lcom/hozon/R$id;->submit_area:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mSubmitArea:Landroid/view/View;

    .line 298
    sget p1, Lcom/hozon/R$id;->search_button:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchButton:Landroid/widget/Button;

    .line 299
    sget p1, Lcom/hozon/R$id;->search_go_btn:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mGoButton:Landroid/widget/ImageView;

    .line 300
    sget p1, Lcom/hozon/R$id;->search_close_btn:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mCloseButton:Landroid/widget/ImageView;

    .line 301
    sget p1, Lcom/hozon/R$id;->search_voice_btn:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mVoiceButton:Landroid/widget/ImageView;

    .line 302
    sget p1, Lcom/hozon/R$id;->search_back_button:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mBackButton:Landroid/widget/ImageView;

    .line 303
    sget p1, Lcom/hozon/R$id;->search_img:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchImg:Landroid/widget/ImageView;

    .line 309
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mGoButton:Landroid/widget/ImageView;

    sget p3, Lcom/hozon/R$styleable;->SearchView_goIcon:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 310
    sget p1, Lcom/hozon/R$styleable;->SearchView_voiceButtonEnable:I

    invoke-virtual {p2, p1, p4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mVoiceButtonEnabled:Z

    .line 311
    sget p1, Lcom/hozon/R$styleable;->SearchView_backButtonEnable:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mBackViewEnable:Z

    .line 312
    sget p1, Lcom/hozon/R$styleable;->SearchView_searchButtonEnable:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mSearchViewEnable:Z

    const/4 p1, 0x0

    .line 324
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchHintIcon:Landroid/graphics/drawable/Drawable;

    .line 327
    sget p1, Lcom/hozon/R$styleable;->SearchView_suggestionRowLayout:I

    sget p3, Lcom/hozon/R$layout;->search_dropdown_item_icons_2line:I

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/SearchView;->mSuggestionRowLayout:I

    .line 328
    sget p1, Lcom/hozon/R$styleable;->SearchView_commitIcon:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/SearchView;->mSuggestionCommitIconResId:I

    .line 330
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchButton:Landroid/widget/Button;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 331
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mCloseButton:Landroid/widget/ImageView;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 332
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mGoButton:Landroid/widget/ImageView;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 333
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mVoiceButton:Landroid/widget/ImageView;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 334
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mBackButton:Landroid/widget/ImageView;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 335
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p3}, Lcom/hozon/widget/AutoCompleteTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 337
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mTextWatcher:Landroid/text/TextWatcher;

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 338
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mOnEditorActionListener:Landroid/widget/TextView$OnEditorActionListener;

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 339
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mOnItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {p1, p3}, Lcom/hozon/widget/AutoCompleteTextView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 340
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mOnItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-virtual {p1, p3}, Lcom/hozon/widget/AutoCompleteTextView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 341
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mTextKeyListener:Landroid/view/View$OnKeyListener;

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 344
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    new-instance p3, Lcom/hozon/widget/SearchView$3;

    invoke-direct {p3, p0}, Lcom/hozon/widget/SearchView$3;-><init>(Lcom/hozon/widget/SearchView;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 353
    sget p1, Lcom/hozon/R$styleable;->SearchView_iconifiedByDefault:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/SearchView;->setIconifiedByDefault(Z)V

    .line 355
    sget p1, Lcom/hozon/R$styleable;->SearchView_maxWidth:I

    const/4 p3, -0x1

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    if-eq p1, p3, :cond_0

    .line 357
    invoke-virtual {p0, p1}, Lcom/hozon/widget/SearchView;->setMaxWidth(I)V

    .line 361
    :cond_0
    sget p1, Lcom/hozon/R$styleable;->SearchView_queryHint:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mQueryHint:Ljava/lang/CharSequence;

    .line 363
    sget p1, Lcom/hozon/R$styleable;->SearchView_imeOptions:I

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    if-eq p1, p3, :cond_1

    .line 365
    invoke-virtual {p0, p1}, Lcom/hozon/widget/SearchView;->setImeOptions(I)V

    .line 368
    :cond_1
    sget p1, Lcom/hozon/R$styleable;->SearchView_inputType:I

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    if-eq p1, p3, :cond_2

    .line 370
    invoke-virtual {p0, p1}, Lcom/hozon/widget/SearchView;->setInputType(I)V

    .line 373
    :cond_2
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1a

    if-lt p1, p3, :cond_3

    .line 374
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getFocusable()I

    move-result p1

    const/16 p3, 0x10

    if-ne p1, p3, :cond_3

    .line 375
    invoke-virtual {p0, p4}, Landroid/widget/LinearLayout;->setFocusable(I)V

    .line 379
    :cond_3
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 382
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.speech.action.WEB_SEARCH"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mVoiceWebSearchIntent:Landroid/content/Intent;

    const/high16 p2, 0x10000000

    .line 383
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 384
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mVoiceWebSearchIntent:Landroid/content/Intent;

    const-string p3, "android.speech.extra.LANGUAGE_MODEL"

    const-string p4, "web_search"

    invoke-virtual {p1, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 386
    new-instance p1, Landroid/content/Intent;

    const-string p3, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {p1, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mVoiceAppSearchIntent:Landroid/content/Intent;

    .line 387
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 389
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {p1}, Lcom/hozon/widget/AutoCompleteTextView;->getDropDownAnchor()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mDropDownAnchor:Landroid/view/View;

    if-eqz p1, :cond_4

    .line 391
    new-instance p2, Lcom/hozon/widget/SearchView$4;

    invoke-direct {p2, p0}, Lcom/hozon/widget/SearchView$4;-><init>(Lcom/hozon/widget/SearchView;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 399
    :cond_4
    iget-boolean p1, p0, Lcom/hozon/widget/SearchView;->mIconifiedByDefault:Z

    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->updateViewsVisibility(Z)V

    .line 400
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->updateQueryHint()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/SearchView;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->updateFocusedState()V

    return-void
.end method

.method static synthetic access$100(Lcom/hozon/widget/SearchView;)Lcom/hozon/widget/CursorAdapter;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/hozon/widget/SearchView;)Landroid/widget/ImageView;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/hozon/widget/SearchView;->mGoButton:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/hozon/widget/SearchView;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->onSubmitQuery()V

    return-void
.end method

.method static synthetic access$1200(Lcom/hozon/widget/SearchView;)Landroid/widget/ImageView;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/hozon/widget/SearchView;->mVoiceButton:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/hozon/widget/SearchView;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->onVoiceClicked()V

    return-void
.end method

.method static synthetic access$1400(Lcom/hozon/widget/SearchView;)Lcom/hozon/widget/SearchView$SearchAutoComplete;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/hozon/widget/SearchView;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->forceSuggestionQuery()V

    return-void
.end method

.method static synthetic access$1600(Lcom/hozon/widget/SearchView;)Landroid/widget/ImageView;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/hozon/widget/SearchView;->mBackButton:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/hozon/widget/SearchView;Landroid/view/View;)V
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->onBackClick(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/hozon/widget/SearchView;)Lcom/hozon/utils/SearchableInfo;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/hozon/widget/SearchView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 95
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/SearchView;->onSuggestionsKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/hozon/widget/SearchView;)Landroid/view/View;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/hozon/widget/SearchView;->mSearchPlate:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/hozon/widget/SearchView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 95
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/SearchView;->launchQuerySearch(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/hozon/widget/SearchView;IILjava/lang/String;)Z
    .locals 0

    .line 95
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/SearchView;->onItemClicked(IILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2300(Lcom/hozon/widget/SearchView;I)Z
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->onItemSelected(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2400(Lcom/hozon/widget/SearchView;Ljava/lang/CharSequence;)V
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->onTextChanged(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/hozon/widget/SearchView;)Z
    .locals 0

    .line 95
    iget-boolean p0, p0, Lcom/hozon/widget/SearchView;->mPendingShowSoftInput:Z

    return p0
.end method

.method static synthetic access$300(Lcom/hozon/widget/SearchView;)Landroid/view/View$OnFocusChangeListener;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/hozon/widget/SearchView;->mOnQueryTextFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozon/widget/SearchView;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->adjustDropDownSizeAndPosition()V

    return-void
.end method

.method static synthetic access$600(Lcom/hozon/widget/SearchView;)Landroid/widget/Button;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/hozon/widget/SearchView;->mSearchButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozon/widget/SearchView;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->onSearchClicked()V

    return-void
.end method

.method static synthetic access$800(Lcom/hozon/widget/SearchView;)Landroid/widget/ImageView;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/hozon/widget/SearchView;->mCloseButton:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozon/widget/SearchView;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->onCloseClicked()V

    return-void
.end method

.method private adjustDropDownSizeAndPosition()V
    .locals 5

    .line 1544
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mDropDownAnchor:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 1545
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1546
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchPlate:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    .line 1547
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 1548
    iget-boolean v3, p0, Lcom/hozon/widget/SearchView;->mIconifiedByDefault:Z

    if-eqz v3, :cond_0

    sget v3, Lcom/hozon/R$dimen;->dropdown_item_icon_width:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    sget v4, Lcom/hozon/R$dimen;->dropdown_item_text_padding_left:I

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    add-int/2addr v3, v0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 1549
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Lcom/hozon/widget/AutoCompleteTextView;->getDropDownBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 1550
    iget v0, v2, Landroid/graphics/Rect;->left:I

    add-int/2addr v0, v3

    sub-int v0, v1, v0

    .line 1551
    iget-object v4, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v4, v0}, Lcom/hozon/widget/AutoCompleteTextView;->setDropDownHorizontalOffset(I)V

    .line 1552
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mDropDownAnchor:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget v4, v2, Landroid/graphics/Rect;->left:I

    add-int/2addr v0, v4

    iget v2, v2, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v2

    add-int/2addr v0, v3

    sub-int/2addr v0, v1

    .line 1553
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v1, v0}, Lcom/hozon/widget/AutoCompleteTextView;->setDropDownWidth(I)V

    :cond_1
    return-void
.end method

.method private createIntent(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/content/Intent;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "action",
            "data",
            "extraData",
            "query",
            "actionKey",
            "actionMsg"
        }
    .end annotation

    .line 1703
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 p1, 0x10000000

    .line 1704
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    if-eqz p2, :cond_0

    .line 1709
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1711
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mUserQuery:Ljava/lang/CharSequence;

    const-string p2, "user_query"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    if-eqz p4, :cond_1

    const-string p1, "query"

    .line 1713
    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_1
    if-eqz p3, :cond_2

    const-string p1, "intent_extra_data_key"

    .line 1716
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1718
    :cond_2
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mAppSearchData:Landroid/os/Bundle;

    if-eqz p1, :cond_3

    const-string p2, "app_data"

    .line 1719
    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    :cond_3
    if-eqz p5, :cond_4

    const-string p1, "action_key"

    .line 1722
    invoke-virtual {v0, p1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "action_msg"

    .line 1723
    invoke-virtual {v0, p1, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1725
    :cond_4
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {p1}, Lcom/hozon/utils/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    return-object v0
.end method

.method private createIntentFromSuggestion(Landroid/database/Cursor;ILjava/lang/String;)Landroid/content/Intent;
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "c",
            "actionKey",
            "actionMsg"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "suggest_intent_action"

    .line 1818
    invoke-static {p1, v1}, Lcom/hozon/widget/SuggestionsAdapter;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1821
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {v1}, Lcom/hozon/utils/SearchableInfo;->getSuggestIntentAction()Ljava/lang/String;

    move-result-object v1

    :cond_0
    if-nez v1, :cond_1

    const-string v1, "android.intent.action.SEARCH"

    :cond_1
    move-object v2, v1

    const-string v1, "suggest_intent_data"

    .line 1828
    invoke-static {p1, v1}, Lcom/hozon/widget/SuggestionsAdapter;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    .line 1830
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {v1}, Lcom/hozon/utils/SearchableInfo;->getSuggestIntentData()Ljava/lang/String;

    move-result-object v1

    :cond_2
    if-eqz v1, :cond_3

    const-string v3, "suggest_intent_data_id"

    .line 1834
    invoke-static {p1, v3}, Lcom/hozon/widget/SuggestionsAdapter;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 1836
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_3
    if-nez v1, :cond_4

    move-object v3, v0

    goto :goto_0

    .line 1839
    :cond_4
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    move-object v3, v1

    :goto_0
    const-string v1, "suggest_intent_query"

    .line 1841
    invoke-static {p1, v1}, Lcom/hozon/widget/SuggestionsAdapter;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v1, "suggest_intent_extra_data"

    .line 1842
    invoke-static {p1, v1}, Lcom/hozon/widget/SuggestionsAdapter;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v1, p0

    move v6, p2

    move-object v7, p3

    .line 1844
    invoke-direct/range {v1 .. v7}, Lcom/hozon/widget/SearchView;->createIntent(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p2

    .line 1848
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->getPosition()I

    move-result p1
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    const/4 p1, -0x1

    .line 1852
    :goto_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Search suggestions cursor at row "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " returned exception."

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "SearchView"

    invoke-static {p3, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private createVoiceAppSearchIntent(Landroid/content/Intent;Lcom/hozon/utils/SearchableInfo;)Landroid/content/Intent;
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "baseIntent",
            "searchable"
        }
    .end annotation

    .line 1747
    invoke-virtual {p2}, Lcom/hozon/utils/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v0

    .line 1752
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEARCH"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1753
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 1754
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v2, v3, v1, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 1760
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 1761
    iget-object v3, p0, Lcom/hozon/widget/SearchView;->mAppSearchData:Landroid/os/Bundle;

    if-eqz v3, :cond_0

    const-string v4, "app_data"

    .line 1762
    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1768
    :cond_0
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, p1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const/4 p1, 0x1

    .line 1776
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 1777
    invoke-virtual {p2}, Lcom/hozon/utils/SearchableInfo;->getVoiceLanguageModeId()I

    move-result v5

    if-eqz v5, :cond_1

    .line 1778
    invoke-virtual {p2}, Lcom/hozon/utils/SearchableInfo;->getVoiceLanguageModeId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_1
    const-string v5, "free_form"

    .line 1780
    :goto_0
    invoke-virtual {p2}, Lcom/hozon/utils/SearchableInfo;->getVoicePromptTextId()I

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    .line 1781
    invoke-virtual {p2}, Lcom/hozon/utils/SearchableInfo;->getVoicePromptTextId()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_2
    move-object v6, v7

    .line 1783
    :goto_1
    invoke-virtual {p2}, Lcom/hozon/utils/SearchableInfo;->getVoiceLanguageId()I

    move-result v8

    if-eqz v8, :cond_3

    .line 1784
    invoke-virtual {p2}, Lcom/hozon/utils/SearchableInfo;->getVoiceLanguageId()I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_3
    move-object v4, v7

    .line 1786
    :goto_2
    invoke-virtual {p2}, Lcom/hozon/utils/SearchableInfo;->getVoiceMaxResults()I

    move-result v8

    if-eqz v8, :cond_4

    .line 1787
    invoke-virtual {p2}, Lcom/hozon/utils/SearchableInfo;->getVoiceMaxResults()I

    move-result p1

    :cond_4
    const-string p2, "android.speech.extra.LANGUAGE_MODEL"

    .line 1789
    invoke-virtual {v3, p2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "android.speech.extra.PROMPT"

    .line 1790
    invoke-virtual {v3, p2, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "android.speech.extra.LANGUAGE"

    .line 1791
    invoke-virtual {v3, p2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "android.speech.extra.MAX_RESULTS"

    .line 1792
    invoke-virtual {v3, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    if-nez v0, :cond_5

    goto :goto_3

    .line 1793
    :cond_5
    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v7

    :goto_3
    const-string p1, "calling_package"

    invoke-virtual {v3, p1, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "android.speech.extra.RESULTS_PENDINGINTENT"

    .line 1796
    invoke-virtual {v3, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string p1, "android.speech.extra.RESULTS_PENDINGINTENT_BUNDLE"

    .line 1797
    invoke-virtual {v3, p1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    return-object v3
.end method

.method private createVoiceWebSearchIntent(Landroid/content/Intent;Lcom/hozon/utils/SearchableInfo;)Landroid/content/Intent;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "baseIntent",
            "searchable"
        }
    .end annotation

    .line 1733
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 1734
    invoke-virtual {p2}, Lcom/hozon/utils/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 1735
    :cond_0
    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string p2, "calling_package"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method private dismissSuggestions()V
    .locals 1

    .line 1339
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Lcom/hozon/widget/AutoCompleteTextView;->dismissDropDown()V

    return-void
.end method

.method private forceSuggestionQuery()V
    .locals 1

    .line 1858
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Lcom/hozon/widget/AutoCompleteTextView;->doBeforeTextChanged()V

    .line 1859
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Lcom/hozon/widget/AutoCompleteTextView;->doAfterTextChanged()V

    return-void
.end method

.method private static getActionKeyMessage(Landroid/database/Cursor;Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "c",
            "actionKey"
        }
    .end annotation

    .line 1210
    invoke-virtual {p1}, Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;->getSuggestActionMsgColumn()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1212
    invoke-static {p0, v0}, Lcom/hozon/widget/SuggestionsAdapter;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    .line 1218
    invoke-virtual {p1}, Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;->getSuggestActionMsg()Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private getChildBoundsWithinSearchView(Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "view",
            "rect"
        }
    .end annotation

    .line 928
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mTemp:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 929
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mTemp2:[I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getLocationInWindow([I)V

    .line 930
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mTemp:[I

    const/4 v1, 0x1

    aget v2, v0, v1

    iget-object v3, p0, Lcom/hozon/widget/SearchView;->mTemp2:[I

    aget v1, v3, v1

    sub-int/2addr v2, v1

    const/4 v1, 0x0

    .line 931
    aget v0, v0, v1

    aget v1, v3, v1

    sub-int/2addr v0, v1

    .line 932
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr p1, v2

    invoke-virtual {p2, v0, v2, v1, p1}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private getDecoratedHint(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hintText"
        }
    .end annotation

    .line 1226
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mIconifiedByDefault:Z

    const-string v1, "   "

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchHintIcon:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1232
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getTextSize()F

    move-result v0

    float-to-double v2, v0

    const-wide/high16 v4, 0x3ff4000000000000L    # 1.25

    mul-double/2addr v2, v4

    double-to-int v0, v2

    .line 1233
    iget-object v2, p0, Lcom/hozon/widget/SearchView;->mSearchHintIcon:Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1235
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, v1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1236
    new-instance v1, Landroid/text/style/ImageSpan;

    iget-object v2, p0, Lcom/hozon/widget/SearchView;->mSearchHintIcon:Landroid/graphics/drawable/Drawable;

    invoke-direct {v1, v2}, Landroid/text/style/ImageSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/16 v4, 0x21

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1237
    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    return-object v0

    .line 1227
    :cond_1
    :goto_0
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, v1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1228
    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    return-object v0
.end method

.method private getPreferredHeight()I
    .locals 2

    .line 940
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->search_view_preferred_height:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    return v0
.end method

.method private getPreferredWidth()I
    .locals 2

    .line 936
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->search_view_preferred_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    return v0
.end method

.method private hasVoiceSearch()Z
    .locals 4

    .line 960
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/hozon/utils/SearchableInfo;->getVoiceSearchEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 962
    iget-object v2, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {v2}, Lcom/hozon/utils/SearchableInfo;->getVoiceSearchLaunchWebSearch()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 963
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mVoiceWebSearchIntent:Landroid/content/Intent;

    goto :goto_0

    .line 964
    :cond_0
    iget-object v2, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {v2}, Lcom/hozon/utils/SearchableInfo;->getVoiceSearchLaunchRecognizer()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 965
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mVoiceAppSearchIntent:Landroid/content/Intent;

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    .line 968
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/high16 v3, 0x10000

    invoke-virtual {v2, v0, v3}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method static isLandscapeMode(Landroid/content/Context;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 1863
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isSubmitAreaEnabled()Z
    .locals 1

    .line 976
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mSubmitButtonEnabled:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mVoiceButtonEnabled:Z

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/hozon/widget/SearchView;->isIconified()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private launchIntent(Landroid/content/Intent;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "intent"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 1665
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1667
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed launch activity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "SearchView"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private launchQuerySearch(ILjava/lang/String;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "actionKey",
            "actionMsg",
            "query"
        }
    .end annotation

    const-string v1, "android.intent.action.SEARCH"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v4, p3

    move v5, p1

    move-object v6, p2

    .line 1684
    invoke-direct/range {v0 .. v6}, Lcom/hozon/widget/SearchView;->createIntent(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 1685
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private launchSuggestion(IILjava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "actionKey",
            "actionMsg"
        }
    .end annotation

    .line 1642
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    invoke-virtual {v0}, Lcom/hozon/widget/CursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1643
    invoke-interface {v0, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1645
    invoke-direct {p0, v0, p2, p3}, Lcom/hozon/widget/SearchView;->createIntentFromSuggestion(Landroid/database/Cursor;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 1648
    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->launchIntent(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private onBackClick(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 1383
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mOnBackClickListener:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_0

    .line 1384
    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private onCloseClicked()V
    .locals 3

    .line 1389
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 1390
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 1391
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mIconifiedByDefault:Z

    if-eqz v0, :cond_2

    .line 1393
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mOnCloseListener:Lcom/hozon/widget/SearchView$OnCloseListener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/hozon/widget/SearchView$OnCloseListener;->onClose()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1395
    :cond_0
    invoke-virtual {p0}, Lcom/hozon/widget/SearchView;->clearFocus()V

    .line 1397
    invoke-direct {p0, v1}, Lcom/hozon/widget/SearchView;->updateViewsVisibility(Z)V

    goto :goto_0

    .line 1401
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1402
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 1403
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-static {v0, v1}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->access$500(Lcom/hozon/widget/SearchView$SearchAutoComplete;Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private onItemClicked(IILjava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "actionKey",
            "actionMsg"
        }
    .end annotation

    .line 1558
    iget-object p2, p0, Lcom/hozon/widget/SearchView;->mOnSuggestionListener:Lcom/hozon/widget/SearchView$OnSuggestionListener;

    const/4 p3, 0x0

    if-eqz p2, :cond_1

    invoke-interface {p2, p1}, Lcom/hozon/widget/SearchView$OnSuggestionListener;->onSuggestionClick(I)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    return p3

    :cond_1
    :goto_0
    const/4 p2, 0x0

    .line 1559
    invoke-direct {p0, p1, p3, p2}, Lcom/hozon/widget/SearchView;->launchSuggestion(IILjava/lang/String;)Z

    .line 1560
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-static {p1, p3}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->access$500(Lcom/hozon/widget/SearchView$SearchAutoComplete;Z)V

    .line 1561
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->dismissSuggestions()V

    const/4 p1, 0x1

    return p1
.end method

.method private onItemSelected(I)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 1568
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mOnSuggestionListener:Lcom/hozon/widget/SearchView$OnSuggestionListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/hozon/widget/SearchView$OnSuggestionListener;->onSuggestionSelect(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 1569
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->rewriteQueryFromSuggestion(I)V

    const/4 p1, 0x1

    return p1
.end method

.method private onSearchClicked()V
    .locals 1

    const/4 v0, 0x0

    .line 1409
    invoke-direct {p0, v0}, Lcom/hozon/widget/SearchView;->updateViewsVisibility(Z)V

    .line 1410
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 1412
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mOnSearchClickListener:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_0

    .line 1413
    invoke-interface {v0, p0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private onSubmitQuery()V
    .locals 3

    .line 1326
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1327
    invoke-static {v0}, Landroid/text/TextUtils;->getTrimmedLength(Ljava/lang/CharSequence;)I

    move-result v1

    if-lez v1, :cond_2

    .line 1328
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mOnQueryChangeListener:Lcom/hozon/widget/SearchView$OnQueryTextListener;

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/hozon/widget/SearchView$OnQueryTextListener;->onQueryTextSubmit(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1329
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 1330
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v2, v1, v0}, Lcom/hozon/widget/SearchView;->launchQuerySearch(ILjava/lang/String;Ljava/lang/String;)V

    .line 1332
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-static {v0, v2}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->access$500(Lcom/hozon/widget/SearchView$SearchAutoComplete;Z)V

    .line 1333
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->dismissSuggestions()V

    :cond_2
    return-void
.end method

.method private onSuggestionsKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "v",
            "keyCode",
            "event"
        }
    .end annotation

    .line 1141
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1144
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    if-nez p1, :cond_1

    return v0

    .line 1147
    :cond_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_9

    invoke-virtual {p3}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result p1

    if-eqz p1, :cond_9

    const/16 p1, 0x42

    if-eq p2, p1, :cond_8

    const/16 p1, 0x54

    if-eq p2, p1, :cond_8

    const/16 p1, 0x3d

    if-ne p2, p1, :cond_2

    goto/16 :goto_2

    :cond_2
    const/16 p1, 0x15

    if-eq p2, p1, :cond_6

    const/16 p3, 0x16

    if-ne p2, p3, :cond_3

    goto :goto_0

    :cond_3
    const/16 p1, 0x13

    if-ne p2, p1, :cond_4

    .line 1172
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {p1}, Lcom/hozon/widget/AutoCompleteTextView;->getListSelection()I

    move-result p1

    if-nez p1, :cond_4

    return v0

    .line 1179
    :cond_4
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {p1, p2}, Lcom/hozon/utils/SearchableInfo;->findActionKey(I)Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 1180
    invoke-virtual {p1}, Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;->getSuggestActionMsg()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_5

    invoke-virtual {p1}, Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;->getSuggestActionMsgColumn()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_9

    .line 1182
    :cond_5
    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {p3}, Lcom/hozon/widget/AutoCompleteTextView;->getListSelection()I

    move-result p3

    const/4 v1, -0x1

    if-eq p3, v1, :cond_9

    .line 1184
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    invoke-virtual {v1}, Lcom/hozon/widget/CursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v1

    .line 1185
    invoke-interface {v1, p3}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 1186
    invoke-static {v1, p1}, Lcom/hozon/widget/SearchView;->getActionKeyMessage(Landroid/database/Cursor;Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 1187
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_9

    .line 1188
    invoke-direct {p0, p3, p2, p1}, Lcom/hozon/widget/SearchView;->onItemClicked(IILjava/lang/String;)Z

    move-result p1

    return p1

    :cond_6
    :goto_0
    if-ne p2, p1, :cond_7

    move p1, v0

    goto :goto_1

    .line 1162
    :cond_7
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {p1}, Landroid/widget/EditText;->length()I

    move-result p1

    .line 1163
    :goto_1
    iget-object p2, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 1164
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {p1, v0}, Lcom/hozon/widget/AutoCompleteTextView;->setListSelection(I)V

    .line 1165
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {p1}, Lcom/hozon/widget/AutoCompleteTextView;->clearListSelection()V

    .line 1166
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/hozon/widget/AutoCompleteTextView;->ensureImeVisible(Z)V

    return p2

    .line 1151
    :cond_8
    :goto_2
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {p1}, Lcom/hozon/widget/AutoCompleteTextView;->getListSelection()I

    move-result p1

    const/4 p2, 0x0

    .line 1152
    invoke-direct {p0, p1, v0, p2}, Lcom/hozon/widget/SearchView;->onItemClicked(IILjava/lang/String;)Z

    move-result p1

    return p1

    :cond_9
    return v0
.end method

.method private onTextChanged(Ljava/lang/CharSequence;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newText"
        }
    .end annotation

    .line 1312
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 1313
    iput-object v0, p0, Lcom/hozon/widget/SearchView;->mUserQuery:Ljava/lang/CharSequence;

    .line 1314
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 1315
    invoke-direct {p0, v0}, Lcom/hozon/widget/SearchView;->updateSubmitButton(Z)V

    xor-int/lit8 v0, v0, 0x1

    .line 1316
    invoke-direct {p0, v0}, Lcom/hozon/widget/SearchView;->updateVoiceButton(Z)V

    .line 1317
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->updateCloseButton()V

    .line 1318
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->updateSubmitArea()V

    .line 1319
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mOnQueryChangeListener:Lcom/hozon/widget/SearchView$OnQueryTextListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mOldQueryText:Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1320
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mOnQueryChangeListener:Lcom/hozon/widget/SearchView$OnQueryTextListener;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/hozon/widget/SearchView$OnQueryTextListener;->onQueryTextChange(Ljava/lang/String;)Z

    .line 1322
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mOldQueryText:Ljava/lang/CharSequence;

    return-void
.end method

.method private onVoiceClicked()V
    .locals 1

    .line 1418
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mOnVoiceClickListener:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_0

    .line 1419
    invoke-interface {v0, p0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private postUpdateFocusedState()V
    .locals 1

    .line 1010
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mUpdateDrawableStateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private refreshResource()V
    .locals 3

    .line 444
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->color_edit_text_text:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 445
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->color_edit_text_hint:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 446
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    .line 447
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    sget v1, Lcom/hozon/R$drawable;->edittext_cursor:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextCursorDrawable(I)V

    .line 449
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchPlate:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 450
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchPlate:Landroid/view/View;

    sget v2, Lcom/hozon/R$drawable;->bg_input_selector:I

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 451
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchButton:Landroid/widget/Button;

    if-eqz v0, :cond_1

    .line 452
    sget v2, Lcom/hozon/R$string;->search:I

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(I)V

    .line 453
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 454
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchButton:Landroid/widget/Button;

    sget v1, Lcom/hozon/R$drawable;->bg_button_dark:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 455
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchButton:Landroid/widget/Button;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->color_button_text_only:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 457
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mBackButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    .line 458
    sget v1, Lcom/hozon/R$drawable;->ic_menu_back:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 460
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchImg:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 461
    sget v1, Lcom/hozon/R$drawable;->ic_common_search:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 463
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mCloseButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_4

    .line 464
    sget v1, Lcom/hozon/R$drawable;->ic_edit_input_wrong:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 466
    :cond_4
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mVoiceButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_5

    .line 467
    sget v1, Lcom/hozon/R$drawable;->ic_voice:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_5
    return-void
.end method

.method private rewriteQueryFromSuggestion(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 1609
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 1610
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    invoke-virtual {v1}, Lcom/hozon/widget/CursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 1614
    :cond_0
    invoke-interface {v1, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1616
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    invoke-virtual {p1, v1}, Lcom/hozon/widget/CursorAdapter;->convertToString(Landroid/database/Cursor;)Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1620
    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->setQuery(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1623
    :cond_1
    invoke-direct {p0, v0}, Lcom/hozon/widget/SearchView;->setQuery(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1627
    :cond_2
    invoke-direct {p0, v0}, Lcom/hozon/widget/SearchView;->setQuery(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private setQuery(Ljava/lang/CharSequence;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "query"
        }
    .end annotation

    .line 1677
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/hozon/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;Z)V

    .line 1679
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method private updateCloseButton()V
    .locals 4

    .line 998
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 1001
    iget-boolean v3, p0, Lcom/hozon/widget/SearchView;->mIconifiedByDefault:Z

    if-eqz v3, :cond_0

    iget-boolean v3, p0, Lcom/hozon/widget/SearchView;->mExpandedInActionView:Z

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    .line 1002
    :cond_1
    :goto_0
    iget-object v3, p0, Lcom/hozon/widget/SearchView;->mCloseButton:Landroid/widget/ImageView;

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1003
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mCloseButton:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_4

    if-eqz v0, :cond_3

    .line 1005
    sget-object v0, Landroid/widget/LinearLayout;->ENABLED_STATE_SET:[I

    goto :goto_2

    :cond_3
    sget-object v0, Landroid/widget/LinearLayout;->EMPTY_STATE_SET:[I

    :goto_2
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_4
    return-void
.end method

.method private updateFocusedState()V
    .locals 2

    .line 1014
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1015
    sget-object v0, Landroid/widget/LinearLayout;->FOCUSED_STATE_SET:[I

    goto :goto_0

    :cond_0
    sget-object v0, Landroid/widget/LinearLayout;->EMPTY_STATE_SET:[I

    .line 1016
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchPlate:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1018
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 1020
    :cond_1
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSubmitArea:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 1022
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 1024
    :cond_2
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method private updateQueryHint()V
    .locals 2

    .line 1242
    invoke-virtual {p0}, Lcom/hozon/widget/SearchView;->getQueryHint()Ljava/lang/CharSequence;

    move-result-object v0

    .line 1243
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    invoke-direct {p0, v0}, Lcom/hozon/widget/SearchView;->getDecoratedHint(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateSearchAutoComplete()V
    .locals 5

    .line 1250
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozon/widget/AutoCompleteTextView;->setDropDownAnimationStyle(I)V

    .line 1251
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {v1}, Lcom/hozon/utils/SearchableInfo;->getSuggestThreshold()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->setThreshold(I)V

    .line 1252
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {v1}, Lcom/hozon/utils/SearchableInfo;->getImeOptions()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1253
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {v0}, Lcom/hozon/utils/SearchableInfo;->getInputType()I

    move-result v0

    and-int/lit8 v1, v0, 0xf

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const v1, -0x10001

    and-int/2addr v0, v1

    .line 1260
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {v1}, Lcom/hozon/utils/SearchableInfo;->getSuggestAuthority()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x10000

    or-int/2addr v0, v1

    const/high16 v1, 0x80000

    or-int/2addr v0, v1

    .line 1271
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 1272
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1273
    invoke-virtual {v0, v1}, Lcom/hozon/widget/CursorAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 1277
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {v0}, Lcom/hozon/utils/SearchableInfo;->getSuggestAuthority()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1278
    new-instance v0, Lcom/hozon/widget/SuggestionsAdapter;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    iget-object v4, p0, Lcom/hozon/widget/SearchView;->mOutsideDrawablesCache:Ljava/util/WeakHashMap;

    invoke-direct {v0, v1, p0, v3, v4}, Lcom/hozon/widget/SuggestionsAdapter;-><init>(Landroid/content/Context;Lcom/hozon/widget/SearchView;Lcom/hozon/utils/SearchableInfo;Ljava/util/WeakHashMap;)V

    iput-object v0, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    .line 1279
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v1, v0}, Lcom/hozon/widget/AutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1280
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    check-cast v0, Lcom/hozon/widget/SuggestionsAdapter;

    iget-boolean v1, p0, Lcom/hozon/widget/SearchView;->mQueryRefinement:Z

    if-eqz v1, :cond_2

    const/4 v2, 0x2

    :cond_2
    invoke-virtual {v0, v2}, Lcom/hozon/widget/SuggestionsAdapter;->setQueryRefinement(I)V

    :cond_3
    return-void
.end method

.method private updateSubmitArea()V
    .locals 2

    .line 991
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->isSubmitAreaEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mGoButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mVoiceButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    .line 994
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSubmitArea:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private updateSubmitButton(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hasText"
        }
    .end annotation

    .line 982
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mSubmitButtonEnabled:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->isSubmitAreaEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/hozon/widget/SearchView;->mVoiceButtonEnabled:Z

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    .line 985
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mGoButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method private updateViewsVisibility(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "collapsed"
        }
    .end annotation

    .line 945
    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mIconified:Z

    .line 948
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 950
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchButton:Landroid/widget/Button;

    iget-boolean v2, p0, Lcom/hozon/widget/SearchView;->mSearchViewEnable:Z

    const/4 v3, 0x0

    const/16 v4, 0x8

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 951
    invoke-direct {p0, v0}, Lcom/hozon/widget/SearchView;->updateSubmitButton(Z)V

    .line 952
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchEditFrame:Landroid/view/View;

    if-eqz p1, :cond_1

    move p1, v4

    goto :goto_1

    :cond_1
    move p1, v3

    :goto_1
    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    .line 953
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mBackButton:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozon/widget/SearchView;->mBackViewEnable:Z

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 954
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->updateCloseButton()V

    xor-int/lit8 p1, v0, 0x1

    .line 955
    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->updateVoiceButton(Z)V

    .line 956
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->updateSubmitArea()V

    return-void
.end method

.method private updateVoiceButton(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "empty"
        }
    .end annotation

    .line 1293
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mVoiceButtonEnabled:Z

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/hozon/widget/SearchView;->isIconified()Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 1295
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mGoButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    move v1, p1

    .line 1297
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mVoiceButton:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public clearFocus()V
    .locals 2

    const/4 v0, 0x1

    .line 550
    iput-boolean v0, p0, Lcom/hozon/widget/SearchView;->mClearingFocus:Z

    .line 551
    invoke-super {p0}, Landroid/widget/LinearLayout;->clearFocus()V

    .line 552
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 553
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->access$500(Lcom/hozon/widget/SearchView$SearchAutoComplete;Z)V

    .line 554
    iput-boolean v1, p0, Lcom/hozon/widget/SearchView;->mClearingFocus:Z

    return-void
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .locals 1

    .line 1540
    const-class v0, Lcom/hozon/widget/SearchView;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getImeOptions()I
    .locals 1

    .line 500
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getImeOptions()I

    move-result v0

    return v0
.end method

.method public getInputType()I
    .locals 1

    .line 521
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getInputType()I

    move-result v0

    return v0
.end method

.method public getMaxWidth()I
    .locals 1

    .line 859
    iget v0, p0, Lcom/hozon/widget/SearchView;->mMaxWidth:I

    return v0
.end method

.method public getQuery()Ljava/lang/CharSequence;
    .locals 1

    .line 628
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    return-object v0
.end method

.method public getQueryHint()Ljava/lang/CharSequence;
    .locals 2
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 687
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mQueryHint:Ljava/lang/CharSequence;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 689
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/hozon/utils/SearchableInfo;->getHintId()I

    move-result v0

    if-eqz v0, :cond_1

    .line 690
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    invoke-virtual {v1}, Lcom/hozon/utils/SearchableInfo;->getHintId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method getSuggestionCommitIconResId()I
    .locals 1

    .line 408
    iget v0, p0, Lcom/hozon/widget/SearchView;->mSuggestionCommitIconResId:I

    return v0
.end method

.method getSuggestionRowLayout()I
    .locals 1

    .line 404
    iget v0, p0, Lcom/hozon/widget/SearchView;->mSuggestionRowLayout:I

    return v0
.end method

.method public getSuggestionsAdapter()Lcom/hozon/widget/CursorAdapter;
    .locals 1

    .line 836
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    return-object v0
.end method

.method public isIconfiedByDefault()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 725
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mIconifiedByDefault:Z

    return v0
.end method

.method public isIconified()Z
    .locals 1

    .line 764
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mIconified:Z

    return v0
.end method

.method public isIconifiedByDefault()Z
    .locals 1

    .line 735
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mIconifiedByDefault:Z

    return v0
.end method

.method public isQueryRefinementEnabled()Z
    .locals 1

    .line 815
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mQueryRefinement:Z

    return v0
.end method

.method public isSubmitButtonEnabled()Z
    .locals 1

    .line 786
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mSubmitButtonEnabled:Z

    return v0
.end method

.method public onActionViewCollapsed()V
    .locals 3

    const/4 v0, 0x0

    const-string v1, ""

    .line 1463
    invoke-virtual {p0, v1, v0}, Lcom/hozon/widget/SearchView;->setQuery(Ljava/lang/CharSequence;Z)V

    .line 1464
    invoke-virtual {p0}, Lcom/hozon/widget/SearchView;->clearFocus()V

    const/4 v1, 0x1

    .line 1465
    invoke-direct {p0, v1}, Lcom/hozon/widget/SearchView;->updateViewsVisibility(Z)V

    .line 1466
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    iget v2, p0, Lcom/hozon/widget/SearchView;->mCollapsedImeOptions:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1467
    iput-boolean v0, p0, Lcom/hozon/widget/SearchView;->mExpandedInActionView:Z

    return-void
.end method

.method public onActionViewExpanded()V
    .locals 3

    .line 1475
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mExpandedInActionView:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1477
    iput-boolean v0, p0, Lcom/hozon/widget/SearchView;->mExpandedInActionView:Z

    .line 1478
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getImeOptions()I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/SearchView;->mCollapsedImeOptions:I

    .line 1479
    iget-object v1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    const/high16 v2, 0x2000000

    or-int/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1480
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 1481
    invoke-virtual {p0, v0}, Lcom/hozon/widget/SearchView;->setIconified(Z)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 438
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 439
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SearchView onConfigurationChanged"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;)V

    .line 440
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->refreshResource()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 1029
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mUpdateDrawableStateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1030
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mReleaseCursorRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 1031
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1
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

    .line 1073
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 1085
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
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

    .line 911
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    if-eqz p1, :cond_1

    .line 916
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    iget-object p2, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextViewBounds:Landroid/graphics/Rect;

    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/SearchView;->getChildBoundsWithinSearchView(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 917
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrtTextViewBoundsExpanded:Landroid/graphics/Rect;

    iget-object p2, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextViewBounds:Landroid/graphics/Rect;

    iget p4, p2, Landroid/graphics/Rect;->left:I

    const/4 v0, 0x0

    iget p2, p2, Landroid/graphics/Rect;->right:I

    sub-int/2addr p5, p3

    invoke-virtual {p1, p4, v0, p2, p5}, Landroid/graphics/Rect;->set(IIII)V

    .line 918
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mTouchDelegate:Lcom/hozon/widget/SearchView$UpdatableTouchDelegate;

    if-nez p1, :cond_0

    .line 919
    new-instance p1, Lcom/hozon/widget/SearchView$UpdatableTouchDelegate;

    iget-object p2, p0, Lcom/hozon/widget/SearchView;->mSearchSrtTextViewBoundsExpanded:Landroid/graphics/Rect;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextViewBounds:Landroid/graphics/Rect;

    iget-object p4, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-direct {p1, p2, p3, p4}, Lcom/hozon/widget/SearchView$UpdatableTouchDelegate;-><init>(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/view/View;)V

    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mTouchDelegate:Lcom/hozon/widget/SearchView$UpdatableTouchDelegate;

    .line 920
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setTouchDelegate(Landroid/view/TouchDelegate;)V

    goto :goto_0

    .line 922
    :cond_0
    iget-object p2, p0, Lcom/hozon/widget/SearchView;->mSearchSrtTextViewBoundsExpanded:Landroid/graphics/Rect;

    iget-object p3, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextViewBounds:Landroid/graphics/Rect;

    invoke-virtual {p1, p2, p3}, Lcom/hozon/widget/SearchView$UpdatableTouchDelegate;->setBounds(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3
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

    .line 865
    invoke-virtual {p0}, Lcom/hozon/widget/SearchView;->isIconified()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 866
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void

    .line 870
    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 871
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, -0x80000000

    const/high16 v2, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_4

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_1

    goto :goto_0

    .line 884
    :cond_1
    iget v0, p0, Lcom/hozon/widget/SearchView;->mMaxWidth:I

    if-lez v0, :cond_6

    .line 885
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    .line 890
    :cond_2
    iget p1, p0, Lcom/hozon/widget/SearchView;->mMaxWidth:I

    if-lez p1, :cond_3

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->getPreferredWidth()I

    move-result p1

    goto :goto_0

    .line 876
    :cond_4
    iget v0, p0, Lcom/hozon/widget/SearchView;->mMaxWidth:I

    if-lez v0, :cond_5

    .line 877
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    .line 879
    :cond_5
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->getPreferredWidth()I

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 895
    :cond_6
    :goto_0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 896
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    if-eq v0, v1, :cond_8

    if-eqz v0, :cond_7

    goto :goto_1

    .line 902
    :cond_7
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->getPreferredHeight()I

    move-result p2

    goto :goto_1

    .line 899
    :cond_8
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->getPreferredHeight()I

    move-result v0

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 906
    :goto_1
    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-static {p2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method onQueryRefine(Ljava/lang/CharSequence;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "queryText"
        }
    .end annotation

    .line 1040
    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->setQuery(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "state"
        }
    .end annotation

    .line 1529
    :try_start_0
    check-cast p1, Lcom/hozon/widget/SearchView$SavedState;

    .line 1530
    invoke-virtual {p1}, Landroid/view/View$BaseSavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/widget/LinearLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 1531
    iget-boolean p1, p1, Lcom/hozon/widget/SearchView$SavedState;->isIconified:Z

    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->updateViewsVisibility(Z)V

    .line 1532
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestLayout()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 1520
    invoke-super {p0}, Landroid/widget/LinearLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 1521
    new-instance v1, Lcom/hozon/widget/SearchView$SavedState;

    invoke-direct {v1, v0}, Lcom/hozon/widget/SearchView$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 1522
    invoke-virtual {p0}, Lcom/hozon/widget/SearchView;->isIconified()Z

    move-result v0

    iput-boolean v0, v1, Lcom/hozon/widget/SearchView$SavedState;->isIconified:Z

    return-object v1
.end method

.method onTextFocusChanged()V
    .locals 1

    .line 1442
    invoke-virtual {p0}, Lcom/hozon/widget/SearchView;->isIconified()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/hozon/widget/SearchView;->updateViewsVisibility(Z)V

    .line 1445
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->postUpdateFocusedState()V

    .line 1446
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1447
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->forceSuggestionQuery()V

    :cond_0
    return-void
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

    .line 1453
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onWindowFocusChanged(Z)V

    .line 1455
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->postUpdateFocusedState()V

    return-void
.end method

.method public requestFocus(ILandroid/graphics/Rect;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "direction",
            "previouslyFocusedRect"
        }
    .end annotation

    .line 530
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mClearingFocus:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 532
    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isFocusable()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 534
    :cond_1
    invoke-virtual {p0}, Lcom/hozon/widget/SearchView;->isIconified()Z

    move-result v0

    if-nez v0, :cond_3

    .line 535
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0, p1, p2}, Landroid/widget/EditText;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 537
    invoke-direct {p0, v1}, Lcom/hozon/widget/SearchView;->updateViewsVisibility(Z)V

    :cond_2
    return p1

    .line 541
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p1

    return p1
.end method

.method public setAppSearchData(Landroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "appSearchData"
        }
    .end annotation

    .line 478
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mAppSearchData:Landroid/os/Bundle;

    return-void
.end method

.method public setBackViewEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "backViewEnable"
        }
    .end annotation

    .line 1360
    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mBackViewEnable:Z

    .line 1361
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mBackButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public setIconified(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iconify"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 750
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->onCloseClicked()V

    goto :goto_0

    .line 752
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->onSearchClicked()V

    :goto_0
    return-void
.end method

.method public setIconifiedByDefault(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iconified"
        }
    .end annotation

    .line 710
    iget-boolean v0, p0, Lcom/hozon/widget/SearchView;->mIconifiedByDefault:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 711
    :cond_0
    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mIconifiedByDefault:Z

    .line 712
    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->updateViewsVisibility(Z)V

    .line 713
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->updateQueryHint()V

    return-void
.end method

.method public setImeOptions(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "imeOptions"
        }
    .end annotation

    .line 489
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setImeOptions(I)V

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

    .line 511
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    return-void
.end method

.method public setMaxWidth(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxpixels"
        }
    .end annotation

    .line 845
    iput p1, p0, Lcom/hozon/widget/SearchView;->mMaxWidth:I

    .line 847
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestLayout()V

    return-void
.end method

.method public setOnBackClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onBackClickListener"
        }
    .end annotation

    .line 1346
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mOnBackClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setOnCloseListener(Lcom/hozon/widget/SearchView$OnCloseListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 573
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mOnCloseListener:Lcom/hozon/widget/SearchView$OnCloseListener;

    return-void
.end method

.method public setOnQueryTextFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 582
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mOnQueryTextFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

    return-void
.end method

.method public setOnQueryTextListener(Lcom/hozon/widget/SearchView$OnQueryTextListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 564
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mOnQueryChangeListener:Lcom/hozon/widget/SearchView$OnQueryTextListener;

    return-void
.end method

.method public setOnSearchClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 603
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mOnSearchClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setOnSuggestionListener(Lcom/hozon/widget/SearchView$OnSuggestionListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 591
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mOnSuggestionListener:Lcom/hozon/widget/SearchView$OnSuggestionListener;

    return-void
.end method

.method public setOnVoiceClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onVoiceClickListener"
        }
    .end annotation

    .line 1353
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mOnVoiceClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setPendingShowSoftInput(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isShown"
        }
    .end annotation

    .line 1376
    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mPendingShowSoftInput:Z

    return-void
.end method

.method public setQuery(Ljava/lang/CharSequence;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "query",
            "submit"
        }
    .end annotation

    .line 640
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_0

    .line 642
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 643
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mUserQuery:Ljava/lang/CharSequence;

    :cond_0
    if-eqz p2, :cond_1

    .line 647
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 648
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->onSubmitQuery()V

    :cond_1
    return-void
.end method

.method public setQueryHint(Ljava/lang/CharSequence;)V
    .locals 0
    .param p1    # Ljava/lang/CharSequence;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hint"
        }
    .end annotation

    .line 663
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mQueryHint:Ljava/lang/CharSequence;

    .line 664
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->updateQueryHint()V

    return-void
.end method

.method public setQueryRefinementEnabled(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 803
    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mQueryRefinement:Z

    .line 804
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    instance-of v1, v0, Lcom/hozon/widget/SuggestionsAdapter;

    if-eqz v1, :cond_1

    .line 805
    check-cast v0, Lcom/hozon/widget/SuggestionsAdapter;

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    invoke-virtual {v0, p1}, Lcom/hozon/widget/SuggestionsAdapter;->setQueryRefinement(I)V

    :cond_1
    return-void
.end method

.method public setSearchButtonText(Ljava/lang/CharSequence;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 618
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setSearchViewEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "searchViewEnable"
        }
    .end annotation

    .line 610
    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mSearchViewEnable:Z

    .line 611
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchButton:Landroid/widget/Button;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method public setSearchableInfo(Lcom/hozon/utils/SearchableInfo;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "searchable"
        }
    .end annotation

    .line 420
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchable:Lcom/hozon/utils/SearchableInfo;

    if-eqz p1, :cond_0

    .line 422
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->updateSearchAutoComplete()V

    .line 423
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->updateQueryHint()V

    .line 426
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/SearchView;->hasVoiceSearch()Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mVoiceButtonEnabled:Z

    if-eqz p1, :cond_1

    .line 431
    iget-object p1, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    const-string v0, "nm"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setPrivateImeOptions(Ljava/lang/String;)V

    .line 433
    :cond_1
    invoke-virtual {p0}, Lcom/hozon/widget/SearchView;->isIconified()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->updateViewsVisibility(Z)V

    return-void
.end method

.method public setSubmitButtonEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 776
    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mSubmitButtonEnabled:Z

    .line 777
    invoke-virtual {p0}, Lcom/hozon/widget/SearchView;->isIconified()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/hozon/widget/SearchView;->updateViewsVisibility(Z)V

    return-void
.end method

.method public setSuggestionsAdapter(Lcom/hozon/widget/CursorAdapter;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "adapter"
        }
    .end annotation

    .line 825
    iput-object p1, p0, Lcom/hozon/widget/SearchView;->mSuggestionsAdapter:Lcom/hozon/widget/CursorAdapter;

    .line 827
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mSearchSrcTextView:Lcom/hozon/widget/SearchView$SearchAutoComplete;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/AutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setVoiceButtonEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "voiceButtonEnabled"
        }
    .end annotation

    .line 1368
    iput-boolean p1, p0, Lcom/hozon/widget/SearchView;->mVoiceButtonEnabled:Z

    .line 1369
    iget-object v0, p0, Lcom/hozon/widget/SearchView;->mVoiceButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
