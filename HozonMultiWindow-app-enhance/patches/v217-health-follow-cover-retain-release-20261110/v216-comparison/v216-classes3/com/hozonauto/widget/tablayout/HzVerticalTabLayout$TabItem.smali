.class Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;
.super Landroid/view/View;
.source "HzVerticalTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TabItem"
.end annotation


# instance fields
.field protected contentDescription:Ljava/lang/String;

.field protected id:I

.field protected isEnabled:Z

.field protected selectedImage:I

.field protected text:Ljava/lang/String;

.field protected unselectedImage:I

.field protected visibility:I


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

    .line 1111
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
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

    const/4 v0, 0x0

    .line 1115
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6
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

    .line 1119
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    if-eqz p2, :cond_5a

    .line 1121
    sget-object p3, Lcom/hozon/R$styleable;->HzTabLayout:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 1122
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_hz_text:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->text:Ljava/lang/String;

    .line 1123
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_hz_selectedImage:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->selectedImage:I

    .line 1124
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_hz_unselectedImage:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->unselectedImage:I

    .line 1125
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_hz_enabled:I

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->isEnabled:Z

    .line 1126
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_hz_visibility:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    .line 1127
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_android_contentDescription:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->contentDescription:Ljava/lang/String;

    .line 1128
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_android_id:I

    const/4 v1, -0x1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->id:I

    .line 1129
    iget p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    if-eqz p2, :cond_55

    if-eq p2, v0, :cond_51

    const/16 p2, 0x8

    .line 1138
    iput p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    goto :goto_57

    :cond_51
    const/4 p2, 0x4

    .line 1134
    iput p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    goto :goto_57

    .line 1131
    :cond_55
    iput p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    .line 1141
    :goto_57
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_5a
    return-void
.end method
