.class Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;
.super Ljava/lang/Object;
.source "NumberPicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/NumberPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ChangeCurrentByOneFromLongPressCommand"
.end annotation


# instance fields
.field private mIncrement:Z

.field final synthetic this$0:Lcom/hozon/widget/NumberPicker;


# direct methods
.method constructor <init>(Lcom/hozon/widget/NumberPicker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 2495
    iput-object p1, p0, Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;->this$0:Lcom/hozon/widget/NumberPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$500(Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;Z)V
    .locals 0

    .line 2495
    invoke-direct {p0, p1}, Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;->setStep(Z)V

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

    .line 2499
    iput-boolean p1, p0, Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;->mIncrement:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2504
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;->this$0:Lcom/hozon/widget/NumberPicker;

    iget-boolean v1, p0, Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;->mIncrement:Z

    invoke-static {v0, v1}, Lcom/hozon/widget/NumberPicker;->access$200(Lcom/hozon/widget/NumberPicker;Z)V

    .line 2505
    iget-object v0, p0, Lcom/hozon/widget/NumberPicker$ChangeCurrentByOneFromLongPressCommand;->this$0:Lcom/hozon/widget/NumberPicker;

    invoke-static {v0}, Lcom/hozon/widget/NumberPicker;->access$1600(Lcom/hozon/widget/NumberPicker;)J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
