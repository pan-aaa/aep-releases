.class Lcom/hozonauto/adas/view/AdasView$2;
.super Landroid/database/ContentObserver;
.source "AdasView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasView;Landroid/os/Handler;)V
    .registers 3

    .line 114
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasView$2;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 5
    .param p2    # Landroid/net/Uri;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 118
    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 119
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "muitiWindowSrSize"

    invoke-static {p1, p2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 120
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onChangeSrSize multiWindowSrSize="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", tName="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "Intelli_AdasView"

    invoke-static {v0, p2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3e

    return-void

    :cond_3e
    const-string p2, "1"

    .line 122
    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_58

    const/4 p2, 0x0

    const/4 v0, 0x1

    .line 123
    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 124
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 125
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView$2;->this$0:Lcom/hozonauto/adas/view/AdasView;

    if-ne v0, p1, :cond_55

    move p2, v0

    :cond_55
    invoke-static {v1, p2}, Lcom/hozonauto/adas/view/AdasView;->access$202(Lcom/hozonauto/adas/view/AdasView;Z)Z

    .line 127
    :cond_58
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasView$2;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasView;->access$300(Lcom/hozonauto/adas/view/AdasView;)V

    .line 128
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasView$2;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasView;->access$400(Lcom/hozonauto/adas/view/AdasView;)V

    return-void
.end method
