.class final Lara/com/hwservice/HwServiceBase$HwBinderService;
.super Ljava/lang/Object;
.source "HwServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lara/com/hwservice/HwServiceBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "HwBinderService"
.end annotation


# instance fields
.field public mBinder:Landroid/os/IHwBinder;

.field public mInstanceName:Ljava/lang/String;

.field public mInterfaceName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lara/com/hwservice/HwServiceBase;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 251
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 249
    iput-object p1, p0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mBinder:Landroid/os/IHwBinder;

    .line 252
    iput-object p2, p0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    .line 253
    iput-object p3, p0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInstanceName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lara/com/hwservice/HwServiceBase;Ljava/lang/String;Ljava/lang/String;Landroid/os/IHwBinder;)V
    .locals 0

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 249
    iput-object p1, p0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mBinder:Landroid/os/IHwBinder;

    .line 257
    iput-object p2, p0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInterfaceName:Ljava/lang/String;

    .line 258
    iput-object p3, p0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mInstanceName:Ljava/lang/String;

    .line 259
    iput-object p4, p0, Lara/com/hwservice/HwServiceBase$HwBinderService;->mBinder:Landroid/os/IHwBinder;

    return-void
.end method
