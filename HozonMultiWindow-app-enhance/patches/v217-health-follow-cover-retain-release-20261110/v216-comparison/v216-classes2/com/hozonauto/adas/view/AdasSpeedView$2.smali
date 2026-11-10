.class Lcom/hozonauto/adas/view/AdasSpeedView$2;
.super Ljava/lang/Object;
.source "AdasSpeedView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/adas/view/AdasSpeedView;->setSpeedHide()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasSpeedView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasSpeedView;)V
    .registers 2

    .line 111
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSpeedView$2;->this$0:Lcom/hozonauto/adas/view/AdasSpeedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 114
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSpeedView$2;->this$0:Lcom/hozonauto/adas/view/AdasSpeedView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasSpeedView;->access$100(Lcom/hozonauto/adas/view/AdasSpeedView;)Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 115
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSpeedView$2;->this$0:Lcom/hozonauto/adas/view/AdasSpeedView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_f
    return-void
.end method
