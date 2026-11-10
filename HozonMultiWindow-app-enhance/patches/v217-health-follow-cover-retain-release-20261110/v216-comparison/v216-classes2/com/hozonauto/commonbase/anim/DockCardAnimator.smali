.class public Lcom/hozonauto/commonbase/anim/DockCardAnimator;
.super Ljava/lang/Object;
.source "DockCardAnimator.java"


# static fields
.field private static activityOptions:Landroid/app/ActivityOptions; = null

.field private static showAnaim:Z = true


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 18
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    sget v1, Lcom/hozonauto/commonbase/R$anim;->dock_card_zoom_enter:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/commonbase/anim/DockCardAnimator;->activityOptions:Landroid/app/ActivityOptions;

    return-void
.end method

.method public static getActivityOptions()Landroid/app/ActivityOptions;
    .registers 1

    .line 22
    sget-boolean v0, Lcom/hozonauto/commonbase/anim/DockCardAnimator;->showAnaim:Z

    if-eqz v0, :cond_7

    .line 23
    sget-object v0, Lcom/hozonauto/commonbase/anim/DockCardAnimator;->activityOptions:Landroid/app/ActivityOptions;

    return-object v0

    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method
