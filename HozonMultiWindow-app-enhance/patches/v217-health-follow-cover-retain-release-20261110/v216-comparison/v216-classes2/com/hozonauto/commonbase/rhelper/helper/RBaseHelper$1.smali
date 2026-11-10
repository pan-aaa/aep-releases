.class Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper$1;
.super Ljava/lang/Object;
.source "RBaseHelper.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->addOnGlobalLayoutListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;)V
    .registers 2

    .line 554
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper$1;->this$0:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 3

    .line 557
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 558
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper$1;->this$0:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 4

    .line 563
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 564
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper$1;->this$0:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 565
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method
