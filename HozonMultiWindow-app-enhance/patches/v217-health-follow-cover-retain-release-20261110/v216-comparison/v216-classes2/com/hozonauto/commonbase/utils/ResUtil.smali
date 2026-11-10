.class public Lcom/hozonauto/commonbase/utils/ResUtil;
.super Ljava/lang/Object;
.source "ResUtil.java"


# direct methods
.method public static getColor(I)I
    .registers 2

    .line 111
    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    return p0
.end method

.method public static getResources()Landroid/content/res/Resources;
    .registers 1

    .line 115
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    return-object v0
.end method

.method public static getString(I)Ljava/lang/String;
    .registers 2

    .line 95
    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
