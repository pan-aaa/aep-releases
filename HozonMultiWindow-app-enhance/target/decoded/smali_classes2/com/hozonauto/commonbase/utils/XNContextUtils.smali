.class public Lcom/hozonauto/commonbase/utils/XNContextUtils;
.super Ljava/lang/Object;
.source "XNContextUtils.java"


# static fields
.field private static sContext:Landroid/app/Application;


# direct methods
.method public static getContext()Landroid/app/Application;
    .locals 1

    .line 39
    sget-object v0, Lcom/hozonauto/commonbase/utils/XNContextUtils;->sContext:Landroid/app/Application;

    return-object v0
.end method

.method public static init(Landroid/app/Application;)V
    .locals 0

    .line 30
    sput-object p0, Lcom/hozonauto/commonbase/utils/XNContextUtils;->sContext:Landroid/app/Application;

    return-void
.end method
