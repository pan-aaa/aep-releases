.class Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;
.super Landroid/view/View;
.source "HzFixedTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TabItem"
.end annotation


# instance fields
.field protected contentDescription:Ljava/lang/String;

.field protected id:I

.field protected isEnabled:Z

.field protected msg:Ljava/lang/String;

.field protected selectedImage:I

.field protected text:Ljava/lang/String;

.field protected unselectedImage:I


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

    .line 1014
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 1018
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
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

    .line 1022
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p3, "HzFixedTabLayout"

    if-eqz p2, :cond_6c

    .line 1024
    sget-object v0, Lcom/hozon/R$styleable;->HzTabLayout:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 1025
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_hz_text:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->text:Ljava/lang/String;

    .line 1026
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_hz_selectedImage:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->selectedImage:I

    .line 1027
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_hz_unselectedImage:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->unselectedImage:I

    .line 1028
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_hz_msg:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->msg:Ljava/lang/String;

    .line 1029
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_hz_enabled:I

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->isEnabled:Z

    .line 1030
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_android_contentDescription:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->contentDescription:Ljava/lang/String;

    .line 1031
    sget p2, Lcom/hozon/R$styleable;->HzTabLayout_android_id:I

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->id:I

    .line 1032
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "TabItem id:  "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->id:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", text "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->text:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1033
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_71

    :cond_6c
    const-string p1, "attrs is null"

    .line 1035
    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_71
    return-void
.end method
