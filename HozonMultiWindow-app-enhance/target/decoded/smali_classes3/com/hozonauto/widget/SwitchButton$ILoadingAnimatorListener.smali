.class public interface abstract Lcom/hozonauto/widget/SwitchButton$ILoadingAnimatorListener;
.super Ljava/lang/Object;
.source "SwitchButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/SwitchButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ILoadingAnimatorListener"
.end annotation


# virtual methods
.method public abstract onLoadingAnimationEnd(Lcom/hozonauto/widget/SwitchButton;Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "view",
            "isTimeout"
        }
    .end annotation
.end method

.method public abstract onLoadingAnimationStart(Lcom/hozonauto/widget/SwitchButton;Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "view",
            "isChecked"
        }
    .end annotation
.end method
