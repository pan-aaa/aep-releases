.class Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;
.super Ljava/lang/Object;
.source "AdasNnpView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasNnpView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SelfCalibrationRunnable"
.end annotation


# instance fields
.field private progress:I

.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasNnpView;


# direct methods
.method private constructor <init>(Lcom/hozonauto/adas/view/AdasNnpView;)V
    .registers 2

    .line 241
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;->this$0:Lcom/hozonauto/adas/view/AdasNnpView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/adas/view/AdasNnpView;Lcom/hozonauto/adas/view/AdasNnpView$1;)V
    .registers 3

    .line 241
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;-><init>(Lcom/hozonauto/adas/view/AdasNnpView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 251
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;->this$0:Lcom/hozonauto/adas/view/AdasNnpView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasNnpView;->access$400(Lcom/hozonauto/adas/view/AdasNnpView;)Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->nnpSelfCalibrationView:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;->progress:I

    const/4 v2, 0x0

    if-ltz v1, :cond_f

    move v1, v2

    goto :goto_11

    :cond_f
    const/16 v1, 0x8

    :goto_11
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 252
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;->this$0:Lcom/hozonauto/adas/view/AdasNnpView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasNnpView;->access$400(Lcom/hozonauto/adas/view/AdasNnpView;)Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->progressNnpSelfCalibration:Lcom/hozonauto/adas/view/CircleProgressBar;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;->progress:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/view/CircleProgressBar;->setProgress(I)V

    return-void
.end method

.method public setProgress(I)V
    .registers 2

    .line 246
    iput p1, p0, Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;->progress:I

    return-void
.end method
