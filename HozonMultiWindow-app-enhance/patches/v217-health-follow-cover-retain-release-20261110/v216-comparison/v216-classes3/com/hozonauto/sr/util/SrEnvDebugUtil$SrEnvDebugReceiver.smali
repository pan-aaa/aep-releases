.class public Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SrEnvDebugUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/SrEnvDebugUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SrEnvDebugReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/sr/util/SrEnvDebugUtil;


# direct methods
.method public constructor <init>(Lcom/hozonauto/sr/util/SrEnvDebugUtil;)V
    .registers 2

    .line 97
    iput-object p1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;->this$0:Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10

    .line 113
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SrEnvDebugReceiver--onReceive--intent: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SrEnvDebugReceiver"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1d

    return-void

    .line 117
    :cond_1d
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.hozonauto.sr.ACTION_HOZON_DEBUG_SR_ENV"

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_ac

    const-string p1, "env_log_enable"

    const/4 v1, 0x0

    .line 118
    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    const-string v3, "env_log_type"

    .line 119
    invoke-virtual {p2, v3, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    const-string v5, "env_log_filter"

    .line 120
    invoke-virtual {p2, v5, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    .line 122
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v6

    invoke-virtual {v6, p1, v2}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->putBoolean(Ljava/lang/String;Z)V

    .line 123
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->putBoolean(Ljava/lang/String;Z)V

    .line 124
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object p1

    invoke-virtual {p1, v5, p2}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->putBoolean(Ljava/lang/String;Z)V

    .line 126
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;->this$0:Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    invoke-static {p1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->access$200(Lcom/hozonauto/sr/util/SrEnvDebugUtil;)Z

    move-result p1

    if-eq v2, p1, :cond_5e

    .line 127
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;->this$0:Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    invoke-static {p1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->access$300(Lcom/hozonauto/sr/util/SrEnvDebugUtil;)V

    .line 129
    :cond_5e
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->setEnvLogEnable(Z)V

    .line 130
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->setEnvLogType(Z)V

    .line 131
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->setEnvLogFilter(Z)V

    .line 132
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;->this$0:Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    invoke-static {p1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->access$400(Lcom/hozonauto/sr/util/SrEnvDebugUtil;)Lcom/hozonauto/sr/util/SrEnvDebugUtil$OnReceiveListener;

    move-result-object p1

    if-eqz p1, :cond_84

    .line 133
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;->this$0:Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    invoke-static {p1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->access$400(Lcom/hozonauto/sr/util/SrEnvDebugUtil;)Lcom/hozonauto/sr/util/SrEnvDebugUtil$OnReceiveListener;

    move-result-object p1

    invoke-interface {p1, v2}, Lcom/hozonauto/sr/util/SrEnvDebugUtil$OnReceiveListener;->onReceive(Z)V

    :cond_84
    const/4 p1, 0x3

    new-array p1, p1, [Ljava/lang/Object;

    .line 135
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, p1, v1

    const/4 v1, 0x1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, p1, v1

    const/4 v1, 0x2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, p1, v1

    const-string p2, "onReceive EXTRA_DEBUG_TYPE_ENV_LOG_ENABLE envLogEnable: {?}, envLogType : {?} , envLogFilter:{?}"

    invoke-static {v0, p2, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v2, :cond_a5

    const-string p1, "SR\u65e5\u5fd7\u5f00\u5173\u5df2\u6253\u5f00"

    goto :goto_a7

    :cond_a5
    const-string p1, "SR\u65e5\u5fd7\u5f00\u5173\u5df2\u5173\u95ed"

    :goto_a7
    const/16 p2, 0x1b58

    .line 136
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/utils/MultiToastUtils;->showTextToast(Ljava/lang/String;I)V

    :cond_ac
    return-void
.end method
