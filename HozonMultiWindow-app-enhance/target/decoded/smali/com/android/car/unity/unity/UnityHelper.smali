.class public Lcom/android/car/unity/unity/UnityHelper;
.super Ljava/lang/Object;
.source "UnityHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/car/unity/unity/UnityHelper$UnityHelperHolder;
    }
.end annotation


# static fields
.field public static TAG:Ljava/lang/String; = "MultiUnityHelper"

.field public static final TYPE_SOURCE_SR:Ljava/lang/String; = "SR"

.field public static final TYPE_SOURCE_VEHICLESETTING:Ljava/lang/String; = "VehicleSetting"

.field private static msgChangeListener:Lcom/android/car/unity/callback/UnityMsgChangeListener;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/car/unity/unity/UnityHelper$1;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/android/car/unity/unity/UnityHelper;-><init>()V

    return-void
.end method

.method static synthetic access$200()Lcom/android/car/unity/callback/UnityMsgChangeListener;
    .locals 1

    .line 12
    sget-object v0, Lcom/android/car/unity/unity/UnityHelper;->msgChangeListener:Lcom/android/car/unity/callback/UnityMsgChangeListener;

    return-object v0
.end method

.method public static getInstance()Lcom/android/car/unity/unity/UnityHelper;
    .locals 1

    .line 23
    invoke-static {}, Lcom/android/car/unity/unity/UnityHelper$UnityHelperHolder;->access$000()Lcom/android/car/unity/unity/UnityHelper;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public init()V
    .locals 1

    .line 31
    new-instance v0, Lcom/android/car/unity/unity/UnityHelper$1;

    invoke-direct {v0, p0}, Lcom/android/car/unity/unity/UnityHelper$1;-><init>(Lcom/android/car/unity/unity/UnityHelper;)V

    invoke-static {v0}, Lcom/hozonauto/unitymessage/UnityToAndroid;->BindListener(Lcom/hozonauto/unitymessage/UnityMessageListener;)V

    return-void
.end method

.method public setUnityMsgChangeListener(Lcom/android/car/unity/callback/UnityMsgChangeListener;)V
    .locals 0

    .line 48
    sput-object p1, Lcom/android/car/unity/unity/UnityHelper;->msgChangeListener:Lcom/android/car/unity/callback/UnityMsgChangeListener;

    return-void
.end method
