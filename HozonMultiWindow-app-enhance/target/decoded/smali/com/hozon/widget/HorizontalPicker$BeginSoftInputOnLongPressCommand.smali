.class Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;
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
    name = "BeginSoftInputOnLongPressCommand"
.end annotation


# instance fields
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

    .line 2412
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2416
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$BeginSoftInputOnLongPressCommand;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Lcom/hozon/widget/HorizontalPicker;->performLongClick()Z

    return-void
.end method
