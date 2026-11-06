.class Lcom/hozon/widget/AlertDialog$1;
.super Landroid/database/ContentObserver;
.source "AlertDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/AlertDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/AlertDialog;


# direct methods
.method constructor <init>(Lcom/hozon/widget/AlertDialog;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "handler"
        }
    .end annotation

    .line 89
    iput-object p1, p0, Lcom/hozon/widget/AlertDialog$1;->this$0:Lcom/hozon/widget/AlertDialog;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selfChange"
        }
    .end annotation

    .line 93
    iget-object p1, p0, Lcom/hozon/widget/AlertDialog$1;->this$0:Lcom/hozon/widget/AlertDialog;

    invoke-static {p1}, Lcom/hozon/widget/AlertDialog;->access$100(Lcom/hozon/widget/AlertDialog;)Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "hz_switch_meter"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    invoke-static {p1, v0}, Lcom/hozon/widget/AlertDialog;->access$002(Lcom/hozon/widget/AlertDialog;I)I

    .line 94
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onChange:mMeterSwitch = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$1;->this$0:Lcom/hozon/widget/AlertDialog;

    invoke-static {v0}, Lcom/hozon/widget/AlertDialog;->access$000(Lcom/hozon/widget/AlertDialog;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AlertDialog--"

    invoke-static {v0, p1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-lt p1, v0, :cond_0

    .line 96
    iget-object p1, p0, Lcom/hozon/widget/AlertDialog$1;->this$0:Lcom/hozon/widget/AlertDialog;

    invoke-static {p1}, Lcom/hozon/widget/AlertDialog;->access$300(Lcom/hozon/widget/AlertDialog;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$1;->this$0:Lcom/hozon/widget/AlertDialog;

    invoke-static {v0}, Lcom/hozon/widget/AlertDialog;->access$200(Lcom/hozon/widget/AlertDialog;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 97
    iget-object p1, p0, Lcom/hozon/widget/AlertDialog$1;->this$0:Lcom/hozon/widget/AlertDialog;

    invoke-static {p1}, Lcom/hozon/widget/AlertDialog;->access$300(Lcom/hozon/widget/AlertDialog;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$1;->this$0:Lcom/hozon/widget/AlertDialog;

    invoke-static {v0}, Lcom/hozon/widget/AlertDialog;->access$200(Lcom/hozon/widget/AlertDialog;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 100
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/AlertDialog$1;->this$0:Lcom/hozon/widget/AlertDialog;

    invoke-static {p1}, Lcom/hozon/widget/AlertDialog;->access$300(Lcom/hozon/widget/AlertDialog;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$1;->this$0:Lcom/hozon/widget/AlertDialog;

    invoke-static {v0}, Lcom/hozon/widget/AlertDialog;->access$200(Lcom/hozon/widget/AlertDialog;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
