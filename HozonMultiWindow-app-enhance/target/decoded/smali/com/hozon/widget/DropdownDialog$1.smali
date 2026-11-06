.class Lcom/hozon/widget/DropdownDialog$1;
.super Ljava/lang/Object;
.source "DropdownDialog.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/DropdownDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/DropdownDialog;


# direct methods
.method constructor <init>(Lcom/hozon/widget/DropdownDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 149
    iput-object p1, p0, Lcom/hozon/widget/DropdownDialog$1;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msg"
        }
    .end annotation

    .line 152
    iget-object p1, p0, Lcom/hozon/widget/DropdownDialog$1;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog;->access$000(Lcom/hozon/widget/DropdownDialog;)Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0x66

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 153
    iget-object p1, p0, Lcom/hozon/widget/DropdownDialog$1;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-virtual {p1}, Lcom/hozon/widget/DropdownDialog;->dismiss()V

    const/4 p1, 0x1

    return p1
.end method
