.method protected constructor <init>(Landroid/os/Parcel;)V
    .registers 3
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x1d
    .end annotation

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 75
    const-class v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->envData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    .line 76
    const-class v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;

    .line 77
    const-class v0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->slotData:Lcom/hozonauto/sr/unity/data/AndroidSlotData;

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->carNumber:Ljava/lang/String;

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->viewState:Ljava/lang/String;

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->activityState:Ljava/lang/String;

    .line 81
    const-class v0, Lcom/hozonauto/sr/unity/data/DayMode;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/sr/unity/data/DayMode;

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->dayMode:Lcom/hozonauto/sr/unity/data/DayMode;

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->touchEnableState:Ljava/lang/String;

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->cardMode:Ljava/lang/String;

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->themeType:Ljava/lang/String;

    .line 85
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/CarMapData;->tbtStatus:Ljava/lang/String;

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/bridge/bean/CarMapData;->isEnvLogEnable:Ljava/lang/String;

    return-void
.end method
