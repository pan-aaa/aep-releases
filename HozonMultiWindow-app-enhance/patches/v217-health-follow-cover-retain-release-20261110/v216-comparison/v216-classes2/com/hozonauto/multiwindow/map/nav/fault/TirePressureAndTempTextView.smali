.class public Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;
.super Landroid/widget/TextView;
.source "TirePressureAndTempTextView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;
    }
.end annotation


# instance fields
.field private mIsTimeOut:Z

.field private mIsWarn:Z

.field private mValue:Ljava/lang/String;

.field private type:I

.field private typeface:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 45
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 53
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, -0x1

    .line 28
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->type:I

    const-string p2, ""

    .line 30
    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->mValue:Ljava/lang/String;

    const p2, 0x7f0f0215

    .line 54
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->typeface:Landroid/graphics/Typeface;

    return-void
.end method

.method private updateTextColor()V
    .registers 9

    .line 76
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 77
    new-instance v1, Landroid/text/SpannableString;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->mValue:Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 79
    new-instance v2, Landroid/text/style/TypefaceSpan;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->typeface:Landroid/graphics/Typeface;

    invoke-direct {v2, v3}, Landroid/text/style/TypefaceSpan;-><init>(Landroid/graphics/Typeface;)V

    invoke-virtual {v1}, Landroid/text/SpannableString;->length()I

    move-result v3

    const/16 v4, 0x12

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 80
    new-instance v2, Landroid/text/style/AbsoluteSizeSpan;

    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->type:I

    const v7, 0x7f06095d

    if-nez v6, :cond_2e

    const v6, 0x7f060946

    goto :goto_2f

    :cond_2e
    move v6, v7

    :goto_2f
    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableString;->length()I

    move-result v3

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 81
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-boolean v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->mIsWarn:Z

    if-eqz v6, :cond_4f

    iget-boolean v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->mIsTimeOut:Z

    if-nez v6, :cond_4f

    const v6, 0x7f05027b

    goto :goto_52

    :cond_4f
    const v6, 0x7f0503a9

    :goto_52
    invoke-static {v3, v6}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 82
    invoke-virtual {v1}, Landroid/text/SpannableString;->length()I

    move-result v3

    .line 81
    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 83
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 84
    new-instance v1, Landroid/text/SpannableString;

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->type:I

    if-nez v2, :cond_6c

    const-string v2, " bar"

    goto :goto_6e

    :cond_6c
    const-string v2, " \u2103"

    :goto_6e
    invoke-direct {v1, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 85
    new-instance v2, Landroid/text/style/TypefaceSpan;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->typeface:Landroid/graphics/Typeface;

    invoke-direct {v2, v3}, Landroid/text/style/TypefaceSpan;-><init>(Landroid/graphics/Typeface;)V

    invoke-virtual {v1}, Landroid/text/SpannableString;->length()I

    move-result v3

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 86
    new-instance v2, Landroid/text/style/AbsoluteSizeSpan;

    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableString;->length()I

    move-result v3

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 87
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v3

    const v6, 0x7f050555

    invoke-static {v3, v6}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableString;->length()I

    move-result v3

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 88
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 89
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 94
    invoke-super {p0, p1}, Landroid/widget/TextView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 95
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->updateTextColor()V

    return-void
.end method

.method public setTirePressValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V
    .registers 7

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setTirePressValue area:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " tirePressValue"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " isWarn:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " isTimeOut:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TirePressureAndTempTextView"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 59
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->type:I

    .line 60
    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->mValue:Ljava/lang/String;

    .line 61
    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->mIsWarn:Z

    .line 62
    iput-boolean p4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->mIsTimeOut:Z

    .line 63
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->updateTextColor()V

    return-void
.end method

.method public setTireTempValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V
    .registers 7

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setTireTempValue area:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " tireTempValue:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " isWarn:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " isTimeOut:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TirePressureAndTempTextView"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 68
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->type:I

    .line 69
    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->mValue:Ljava/lang/String;

    .line 70
    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->mIsWarn:Z

    .line 71
    iput-boolean p4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->mIsTimeOut:Z

    .line 72
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->updateTextColor()V

    return-void
.end method
