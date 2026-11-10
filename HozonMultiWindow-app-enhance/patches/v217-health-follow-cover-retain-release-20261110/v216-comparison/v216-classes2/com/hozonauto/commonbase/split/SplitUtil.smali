.class public Lcom/hozonauto/commonbase/split/SplitUtil;
.super Ljava/lang/Object;
.source "SplitUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;,
        Lcom/hozonauto/commonbase/split/SplitUtil$ISplitListener;
    }
.end annotation


# static fields
.field private static mIsMapFullScreen:Z

.field private static mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/hozonauto/commonbase/split/SplitUtil$ISplitListener;",
            ">;"
        }
    .end annotation
.end field

.field private static mSRCarCardListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 20
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/hozonauto/commonbase/split/SplitUtil;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 21
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/hozonauto/commonbase/split/SplitUtil;->mSRCarCardListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method public static addSplitStateListener(Lcom/hozonauto/commonbase/split/SplitUtil$ISplitListener;)V
    .registers 2

    .line 39
    sget-object v0, Lcom/hozonauto/commonbase/split/SplitUtil;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 40
    sget-object v0, Lcom/hozonauto/commonbase/split/SplitUtil;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    return-void
.end method

.method public static addSrCarStateListener(Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;)V
    .registers 2

    .line 51
    sget-object v0, Lcom/hozonauto/commonbase/split/SplitUtil;->mSRCarCardListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 52
    sget-object v0, Lcom/hozonauto/commonbase/split/SplitUtil;->mSRCarCardListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    return-void
.end method

.method public static fetchMapFullScreenState()Z
    .registers 3

    .line 104
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const-string v1, "hozon.car.ihuscreen.split.state"

    const-string v2, "ON"

    invoke-static {v0, v1, v2}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isLauncherFullScreen splitValue:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FullScreenManager"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "SELF"

    .line 106
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    .line 107
    sput-boolean v0, Lcom/hozonauto/commonbase/split/SplitUtil;->mIsMapFullScreen:Z

    return v0
.end method

.method public static isMapFullScreen()Z
    .registers 1

    .line 94
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->fetchMapFullScreenState()Z

    move-result v0

    return v0
.end method

.method public static isSrBigCard()Z
    .registers 3

    .line 130
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "sizeSizeBig"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    return v1
.end method

.method public static isSrBigIndexCard()Z
    .registers 3

    .line 136
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "bigCardIndex"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    return v1
.end method

.method public static isSrCarCardStatus()Z
    .registers 6

    .line 147
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->isSrPrimaryShow()Z

    move-result v0

    .line 148
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v1

    const-string v2, "SplitUtil"

    if-eqz v1, :cond_21

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "this is ep32 srPrimaryShow:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    .line 152
    :cond_21
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->isSrBigCard()Z

    move-result v1

    .line 153
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->isSrBigIndexCard()Z

    move-result v3

    .line 154
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "srPrimaryShow"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " isBigCard"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, "  isBigCardIndex"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_57

    if-eqz v1, :cond_55

    if-eqz v1, :cond_57

    if-eqz v3, :cond_57

    :cond_55
    const/4 v0, 0x1

    goto :goto_58

    :cond_57
    const/4 v0, 0x0

    :goto_58
    return v0
.end method

.method public static isSrPrimaryShow()Z
    .registers 3

    .line 124
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "primaryShowing"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    return v1
.end method

.method private static notifyCharge(Z)V
    .registers 3

    .line 72
    sget-object v0, Lcom/hozonauto/commonbase/split/SplitUtil;->mSRCarCardListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;

    .line 73
    invoke-interface {v1, p0}, Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;->onSRCarCardShow(Z)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private static notifyCharge(ZLjava/lang/String;)V
    .registers 5

    .line 63
    sget-object v0, Lcom/hozonauto/commonbase/split/SplitUtil;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/split/SplitUtil$ISplitListener;

    .line 64
    invoke-interface {v1, p0, p1}, Lcom/hozonauto/commonbase/split/SplitUtil$ISplitListener;->onSplitChange(ZLjava/lang/String;)V

    const-string v2, "com.hozonauto.launcher"

    .line 65
    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 66
    sget-boolean v2, Lcom/hozonauto/commonbase/split/SplitUtil;->mIsMapFullScreen:Z

    invoke-interface {v1, v2}, Lcom/hozonauto/commonbase/split/SplitUtil$ISplitListener;->onMapFullScreen(Z)V

    goto :goto_6

    :cond_23
    return-void
.end method

.method public static removeSrCarStateListener(Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;)V
    .registers 2

    .line 57
    sget-object v0, Lcom/hozonauto/commonbase/split/SplitUtil;->mSRCarCardListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 58
    sget-object v0, Lcom/hozonauto/commonbase/split/SplitUtil;->mSRCarCardListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_d
    return-void
.end method

.method public static updateSplit(ZLjava/lang/String;Z)V
    .registers 3

    .line 30
    sput-boolean p2, Lcom/hozonauto/commonbase/split/SplitUtil;->mIsMapFullScreen:Z

    .line 31
    invoke-static {p0, p1}, Lcom/hozonauto/commonbase/split/SplitUtil;->notifyCharge(ZLjava/lang/String;)V

    return-void
.end method

.method public static updateSrShow()Z
    .registers 1

    .line 162
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->isSrCarCardStatus()Z

    move-result v0

    .line 163
    invoke-static {v0}, Lcom/hozonauto/commonbase/split/SplitUtil;->notifyCharge(Z)V

    return v0
.end method
