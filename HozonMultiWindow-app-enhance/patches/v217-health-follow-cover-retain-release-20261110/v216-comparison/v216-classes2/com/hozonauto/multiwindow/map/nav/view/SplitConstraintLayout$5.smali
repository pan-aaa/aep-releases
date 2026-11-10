.class Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$5;
.super Ljava/lang/Object;
.source "SplitConstraintLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V
    .registers 2

    .line 330
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$5;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 333
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$5;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->startCardAnimUp(Landroid/view/View;)V

    return-void
.end method
