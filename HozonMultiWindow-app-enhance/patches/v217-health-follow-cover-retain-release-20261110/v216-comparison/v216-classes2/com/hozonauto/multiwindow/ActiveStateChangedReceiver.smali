.class public Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ActiveStateChangedReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver$ActiveStateListener;
    }
.end annotation


# instance fields
.field private final listener:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver$ActiveStateListener;


# direct methods
.method public constructor <init>(Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver$ActiveStateListener;)V
    .registers 2

    .line 14
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;->listener:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver$ActiveStateListener;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    if-nez p2, :cond_3

    return-void

    .line 22
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 23
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onReceive action: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " listener: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;->listener:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver$ActiveStateListener;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "ActiveStateChangedRecei"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string p2, "com.hozonauto.account.tbox_active_flag_changed"

    .line 24
    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_36

    iget-object p1, p0, Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;->listener:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver$ActiveStateListener;

    if-eqz p1, :cond_36

    .line 25
    invoke-interface {p1}, Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver$ActiveStateListener;->activeStateListener()V

    :cond_36
    return-void
.end method
