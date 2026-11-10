.class public Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;
.super Landroid/widget/TextView;
.source "DrivingModeImageView.java"

# interfaces
.implements Lcom/hozonauto/libs/carmanager/CarServiceListener;
.implements Landroidx/lifecycle/LifecycleObserver;


# instance fields
.field driveMode:I

.field pedalOn:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 39
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 27
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->driveMode:I

    .line 28
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->pedalOn:I

    .line 40
    invoke-static {}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->getInstance()Lcom/hozonauto/commonbase/utils/FontScaleManager;

    move-result-object p1

    new-instance p2, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView$1;

    invoke-direct {p2, p0}, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;)V

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->addFontScaleChangedListener(Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->setDriveMode()V

    return-void
.end method

.method private addListener()V
    .registers 3
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_CREATE:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 55
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_54

    .line 56
    :cond_c
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarServiceHelper()Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->fetchDriveMode()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->driveMode:I

    .line 57
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarServiceHelper()Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->fetchPedalOn()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->pedalOn:I

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DrivingModeImageView addListener,fetchPedalOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->pedalOn:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " fetchDriveMode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->driveMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->setDriveMode()V

    .line 61
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    :cond_54
    return-void
.end method

.method private removeListener()V
    .registers 3
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 67
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_c
    const-string v0, "zzy"

    const-string v1, "DrivingModeImageView removeListener"

    .line 68
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->removeListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    :cond_1a
    return-void
.end method

.method private setDriveMode()V
    .registers 6

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setDriveMode,pedalOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->pedalOn:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",driveMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->driveMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->pedalOn:I

    const v1, 0x7f0f0151

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v2, :cond_3e

    .line 110
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 112
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 115
    :cond_3e
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->driveMode:I

    const v4, 0x7f0f0152

    if-eq v0, v2, :cond_a0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_8a

    const/4 v2, 0x3

    if-eq v0, v2, :cond_74

    const/4 v2, 0x5

    if-eq v0, v2, :cond_61

    .line 138
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 139
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b2

    .line 132
    :cond_61
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 134
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b2

    .line 127
    :cond_74
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 129
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0f0150

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b2

    .line 122
    :cond_8a
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 124
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0f0153

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b2

    .line 117
    :cond_a0
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 119
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_b2
    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .registers 5

    .line 80
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const v1, 0x2140062a

    const-string v2, "zzy"

    if-eq v0, v1, :cond_3c

    const v1, 0x21400637

    if-eq v0, v1, :cond_11

    goto :goto_66

    .line 94
    :cond_11
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->pedalOn:I

    .line 95
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "DrivingModeImageView HZ_ONE_PEDAL_ON: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->pedalOn:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView$3;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView$3;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;)V

    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    goto :goto_66

    .line 84
    :cond_3c
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->driveMode:I

    .line 85
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "DrivingModeImageView HZ_DRIVE_MODE_SET: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;->driveMode:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView$2;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView$2;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;)V

    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    :goto_66
    return-void
.end method

.method public onConnectSuccess()V
    .registers 1

    return-void
.end method

.method public onDisconnect()V
    .registers 1

    return-void
.end method

.method public onErrorEvent(II)V
    .registers 3

    return-void
.end method
