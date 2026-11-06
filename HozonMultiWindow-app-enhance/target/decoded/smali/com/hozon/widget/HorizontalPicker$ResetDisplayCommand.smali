.class Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;
.super Ljava/lang/Object;
.source "HorizontalPicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/HorizontalPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ResetDisplayCommand"
.end annotation


# instance fields
.field private motionEvent:Landroid/view/MotionEvent;

.field final synthetic this$0:Lcom/hozon/widget/HorizontalPicker;


# direct methods
.method public constructor <init>(Lcom/hozon/widget/HorizontalPicker;Landroid/view/MotionEvent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "event"
        }
    .end annotation

    .line 2317
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2318
    iput-object p2, p0, Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;->motionEvent:Landroid/view/MotionEvent;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "HorizontalPicker"

    const-string v1, "ResetDisplayCommand actionUpOrCancel"

    .line 2327
    invoke-static {v0, v1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2328
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;->this$0:Lcom/hozon/widget/HorizontalPicker;

    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;->motionEvent:Landroid/view/MotionEvent;

    invoke-static {v0, v1}, Lcom/hozon/widget/HorizontalPicker;->access$1600(Lcom/hozon/widget/HorizontalPicker;Landroid/view/MotionEvent;)V

    return-void
.end method

.method public updateMotionEvent(Landroid/view/MotionEvent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 2322
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$ResetDisplayCommand;->motionEvent:Landroid/view/MotionEvent;

    return-void
.end method
