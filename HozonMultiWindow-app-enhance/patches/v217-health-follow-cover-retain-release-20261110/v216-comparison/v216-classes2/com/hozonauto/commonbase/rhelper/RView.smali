.class public Lcom/hozonauto/commonbase/rhelper/RView;
.super Landroid/view/View;
.source "RView.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/view/View;",
        "Ljava/lang/Object<",
        "Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper<",
        "Lcom/hozonauto/commonbase/rhelper/RView;",
        ">;>;"
    }
.end annotation


# instance fields
.field private mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper<",
            "Lcom/hozonauto/commonbase/rhelper/RView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/commonbase/rhelper/RView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/commonbase/rhelper/RView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 31
    new-instance p3, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    invoke-direct {p3, p1, p0, p2}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/util/AttributeSet;)V

    iput-object p3, p0, Lcom/hozonauto/commonbase/rhelper/RView;->mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    .line 32
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/rhelper/RView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method


# virtual methods
.method public getHelper()Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper<",
            "Lcom/hozonauto/commonbase/rhelper/RView;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/RView;->mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 43
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 44
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RView;->mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    if-eqz p1, :cond_a

    .line 45
    invoke-virtual {p1}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->applySkin()V

    :cond_a
    return-void
.end method
