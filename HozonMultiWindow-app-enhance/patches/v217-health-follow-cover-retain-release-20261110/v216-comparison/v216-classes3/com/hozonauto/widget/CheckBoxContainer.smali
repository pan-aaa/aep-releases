.class public Lcom/hozonauto/widget/CheckBoxContainer;
.super Landroid/view/ViewGroup;
.source "CheckBoxContainer.java"

# interfaces
.implements Lcom/hozonauto/widget/CheckBox$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/CheckBoxContainer$OnItemCheckedChangeListener;
    }
.end annotation


# instance fields
.field private gridRow:I

.field private final horizontalSpacing:I

.field private final itemMaxWidth:I

.field private itemStrList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mContentDescription:Ljava/lang/String;

.field private mHeight:I

.field private mOnItemCheckedChangeListener:Lcom/hozonauto/widget/CheckBoxContainer$OnItemCheckedChangeListener;

.field private mOrientation:I

.field private mWidth:I

.field private final verticalSpacing:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 116
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/CheckBoxContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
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

    .line 120
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/CheckBoxContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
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

    .line 124
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozonauto/widget/CheckBoxContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 6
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

    .line 128
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 107
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemStrList:Ljava/util/List;

    const-string p3, ""

    .line 111
    iput-object p3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mContentDescription:Ljava/lang/String;

    .line 130
    sget-object p3, Lcom/hozon/R$styleable;->CheckBoxContainer:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 131
    sget p3, Lcom/hozon/R$styleable;->CheckBoxContainer_hz_layoutStyle:I

    const/4 p4, 0x0

    invoke-virtual {p2, p3, p4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    iput p3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mOrientation:I

    .line 132
    sget p3, Lcom/hozon/R$styleable;->CheckBoxContainer_hz_row:I

    const/4 v0, 0x1

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    iput p3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->gridRow:I

    .line 134
    sget p3, Lcom/hozon/R$styleable;->CheckBoxContainer_android_horizontalSpacing:I

    const/16 v0, 0x30

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->horizontalSpacing:I

    .line 135
    sget p3, Lcom/hozon/R$styleable;->CheckBoxContainer_android_verticalSpacing:I

    const/16 v0, 0x28

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->verticalSpacing:I

    .line 136
    sget p3, Lcom/hozon/R$styleable;->CheckBoxContainer_hz_itemMaxWidth:I

    const/4 v0, -0x2

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemMaxWidth:I

    .line 137
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p3

    if-eqz p3, :cond_53

    .line 138
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p3

    invoke-interface {p3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mContentDescription:Ljava/lang/String;

    .line 140
    :cond_53
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mContentDescription:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "$HozonWidget_CheckBoxContainer"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Landroid/view/ViewGroup;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 141
    sget p3, Lcom/hozon/R$styleable;->CheckBoxContainer_hz_valueArray:I

    invoke-virtual {p2, p3, p4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    if-lez p3, :cond_84

    .line 143
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_84

    .line 145
    iget-object p3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemStrList:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 152
    :cond_84
    invoke-direct {p0}, Lcom/hozonauto/widget/CheckBoxContainer;->initView()V

    .line 154
    invoke-virtual {p0}, Landroid/view/ViewGroup;->isEnabled()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/CheckBoxContainer;->setEnabled(Z)V

    .line 156
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private addItemView(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    if-ltz p1, :cond_51

    .line 226
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemStrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_51

    iget-object v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemStrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_13

    goto :goto_51

    .line 229
    :cond_13
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemStrList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 231
    new-instance v1, Lcom/hozonauto/widget/CheckBox;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/hozonauto/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 232
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout;->setTag(Ljava/lang/Object;)V

    .line 234
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 236
    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    .line 237
    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 238
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/CheckBox;->setText(Ljava/lang/String;)V

    .line 241
    iget p1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemMaxWidth:I

    if-lez p1, :cond_4b

    iget p1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mOrientation:I

    if-eqz p1, :cond_46

    const/4 v0, 0x1

    if-ne p1, v0, :cond_4b

    .line 242
    :cond_46
    iget p1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemMaxWidth:I

    invoke-virtual {v1, p1}, Lcom/hozonauto/widget/CheckBox;->setMaxWidth(I)V

    .line 245
    :cond_4b
    invoke-virtual {v1, p0}, Lcom/hozonauto/widget/CheckBox;->setOnCheckedChangeListener(Lcom/hozonauto/widget/CheckBox$OnCheckedChangeListener;)V

    .line 246
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_51
    :goto_51
    return-void
.end method

.method private initView()V
    .registers 3

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initView getChildCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CheckBoxContainer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 164
    :goto_1b
    iget-object v1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemStrList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 165
    invoke-direct {p0, v0}, Lcom/hozonauto/widget/CheckBoxContainer;->addItemView(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_29
    return-void
.end method

.method private measureGrid(I)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "widthMeasureSpec"
        }
    .end annotation

    .line 491
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 498
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_b
    if-ge v1, v0, :cond_2a

    .line 502
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 503
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    if-eqz v1, :cond_22

    .line 506
    iget v5, p0, Lcom/hozonauto/widget/CheckBoxContainer;->gridRow:I

    rem-int v5, v1, v5

    if-nez v5, :cond_22

    .line 507
    iget v3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->verticalSpacing:I

    add-int/2addr v2, v3

    add-int/2addr v2, v4

    goto :goto_26

    :cond_22
    if-le v4, v3, :cond_27

    add-int/2addr v2, v4

    sub-int/2addr v2, v3

    :goto_26
    move v3, v4

    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 518
    :cond_2a
    iput p1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    .line 519
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result p1

    add-int/2addr v2, p1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result p1

    add-int/2addr v2, p1

    iput v2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    .line 520
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "measureGrid mWidth: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", mHeight"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CheckBoxContainer"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    iget p1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    iget v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->setMeasuredDimension(II)V

    return-void
.end method

.method private measureHorizontal(I)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "widthMeasureSpec"
        }
    .end annotation

    .line 423
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 426
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v0

    sub-int v0, p1, v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 435
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    move v5, v4

    :goto_17
    if-ge v2, v1, :cond_3d

    .line 438
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 439
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I

    move-result v7

    .line 440
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    add-int/2addr v4, v7

    if-le v4, v0, :cond_32

    .line 444
    iget v4, p0, Lcom/hozonauto/widget/CheckBoxContainer;->verticalSpacing:I

    add-int/2addr v3, v4

    add-int/2addr v3, v6

    .line 445
    iget v4, p0, Lcom/hozonauto/widget/CheckBoxContainer;->horizontalSpacing:I

    add-int/2addr v7, v4

    move v5, v6

    move v4, v7

    goto :goto_3a

    :cond_32
    if-le v6, v5, :cond_37

    add-int/2addr v3, v6

    sub-int/2addr v3, v5

    move v5, v6

    .line 455
    :cond_37
    iget v6, p0, Lcom/hozonauto/widget/CheckBoxContainer;->horizontalSpacing:I

    add-int/2addr v4, v6

    :goto_3a
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 458
    :cond_3d
    iput p1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    .line 459
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result p1

    add-int/2addr v3, p1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result p1

    add-int/2addr v3, p1

    iput v3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    .line 460
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "measureHorizontal mWidth: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", mHeight: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CheckBoxContainer"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    iget p1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    iget v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->setMeasuredDimension(II)V

    return-void
.end method

.method private measureVertical(I)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "widthMeasureSpec"
        }
    .end annotation

    .line 466
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 470
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_a
    if-ge v1, v0, :cond_1e

    .line 473
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 474
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    if-nez v1, :cond_17

    goto :goto_1a

    .line 480
    :cond_17
    iget v4, p0, Lcom/hozonauto/widget/CheckBoxContainer;->verticalSpacing:I

    add-int/2addr v2, v4

    :goto_1a
    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 483
    :cond_1e
    iput p1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    .line 484
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result p1

    add-int/2addr v2, p1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result p1

    add-int/2addr v2, p1

    iput v2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    .line 485
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "measureVertical mWidth: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", mHeight: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CheckBoxContainer"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 487
    iget p1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    iget v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->setMeasuredDimension(II)V

    return-void
.end method


# virtual methods
.method public getCheckedIndexList()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 293
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 294
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_2a

    .line 296
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lcom/hozonauto/widget/CheckBox;

    if-eqz v3, :cond_27

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/widget/CheckBox;

    invoke-virtual {v3}, Lcom/hozonauto/widget/CheckBox;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_27

    .line 297
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_2a
    return-object v0
.end method

.method public getItemCount()I
    .registers 2

    .line 284
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemStrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getValueList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 280
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemStrList:Ljava/util/List;

    return-object v0
.end method

.method public onCheckedChanged(Lcom/hozonauto/widget/CheckBox;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "checkBox",
            "isChecked"
        }
    .end annotation

    .line 620
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mOnItemCheckedChangeListener:Lcom/hozonauto/widget/CheckBoxContainer$OnItemCheckedChangeListener;

    if-eqz v0, :cond_1a

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_1a

    .line 624
    :cond_b
    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 626
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mOnItemCheckedChangeListener:Lcom/hozonauto/widget/CheckBoxContainer$OnItemCheckedChangeListener;

    invoke-interface {v0, p1, p2}, Lcom/hozonauto/widget/CheckBoxContainer$OnItemCheckedChangeListener;->onItemCheckedChanged(IZ)V

    :cond_1a
    :goto_1a
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 251
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 252
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_1e

    .line 254
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Lcom/hozonauto/widget/CheckBox;

    if-eqz v2, :cond_1b

    .line 255
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/widget/CheckBox;

    invoke-virtual {v2, p1}, Lcom/hozonauto/widget/CheckBox;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_1e
    return-void
.end method

.method protected onFinishInflate()V
    .registers 4

    .line 174
    invoke-super {p0}, Landroid/view/ViewGroup;->onFinishInflate()V

    .line 175
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemStrList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v0, v1, :cond_23

    .line 176
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemStrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->itemStrList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->removeViews(II)V

    :cond_23
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ev"
        }
    .end annotation

    .line 527
    invoke-virtual {p0}, Landroid/view/ViewGroup;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p1, 0x1

    return p1

    .line 530
    :cond_8
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 14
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

    .line 359
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "onLayout mOrientation: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mOrientation:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",width: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", height: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CheckBoxContainer"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    .line 362
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result p2

    .line 363
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result p3

    .line 367
    iget p4, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mOrientation:I

    const/4 p5, 0x2

    const/4 v0, 0x0

    if-ne p4, p5, :cond_54

    .line 368
    iget p4, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v1

    sub-int/2addr p4, v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v1

    sub-int/2addr p4, v1

    iget v1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->gridRow:I

    add-int/lit8 v2, v1, -0x1

    iget v3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->horizontalSpacing:I

    mul-int/2addr v2, v3

    sub-int/2addr p4, v2

    div-int/2addr p4, v1

    goto :goto_55

    :cond_54
    move p4, v0

    :goto_55
    move v1, v0

    move v2, v1

    :goto_57
    if-ge v1, p1, :cond_b7

    .line 374
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 375
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    .line 376
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    .line 379
    iget v6, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mOrientation:I

    if-eqz v6, :cond_98

    const/4 v7, 0x1

    if-eq v6, v7, :cond_8d

    if-eq v6, p5, :cond_6f

    goto :goto_b4

    :cond_6f
    if-eqz v1, :cond_80

    .line 402
    iget v4, p0, Lcom/hozonauto/widget/CheckBoxContainer;->gridRow:I

    rem-int v4, v1, v4

    if-nez v4, :cond_80

    .line 403
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result p2

    add-int/2addr p3, v2

    .line 404
    iget v2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->verticalSpacing:I

    add-int/2addr p3, v2

    move v2, v0

    .line 409
    :cond_80
    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int v4, p2, p4

    add-int/2addr v5, p3

    .line 411
    invoke-virtual {v3, p2, p3, v4, v5}, Landroid/view/View;->layout(IIII)V

    .line 412
    iget p2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->horizontalSpacing:I

    goto :goto_b2

    :cond_8d
    add-int/2addr v4, p2

    add-int v6, p3, v5

    .line 396
    invoke-virtual {v3, p2, p3, v4, v6}, Landroid/view/View;->layout(IIII)V

    .line 397
    iget v3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->verticalSpacing:I

    add-int/2addr v5, v3

    add-int/2addr p3, v5

    goto :goto_b4

    :cond_98
    add-int v6, p2, v4

    .line 382
    iget v7, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    if-le v6, v7, :cond_a7

    .line 383
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result p2

    add-int/2addr p3, v2

    .line 384
    iget v2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->verticalSpacing:I

    add-int/2addr p3, v2

    move v2, v0

    .line 389
    :cond_a7
    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/2addr v4, p2

    add-int/2addr v5, p3

    .line 391
    invoke-virtual {v3, p2, p3, v4, v5}, Landroid/view/View;->layout(IIII)V

    .line 392
    iget p2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->horizontalSpacing:I

    :goto_b2
    add-int/2addr v4, p2

    move p2, v4

    :goto_b4
    add-int/lit8 v1, v1, 0x1

    goto :goto_57

    :cond_b7
    return-void
.end method

.method protected onMeasure(II)V
    .registers 11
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

    .line 306
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 307
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 311
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    .line 315
    iget v3, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mOrientation:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_40

    .line 316
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v3

    sub-int v3, v0, v3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v5

    sub-int/2addr v3, v5

    iget v5, p0, Lcom/hozonauto/widget/CheckBoxContainer;->gridRow:I

    add-int/lit8 v6, v5, -0x1

    iget v7, p0, Lcom/hozonauto/widget/CheckBoxContainer;->horizontalSpacing:I

    mul-int/2addr v6, v7

    sub-int/2addr v3, v6

    div-int/2addr v3, v5

    .line 320
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    const/4 v6, 0x0

    :goto_2a
    if-ge v6, v5, :cond_40

    .line 322
    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    instance-of v7, v7, Lcom/hozonauto/widget/CheckBox;

    if-eqz v7, :cond_3d

    .line 323
    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/hozonauto/widget/CheckBox;

    invoke-virtual {v7, v3}, Lcom/hozonauto/widget/CheckBox;->setMaxWidth(I)V

    :cond_3d
    add-int/lit8 v6, v6, 0x1

    goto :goto_2a

    .line 329
    :cond_40
    invoke-virtual {p0, p1, p2}, Landroid/view/ViewGroup;->measureChildren(II)V

    const/high16 p2, 0x40000000    # 2.0f

    if-ne v2, p2, :cond_75

    .line 332
    iput v0, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    .line 333
    iput v1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    .line 334
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "measure EXACTLY mWidth: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", mHeight: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CheckBoxContainer"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    iget p1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mWidth:I

    iget p2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mHeight:I

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewGroup;->setMeasuredDimension(II)V

    return-void

    .line 339
    :cond_75
    iget p2, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mOrientation:I

    if-eqz p2, :cond_87

    const/4 v0, 0x1

    if-eq p2, v0, :cond_83

    if-eq p2, v4, :cond_7f

    goto :goto_8a

    .line 349
    :cond_7f
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/CheckBoxContainer;->measureGrid(I)V

    goto :goto_8a

    .line 345
    :cond_83
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/CheckBoxContainer;->measureVertical(I)V

    goto :goto_8a

    .line 341
    :cond_87
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/CheckBoxContainer;->measureHorizontal(I)V

    :goto_8a
    return-void
.end method

.method public varargs setCheckedList([I)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "list"
        }
    .end annotation

    .line 597
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_1b

    aget v2, p1, v1

    if-ltz v2, :cond_18

    .line 598
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_18

    .line 599
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/widget/CheckBox;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/hozonauto/widget/CheckBox;->setChecked(Z)V

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1b
    return-void
.end method

.method public setEnabled(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setEnabled enabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CheckBoxContainer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setEnabled(Z)V

    if-eqz p1, :cond_1e

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_21

    :cond_1e
    const p1, 0x3f0f5c29    # 0.56f

    .line 537
    :goto_21
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setAlpha(F)V

    return-void
.end method

.method public varargs setEnabledList([I)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "list"
        }
    .end annotation

    .line 581
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_1b

    aget v2, p1, v1

    if-ltz v2, :cond_18

    .line 582
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_18

    .line 583
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/widget/CheckBox;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/hozonauto/widget/CheckBox;->setEnabled(Z)V

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1b
    return-void
.end method

.method public setOnItemCheckedChangeListener(Lcom/hozonauto/widget/CheckBoxContainer$OnItemCheckedChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onItemCheckedChangeListener"
        }
    .end annotation

    .line 541
    iput-object p1, p0, Lcom/hozonauto/widget/CheckBoxContainer;->mOnItemCheckedChangeListener:Lcom/hozonauto/widget/CheckBoxContainer$OnItemCheckedChangeListener;

    return-void
.end method

.method public varargs setUnCheckedList([I)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "list"
        }
    .end annotation

    .line 605
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_1b

    aget v3, p1, v2

    if-ltz v3, :cond_18

    .line 606
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_18

    .line 607
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/widget/CheckBox;

    invoke-virtual {v3, v1}, Lcom/hozonauto/widget/CheckBox;->setChecked(Z)V

    :cond_18
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_1b
    return-void
.end method

.method public varargs setUnEnabledList([I)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "list"
        }
    .end annotation

    .line 589
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_1b

    aget v3, p1, v2

    if-ltz v3, :cond_18

    .line 590
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_18

    .line 591
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/widget/CheckBox;

    invoke-virtual {v3, v1}, Lcom/hozonauto/widget/CheckBox;->setEnabled(Z)V

    :cond_18
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_1b
    return-void
.end method
