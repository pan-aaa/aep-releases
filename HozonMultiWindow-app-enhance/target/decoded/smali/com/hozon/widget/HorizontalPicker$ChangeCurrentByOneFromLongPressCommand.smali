.class Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;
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
    name = "ChangeCurrentByOneFromLongPressCommand"
.end annotation


# instance fields
.field private mIncrement:Z

.field final synthetic this$0:Lcom/hozon/widget/HorizontalPicker;


# direct methods
.method constructor <init>(Lcom/hozon/widget/HorizontalPicker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 2377
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$500(Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;Z)V
    .locals 0

    .line 2377
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;->setStep(Z)V

    return-void
.end method

.method private setStep(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "increment"
        }
    .end annotation

    .line 2381
    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;->mIncrement:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2386
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;->this$0:Lcom/hozon/widget/HorizontalPicker;

    iget-boolean v1, p0, Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;->mIncrement:Z

    invoke-static {v0, v1}, Lcom/hozon/widget/HorizontalPicker;->access$200(Lcom/hozon/widget/HorizontalPicker;Z)V

    .line 2387
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$ChangeCurrentByOneFromLongPressCommand;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$1700(Lcom/hozon/widget/HorizontalPicker;)J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
