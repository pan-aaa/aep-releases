.class public Lcom/hozonauto/commonbase/rhelper/RTextView;
.super Landroid/widget/TextView;
.source "RTextView.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/TextView;",
        "Ljava/lang/Object<",
        "Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;",
        ">;"
    }
.end annotation


# instance fields
.field private mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/commonbase/rhelper/RTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 26
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 27
    new-instance v0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;

    invoke-direct {v0, p1, p0, p2}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;-><init>(Landroid/content/Context;Landroid/widget/TextView;Landroid/util/AttributeSet;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/RTextView;->mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;

    return-void
.end method


# virtual methods
.method public bridge synthetic getHelper()Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;
    .registers 2

    .line 17
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/RTextView;->getHelper()Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;

    move-result-object v0

    return-object v0
.end method

.method public getHelper()Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;
    .registers 2

    .line 32
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/RTextView;->mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 38
    invoke-super {p0, p1}, Landroid/widget/TextView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 39
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RTextView;->mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;

    if-eqz p1, :cond_a

    .line 40
    invoke-virtual {p1}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->applySkin()V

    :cond_a
    return-void
.end method
