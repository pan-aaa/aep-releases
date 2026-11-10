.class final Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MediaStatusManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BindServerBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;


# direct methods
.method private constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;)V
    .locals 0

    .line 154
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    return-void
.end method

.method static synthetic lambda$onReceive$0()V
    .locals 2

    .line 195
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mediaInfoChanged(I)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 157
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "of.mediaserver.hz.ACTION_MEDIA_SERVER_START"

    .line 158
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "MediaStatusManager"

    if-eqz v0, :cond_3

    const-string p1, "onReceive action=of.mediaserver.hz.ACTION_MEDIA_SERVER_START"

    .line 159
    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$300(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 161
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    goto :goto_0

    .line 162
    :cond_0
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$500(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 163
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$600(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    .line 164
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    .line 167
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$700(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 168
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$800(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    goto/16 :goto_2

    .line 169
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$900(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 170
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1000(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    .line 171
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$800(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    goto/16 :goto_2

    :cond_3
    const-string v0, "of.mediaserver.hz.uDisk.state"

    .line 173
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const-string p1, "state"

    .line 174
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 175
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onReceive action=of.mediaserver.hz.uDisk.state, state="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_4

    return-void

    .line 179
    :cond_4
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1100(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I

    move-result p2

    const-string v0, "disconnected"

    .line 180
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0xe

    if-eqz v0, :cond_5

    .line 181
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/16 v0, 0xa

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1102(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    .line 182
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 184
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->reset()V

    goto :goto_1

    :cond_5
    const-string v0, "connected"

    .line 186
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 187
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/16 v0, 0xc

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1102(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    goto :goto_1

    :cond_6
    const-string v0, "scanning_end_no_data"

    .line 188
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 189
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/16 v0, 0xd

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1102(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    goto :goto_1

    :cond_7
    const-string v0, "scanning_end"

    .line 190
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 191
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1102(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    .line 194
    :cond_8
    :goto_1
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1100(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I

    move-result p1

    if-eq p1, p2, :cond_9

    .line 195
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$BindServerBroadcastReceiver$lFzzaWNSBrJAjZZ6KGeybFYG4uY;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$BindServerBroadcastReceiver$lFzzaWNSBrJAjZZ6KGeybFYG4uY;

    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    .line 197
    :cond_9
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1100(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I

    move-result p1

    if-ne p1, v1, :cond_a

    .line 198
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1200(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    :cond_a
    :goto_2
    return-void
.end method
