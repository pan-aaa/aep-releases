.class Lcom/hozonauto/widget/SwitchButton$3;
.super Ljava/lang/Object;
.source "SwitchButton.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/SwitchButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/SwitchButton;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/SwitchButton;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 1244
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton$3;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1247
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$3;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$100(Lcom/hozonauto/widget/SwitchButton;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 1248
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$3;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$200(Lcom/hozonauto/widget/SwitchButton;)V

    :cond_d
    return-void
.end method
