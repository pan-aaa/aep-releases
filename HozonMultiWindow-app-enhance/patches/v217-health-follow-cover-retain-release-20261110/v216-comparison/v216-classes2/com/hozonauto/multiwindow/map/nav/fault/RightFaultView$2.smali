.class Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$2;
.super Ljava/lang/Object;
.source "RightFaultView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->onCreateView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)V
    .registers 2

    .line 98
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 101
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 102
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;->rearSeatBeltClick()V

    :cond_11
    return-void
.end method
