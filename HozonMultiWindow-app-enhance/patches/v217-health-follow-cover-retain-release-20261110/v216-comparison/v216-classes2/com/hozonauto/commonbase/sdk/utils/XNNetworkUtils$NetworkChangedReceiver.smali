.class public final Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "XNNetworkUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NetworkChangedReceiver"
.end annotation


# instance fields
.field private mListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$OnNetworkStatusChangedListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 277
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 303
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkChangedReceiver;->mListeners:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingPermission"
        }
    .end annotation

    .line 333
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v0, "XNNetworkUtils"

    if-eqz p1, :cond_60

    .line 335
    invoke-static {}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->getNetworkType()Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    move-result-object p1

    .line 336
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "XNNetWorkUtils networkType:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    invoke-static {}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$200()Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    move-result-object p2

    if-ne p2, p1, :cond_2d

    return-void

    .line 341
    :cond_2d
    invoke-static {p1}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$202(Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;)Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    .line 342
    sget-object p2, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_NO:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    if-ne p1, p2, :cond_4a

    .line 343
    iget-object p1, p0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkChangedReceiver;->mListeners:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_f2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$OnNetworkStatusChangedListener;

    .line 344
    invoke-interface {p2}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$OnNetworkStatusChangedListener;->onDisconnected()V

    goto :goto_3a

    .line 347
    :cond_4a
    iget-object p2, p0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkChangedReceiver;->mListeners:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_50
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$OnNetworkStatusChangedListener;

    .line 348
    invoke-interface {v0, p1}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$OnNetworkStatusChangedListener;->onConnected(Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;)V

    goto :goto_50

    .line 351
    :cond_60
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.hozon.tboxservice.ACTION_RESPONSE_QUERY_NETWORK_STATUS"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f2

    const-string p1, "bundle"

    .line 352
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_75

    return-void

    :cond_75
    const-string p2, "signal_type"

    .line 356
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    .line 357
    invoke-static {}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$300()I

    move-result v1

    const/4 v2, 0x4

    if-ge v1, v2, :cond_89

    if-lt p2, v2, :cond_89

    const-string v1, "tbox signal strong"

    .line 358
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 360
    :cond_89
    invoke-static {p2}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$302(I)I

    const-string p2, "signal_power"

    .line 362
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$402(I)I

    .line 364
    invoke-static {}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$300()I

    move-result p1

    const/4 p2, 0x0

    const/4 v1, 0x1

    if-le p1, v2, :cond_9f

    :goto_9d
    move p2, v1

    goto :goto_ad

    .line 367
    :cond_9f
    invoke-static {}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$300()I

    move-result p1

    if-ne p1, v2, :cond_ad

    .line 369
    invoke-static {}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$400()I

    move-result p1

    const/4 v2, 0x2

    if-le p1, v2, :cond_ad

    goto :goto_9d

    .line 373
    :cond_ad
    :goto_ad
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "signalType = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$300()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  ,signalPower = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$400()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",strong:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",sNetworkStrong:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$500()Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    invoke-static {}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$500()Z

    move-result p1

    if-eqz p1, :cond_ef

    .line 376
    invoke-static {p2}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$502(Z)Z

    return-void

    .line 379
    :cond_ef
    invoke-static {p2}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->access$502(Z)Z

    :cond_f2
    return-void
.end method
