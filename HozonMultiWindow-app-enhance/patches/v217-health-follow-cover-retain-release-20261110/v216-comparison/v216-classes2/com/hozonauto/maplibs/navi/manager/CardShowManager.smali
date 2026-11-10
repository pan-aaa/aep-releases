.class public Lcom/hozonauto/maplibs/navi/manager/CardShowManager;
.super Ljava/lang/Object;
.source "CardShowManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;,
        Lcom/hozonauto/maplibs/navi/manager/CardShowManager$TrafficLightRunnable;,
        Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;,
        Lcom/hozonauto/maplibs/navi/manager/CardShowManager$LazyHolder;
    }
.end annotation


# instance fields
.field private mCardShowListener:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;",
            ">;"
        }
    .end annotation
.end field

.field private mFaultCardShow:Z

.field private mFaultRunnable:Ljava/lang/Runnable;

.field private mIsExpandStatus:Z

.field private mIsInSrPage:Z

.field private mIsShowStatus:Z

.field private mIsSmallCard:Z

.field private mIsSrStatus:Z

.field private mIsTrafficLightNeedShow:Z

.field private mSRCardExpandRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;

.field private mTbtShow:Z

.field private mTrafficLightRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$TrafficLightRunnable;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mFaultCardShow:Z

    .line 21
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mCardShowListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 22
    iput-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsTrafficLightNeedShow:Z

    .line 62
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$CardShowManager$bTZyPhyShJENUWoBSNKj6XIf1_k;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$CardShowManager$bTZyPhyShJENUWoBSNKj6XIf1_k;-><init>(Lcom/hozonauto/maplibs/navi/manager/CardShowManager;)V

    iput-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mFaultRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/maplibs/navi/manager/CardShowManager;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .registers 1

    .line 17
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mCardShowListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/maplibs/navi/manager/CardShowManager;)Z
    .registers 1

    .line 17
    iget-boolean p0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsTrafficLightNeedShow:Z

    return p0
.end method

.method public static getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;
    .registers 1

    .line 35
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$LazyHolder;->access$000()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addListener(Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;)V
    .registers 4

    .line 74
    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mTbtShow:Z

    invoke-interface {p1, v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;->onTbtShow(Z)V

    .line 75
    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsExpandStatus:Z

    iget-boolean v1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsInSrPage:Z

    invoke-interface {p1, v0, v1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;->onSRCardExpandStatusChanged(ZZ)V

    .line 76
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mCardShowListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 77
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mCardShowListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_19
    return-void
.end method

.method public isNeedShowIconInStatusBarWhenExpand()Z
    .registers 2

    .line 203
    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsExpandStatus:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsInSrPage:Z

    if-nez v0, :cond_10

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public isSmallCard()Z
    .registers 2

    .line 147
    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsSmallCard:Z

    return v0
.end method

.method public isTbtShow()Z
    .registers 2

    .line 50
    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mTbtShow:Z

    return v0
.end method

.method public isTrafficLightNeedShow()Z
    .registers 2

    .line 131
    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsTrafficLightNeedShow:Z

    return v0
.end method

.method public ismIsExpandStatus()Z
    .registers 2

    .line 187
    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsExpandStatus:Z

    return v0
.end method

.method public synthetic lambda$new$0$CardShowManager()V
    .registers 4

    .line 63
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mCardShowListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;

    .line 64
    iget-boolean v2, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mFaultCardShow:Z

    invoke-interface {v1, v2}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;->onFaultShow(Z)V

    goto :goto_6

    :cond_18
    return-void
.end method

.method public removeListener(Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;)V
    .registers 3

    .line 82
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mCardShowListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public setSrStatus(Z)V
    .registers 3

    .line 139
    iput-boolean p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsSrStatus:Z

    .line 140
    iget-boolean p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsShowStatus:Z

    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsSmallCard:Z

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateTrafficLightNeedShow(ZZ)V

    return-void
.end method

.method public updateFaultCardShow(Z)V
    .registers 5

    .line 54
    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mFaultCardShow:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 57
    :cond_5
    iput-boolean p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mFaultCardShow:Z

    .line 58
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mFaultRunnable:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 59
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mFaultRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_13

    const-wide/16 v1, 0x0

    goto :goto_15

    :cond_13
    const-wide/16 v1, 0x12c

    :goto_15
    invoke-static {v0, v1, v2}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public updateSRCardExpandStatus(ZZ)V
    .registers 5

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSRCardExpandStatus:isExpand="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isSRCardShow\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CardShowManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    iput-boolean p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsExpandStatus:Z

    .line 154
    iput-boolean p2, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsInSrPage:Z

    .line 155
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mSRCardExpandRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;

    if-nez p1, :cond_2e

    .line 156
    new-instance p1, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;-><init>(Lcom/hozonauto/maplibs/navi/manager/CardShowManager;Lcom/hozonauto/maplibs/navi/manager/CardShowManager$1;)V

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mSRCardExpandRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;

    .line 158
    :cond_2e
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mSRCardExpandRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 159
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mSRCardExpandRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;

    iget-boolean p2, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsExpandStatus:Z

    invoke-virtual {p1, p2}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;->setExpandStatus(Z)V

    .line 160
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mSRCardExpandRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;

    iget-boolean p2, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsInSrPage:Z

    invoke-virtual {p1, p2}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;->setSrCardStatus(Z)V

    .line 161
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mSRCardExpandRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public updateTbtShow(Z)V
    .registers 4

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateTbtShow isShow = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CardShowManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mTbtShow:Z

    if-ne v0, p1, :cond_1b

    return-void

    .line 43
    :cond_1b
    iput-boolean p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mTbtShow:Z

    .line 44
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mCardShowListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;

    .line 45
    invoke-interface {v1, p1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;->onTbtShow(Z)V

    goto :goto_23

    :cond_33
    return-void
.end method

.method public updateTrafficLightNeedShow(ZZ)V
    .registers 6

    .line 97
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_10

    if-eqz p1, :cond_e

    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsSrStatus:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_11

    :cond_e
    const/4 v0, 0x0

    goto :goto_11

    :cond_10
    move v0, p1

    .line 98
    :goto_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateTrafficLightNeedShow:isShow="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mIsSrStatus="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsSrStatus:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " isSmallCard="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CardShowManager"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    iput-boolean p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsShowStatus:Z

    .line 100
    iget-boolean p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsTrafficLightNeedShow:Z

    if-ne p1, v0, :cond_44

    iget-boolean p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsSmallCard:Z

    if-ne p1, p2, :cond_44

    return-void

    .line 103
    :cond_44
    iput-boolean p2, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsSmallCard:Z

    .line 104
    iput-boolean v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsTrafficLightNeedShow:Z

    .line 105
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mTrafficLightRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$TrafficLightRunnable;

    if-nez p1, :cond_54

    .line 106
    new-instance p1, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$TrafficLightRunnable;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$TrafficLightRunnable;-><init>(Lcom/hozonauto/maplibs/navi/manager/CardShowManager;Lcom/hozonauto/maplibs/navi/manager/CardShowManager$1;)V

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mTrafficLightRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$TrafficLightRunnable;

    .line 108
    :cond_54
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mTrafficLightRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$TrafficLightRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 109
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mTrafficLightRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$TrafficLightRunnable;

    iget-boolean p2, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mIsSmallCard:Z

    invoke-virtual {p1, p2}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$TrafficLightRunnable;->setSrState(Z)V

    .line 110
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->mTrafficLightRunnable:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$TrafficLightRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method
