.class public final Landroid/car/Car;
.super Ljava/lang/Object;
.source "Car.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/Car$FeaturerRequestEnum;,
        Landroid/car/Car$StateTypeEnum;,
        Landroid/car/Car$CarServiceLifecycleListener;,
        Landroid/car/Car$ConnectionType;
    }
.end annotation


# static fields
.field public static final APP_FOCUS_SERVICE:Ljava/lang/String; = "app_focus"

.field public static final AUDIO_SERVICE:Ljava/lang/String; = "audio"

.field public static final BLUETOOTH_SERVICE:Ljava/lang/String; = "car_bluetooth"

.field public static final CABIN_SERVICE:Ljava/lang/String; = "cabin"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CAR_BUGREPORT_SERVICE:Ljava/lang/String; = "car_bugreport"

.field public static final CAR_CATEGORY_NAVIGATION:Ljava/lang/String; = "android.car.cluster.NAVIGATION"

.field public static final CAR_CONFIGURATION_SERVICE:Ljava/lang/String; = "configuration"

.field public static final CAR_DRIVING_STATE_SERVICE:Ljava/lang/String; = "drivingstate"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_EXTRA_BROWSE_SERVICE_FOR_SESSION:Ljava/lang/String; = "android.media.session.BROWSE_SERVICE"

.field public static final CAR_EXTRA_CLUSTER_ACTIVITY_STATE:Ljava/lang/String; = "android.car.cluster.ClusterActivityState"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_EXTRA_MEDIA_COMPONENT:Ljava/lang/String; = "android.car.intent.extra.MEDIA_COMPONENT"

.field public static final CAR_EXTRA_MEDIA_PACKAGE:Ljava/lang/String; = "android.car.intent.extra.MEDIA_PACKAGE"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CAR_INPUT_SERVICE:Ljava/lang/String; = "android.car.input"

.field public static final CAR_INSTRUMENT_CLUSTER_SERVICE:Ljava/lang/String; = "cluster_service"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CAR_INTENT_ACTION_MEDIA_TEMPLATE:Ljava/lang/String; = "android.car.intent.action.MEDIA_TEMPLATE"

.field public static final CAR_MEDIA_SERVICE:Ljava/lang/String; = "car_media"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_NAVIGATION_SERVICE:Ljava/lang/String; = "car_navigation_service"

.field public static final CAR_OCCUPANT_ZONE_SERVICE:Ljava/lang/String; = "car_occupant_zone_service"

.field private static final CAR_SERVICE_BINDER_POLLING_INTERVAL_MS:J = 0x32L

.field private static final CAR_SERVICE_BINDER_POLLING_MAX_RETRY:J = 0x64L

.field public static final CAR_SERVICE_BINDER_SERVICE_NAME:Ljava/lang/String; = "car_service"

.field private static final CAR_SERVICE_BIND_MAX_RETRY:J = 0x14L

.field private static final CAR_SERVICE_BIND_RETRY_INTERVAL_MS:J = 0x1f4L

.field private static final CAR_SERVICE_CLASS:Ljava/lang/String; = "com.android.car.CarService"

.field public static final CAR_SERVICE_INTERFACE_NAME:Ljava/lang/String; = "android.car.ICar"

.field private static final CAR_SERVICE_PACKAGE:Ljava/lang/String; = "com.android.car"

.field public static final CAR_TRUST_AGENT_ENROLLMENT_SERVICE:Ljava/lang/String; = "trust_enroll"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_USER_SERVICE:Ljava/lang/String; = "car_user_service"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_UX_RESTRICTION_SERVICE:Ljava/lang/String; = "uxrestriction"

.field public static final CAR_WAIT_TIMEOUT_DO_NOT_WAIT:J = 0x0L

.field public static final CAR_WAIT_TIMEOUT_WAIT_FOREVER:J = -0x1L

.field public static final CAR_WATCHDOG_SERVICE:Ljava/lang/String; = "car_watchdog"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CONNECTION_TYPE_EMBEDDED:I = 0x5

.field private static final DBG:Z = false

.field public static final DIAGNOSTIC_SERVICE:Ljava/lang/String; = "diagnostic"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final FEATURE_REQUEST_ALREADY_IN_THE_STATE:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final FEATURE_REQUEST_MANDATORY:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final FEATURE_REQUEST_NOT_EXISTING:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final FEATURE_REQUEST_SUCCESS:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final HVAC_SERVICE:Ljava/lang/String; = "hvac"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final INFO_SERVICE:Ljava/lang/String; = "info"

.field public static final META_DATA_DISTRACTION_OPTIMIZED:Ljava/lang/String; = "distractionOptimized"
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "IntentName"
        }
    .end annotation
.end field

.field public static final META_DATA_REQUIRES_CAR_FEATURE:Ljava/lang/String; = "requires-car-feature"
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "IntentName"
        }
    .end annotation
.end field

.field public static final OCCUPANT_AWARENESS_SERVICE:Ljava/lang/String; = "occupant_awareness"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PACKAGE_SERVICE:Ljava/lang/String; = "package"

.field public static final PERMISSION_ADJUST_RANGE_REMAINING:Ljava/lang/String; = "android.car.permission.ADJUST_RANGE_REMAINING"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_BIND_VMS_CLIENT:Ljava/lang/String; = "android.car.permission.BIND_VMS_CLIENT"

.field public static final PERMISSION_CAR_CONTROL_AUDIO_SETTINGS:Ljava/lang/String; = "android.car.permission.CAR_CONTROL_AUDIO_SETTINGS"

.field public static final PERMISSION_CAR_CONTROL_AUDIO_VOLUME:Ljava/lang/String; = "android.car.permission.CAR_CONTROL_AUDIO_VOLUME"

.field public static final PERMISSION_CAR_DIAGNOSTIC_CLEAR:Ljava/lang/String; = "android.car.permission.CLEAR_CAR_DIAGNOSTICS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_DIAGNOSTIC_READ_ALL:Ljava/lang/String; = "android.car.permission.CAR_DIAGNOSTICS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_DISPLAY_IN_CLUSTER:Ljava/lang/String; = "android.car.permission.CAR_DISPLAY_IN_CLUSTER"

.field public static final PERMISSION_CAR_DRIVING_STATE:Ljava/lang/String; = "android.car.permission.CAR_DRIVING_STATE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_DYNAMICS_STATE:Ljava/lang/String; = "android.car.permission.CAR_DYNAMICS_STATE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_ENGINE_DETAILED:Ljava/lang/String; = "android.car.permission.CAR_ENGINE_DETAILED"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_ENROLL_TRUST:Ljava/lang/String; = "android.car.permission.CAR_ENROLL_TRUST"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_INFO:Ljava/lang/String; = "android.car.permission.CAR_INFO"

.field public static final PERMISSION_CAR_INSTRUMENT_CLUSTER_CONTROL:Ljava/lang/String; = "android.car.permission.CAR_INSTRUMENT_CLUSTER_CONTROL"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_NAVIGATION_MANAGER:Ljava/lang/String; = "android.car.permission.CAR_NAVIGATION_MANAGER"

.field public static final PERMISSION_CAR_POWER:Ljava/lang/String; = "android.car.permission.CAR_POWER"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_PROJECTION:Ljava/lang/String; = "android.car.permission.CAR_PROJECTION"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_PROJECTION_STATUS:Ljava/lang/String; = "android.car.permission.ACCESS_CAR_PROJECTION_STATUS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_TEST_SERVICE:Ljava/lang/String; = "android.car.permission.CAR_TEST_SERVICE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_UX_RESTRICTIONS_CONFIGURATION:Ljava/lang/String; = "android.car.permission.CAR_UX_RESTRICTIONS_CONFIGURATION"

.field public static final PERMISSION_CONTROL_APP_BLOCKING:Ljava/lang/String; = "android.car.permission.CONTROL_APP_BLOCKING"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_CLIMATE:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_CLIMATE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_DOORS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_DOORS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_FEATURES:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_FEATURES"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_MIRRORS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_MIRRORS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_OCCUPANT_AWARENESS_SYSTEM:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_OCCUPANT_AWARENESS_SYSTEM"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_SEATS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_SEATS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_WINDOWS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_WINDOWS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_DISPLAY_UNITS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_DISPLAY_UNITS"

.field public static final PERMISSION_CONTROL_ENERGY_PORTS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_ENERGY_PORTS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_EXTERIOR_LIGHTS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_EXTERIOR_LIGHTS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_INTERIOR_LIGHTS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_INTERIOR_LIGHTS"

.field public static final PERMISSION_ENERGY:Ljava/lang/String; = "android.car.permission.CAR_ENERGY"

.field public static final PERMISSION_ENERGY_PORTS:Ljava/lang/String; = "android.car.permission.CAR_ENERGY_PORTS"

.field public static final PERMISSION_EXTERIOR_ENVIRONMENT:Ljava/lang/String; = "android.car.permission.CAR_EXTERIOR_ENVIRONMENT"

.field public static final PERMISSION_EXTERIOR_LIGHTS:Ljava/lang/String; = "android.car.permission.CAR_EXTERIOR_LIGHTS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_IDENTIFICATION:Ljava/lang/String; = "android.car.permission.CAR_IDENTIFICATION"

.field public static final PERMISSION_MILEAGE:Ljava/lang/String; = "android.car.permission.CAR_MILEAGE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_MOCK_VEHICLE_HAL:Ljava/lang/String; = "android.car.permission.CAR_MOCK_VEHICLE_HAL"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PERMISSION_POWERTRAIN:Ljava/lang/String; = "android.car.permission.CAR_POWERTRAIN"

.field public static final PERMISSION_READ_CAR_OCCUPANT_AWARENESS_STATE:Ljava/lang/String; = "android.car.permission.READ_CAR_OCCUPANT_AWARENESS_STATE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_READ_CAR_VENDOR_PERMISSION_INFO:Ljava/lang/String; = "android.car.permission.READ_CAR_VENDOR_PERMISSION_INFO"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_READ_DISPLAY_UNITS:Ljava/lang/String; = "android.car.permission.READ_CAR_DISPLAY_UNITS"

.field public static final PERMISSION_READ_INTERIOR_LIGHTS:Ljava/lang/String; = "android.car.permission.READ_CAR_INTERIOR_LIGHTS"

.field public static final PERMISSION_READ_STEERING_STATE:Ljava/lang/String; = "android.car.permission.READ_CAR_STEERING"

.field public static final PERMISSION_RECEIVE_CAR_AUDIO_DUCKING_EVENTS:Ljava/lang/String; = "android.car.permission.RECEIVE_CAR_AUDIO_DUCKING_EVENTS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_SPEED:Ljava/lang/String; = "android.car.permission.CAR_SPEED"

.field public static final PERMISSION_STORAGE_MONITORING:Ljava/lang/String; = "android.car.permission.STORAGE_MONITORING"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_TIRES:Ljava/lang/String; = "android.car.permission.CAR_TIRES"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_USE_CAR_WATCHDOG:Ljava/lang/String; = "android.car.permission.USE_CAR_WATCHDOG"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_VENDOR_EXTENSION:Ljava/lang/String; = "android.car.permission.CAR_VENDOR_EXTENSION"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_VMS_PUBLISHER:Ljava/lang/String; = "android.car.permission.VMS_PUBLISHER"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_VMS_SUBSCRIBER:Ljava/lang/String; = "android.car.permission.VMS_SUBSCRIBER"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PLAYER_SERVICE:Ljava/lang/String; = "player"

.field public static final POWER_SERVICE:Ljava/lang/String; = "power"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PROJECTION_SERVICE:Ljava/lang/String; = "projection"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PROPERTY_SERVICE:Ljava/lang/String; = "property"

.field public static final SENSOR_SERVICE:Ljava/lang/String; = "sensor"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final STATE_CONNECTED:I = 0x2

.field private static final STATE_CONNECTING:I = 0x1

.field private static final STATE_DISCONNECTED:I = 0x0

.field public static final STORAGE_MONITORING_SERVICE:Ljava/lang/String; = "storage_monitoring"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final TEST_SERVICE:Ljava/lang/String; = "car-service-test"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final VEHICLE_MAP_SERVICE:Ljava/lang/String; = "vehicle_map_service"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final VENDOR_EXTENSION_SERVICE:Ljava/lang/String; = "vendor_extension"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final VMS_SUBSCRIBER_SERVICE:Ljava/lang/String; = "vehicle_map_subscriber_service"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private mConnectionRetryCount:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

.field private final mConnectionRetryRunnable:Ljava/lang/Runnable;

.field private mConnectionState:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mConstructionStack:Ljava/lang/Exception;

.field private final mContext:Landroid/content/Context;

.field private final mEventHandler:Landroid/os/Handler;

.field private final mFeatures:Landroid/car/CarFeatures;

.field private final mLock:Ljava/lang/Object;

.field private final mMainThreadEventHandler:Landroid/os/Handler;

.field private mService:Landroid/car/ICar;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private mServiceBound:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mServiceConnectionListener:Landroid/content/ServiceConnection;

.field private final mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

.field private final mServiceMap:Ljava/util/HashMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/car/CarManagerBase;",
            ">;"
        }
    .end annotation
.end field

.field private final mStatusChangeCallback:Landroid/car/Car$CarServiceLifecycleListener;


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroid/car/ICar;Landroid/content/ServiceConnection;Landroid/car/Car$CarServiceLifecycleListener;Landroid/os/Handler;)V
    .locals 1

    .line 1276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 903
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    .line 916
    new-instance v0, Landroid/car/Car$1;

    invoke-direct {v0, p0}, Landroid/car/Car$1;-><init>(Landroid/car/Car;)V

    iput-object v0, p0, Landroid/car/Car;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    .line 923
    new-instance v0, Landroid/car/Car$2;

    invoke-direct {v0, p0}, Landroid/car/Car$2;-><init>(Landroid/car/Car;)V

    iput-object v0, p0, Landroid/car/Car;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    .line 931
    new-instance v0, Landroid/car/Car$3;

    invoke-direct {v0, p0}, Landroid/car/Car$3;-><init>(Landroid/car/Car;)V

    iput-object v0, p0, Landroid/car/Car;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    .line 984
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/car/Car;->mServiceMap:Ljava/util/HashMap;

    .line 992
    new-instance v0, Landroid/car/CarFeatures;

    invoke-direct {v0}, Landroid/car/CarFeatures;-><init>()V

    iput-object v0, p0, Landroid/car/Car;->mFeatures:Landroid/car/CarFeatures;

    .line 1277
    iput-object p1, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    .line 1278
    invoke-static {p5}, Landroid/car/Car;->determineEventHandler(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    .line 1279
    invoke-static {p1}, Landroid/car/Car;->determineMainThreadEventHandler(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Landroid/car/Car;->mMainThreadEventHandler:Landroid/os/Handler;

    .line 1281
    iput-object p2, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-eqz p2, :cond_0

    const/4 p1, 0x2

    .line 1283
    iput p1, p0, Landroid/car/Car;->mConnectionState:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1285
    iput p1, p0, Landroid/car/Car;->mConnectionState:I

    .line 1287
    :goto_0
    iput-object p3, p0, Landroid/car/Car;->mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

    .line 1288
    iput-object p4, p0, Landroid/car/Car;->mStatusChangeCallback:Landroid/car/Car$CarServiceLifecycleListener;

    if-nez p3, :cond_1

    if-nez p4, :cond_1

    .line 1292
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    iput-object p1, p0, Landroid/car/Car;->mConstructionStack:Ljava/lang/Exception;

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 1294
    iput-object p1, p0, Landroid/car/Car;->mConstructionStack:Ljava/lang/Exception;

    :goto_1
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/car/ICar;Landroid/os/Handler;)V
    .locals 6

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    .line 1303
    invoke-direct/range {v0 .. v5}, Landroid/car/Car;-><init>(Landroid/content/Context;Landroid/car/ICar;Landroid/content/ServiceConnection;Landroid/car/Car$CarServiceLifecycleListener;Landroid/os/Handler;)V

    return-void
.end method

.method static synthetic access$000(Landroid/car/Car;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Landroid/car/Car;->startCarService()V

    return-void
.end method

.method static synthetic access$100(Landroid/car/Car;)Landroid/content/ServiceConnection;
    .locals 0

    .line 97
    iget-object p0, p0, Landroid/car/Car;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method static synthetic access$200(Landroid/car/Car;)Ljava/lang/Object;
    .locals 0

    .line 97
    iget-object p0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$300(Landroid/car/Car;)Landroid/car/ICar;
    .locals 0

    .line 97
    iget-object p0, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    return-object p0
.end method

.method static synthetic access$302(Landroid/car/Car;Landroid/car/ICar;)Landroid/car/ICar;
    .locals 0

    .line 97
    iput-object p1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    return-object p1
.end method

.method static synthetic access$400(Landroid/car/Car;)I
    .locals 0

    .line 97
    iget p0, p0, Landroid/car/Car;->mConnectionState:I

    return p0
.end method

.method static synthetic access$402(Landroid/car/Car;I)I
    .locals 0

    .line 97
    iput p1, p0, Landroid/car/Car;->mConnectionState:I

    return p1
.end method

.method static synthetic access$500(Landroid/car/Car;)Landroid/car/Car$CarServiceLifecycleListener;
    .locals 0

    .line 97
    iget-object p0, p0, Landroid/car/Car;->mStatusChangeCallback:Landroid/car/Car$CarServiceLifecycleListener;

    return-object p0
.end method

.method static synthetic access$600(Landroid/car/Car;)Landroid/content/ServiceConnection;
    .locals 0

    .line 97
    iget-object p0, p0, Landroid/car/Car;->mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method static synthetic access$700(Landroid/car/Car;)Landroid/car/CarFeatures;
    .locals 0

    .line 97
    iget-object p0, p0, Landroid/car/Car;->mFeatures:Landroid/car/CarFeatures;

    return-object p0
.end method

.method static synthetic access$800(Landroid/car/Car;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Landroid/car/Car;->handleCarDisconnectLocked()V

    return-void
.end method

.method static synthetic access$900(Landroid/car/Car;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Landroid/car/Car;->finishClient()V

    return-void
.end method

.method private static assertNonNullContext(Landroid/content/Context;)V
    .locals 1

    .line 1255
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1256
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/content/ContextWrapper;

    .line 1257
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 1258
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "ContextWrapper with null base passed as Context, forgot to set base Context?"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method private constructCarManager(Ljava/lang/String;Landroid/os/IBinder;)Landroid/car/CarManagerBase;
    .locals 6

    .line 1791
    :try_start_0
    iget-object v0, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 1792
    invoke-virtual {v0, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Class;

    .line 1793
    const-class v3, Landroid/car/Car;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Landroid/os/IBinder;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v4

    aput-object p2, v1, v5

    .line 1794
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/car/CarManagerBase;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p2

    goto :goto_0

    :catch_1
    move-exception p2

    goto :goto_0

    :catch_2
    move-exception p2

    goto :goto_0

    :catch_3
    move-exception p2

    goto :goto_0

    :catch_4
    move-exception p2

    .line 1798
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot construct CarManager, class:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAR.L"

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method public static createCar(Landroid/content/Context;)Landroid/car/Car;
    .locals 1

    const/4 v0, 0x0

    .line 1056
    invoke-static {p0, v0}, Landroid/car/Car;->createCar(Landroid/content/Context;Landroid/os/Handler;)Landroid/car/Car;

    move-result-object p0

    return-object p0
.end method

.method public static createCar(Landroid/content/Context;Landroid/content/ServiceConnection;)Landroid/car/Car;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 1041
    invoke-static {p0, p1, v0}, Landroid/car/Car;->createCar(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)Landroid/car/Car;

    move-result-object p0

    return-object p0
.end method

.method public static createCar(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)Landroid/car/Car;
    .locals 8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1014
    invoke-static {p0}, Landroid/car/Car;->assertNonNullContext(Landroid/content/Context;)V

    .line 1015
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.type.automotive"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p0, "CAR.L"

    const-string p1, "FEATURE_AUTOMOTIVE not declared while android.car is used"

    .line 1016
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1020
    :cond_0
    :try_start_0
    new-instance v0, Landroid/car/Car;

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    move-object v3, p0

    move-object v5, p1

    move-object v7, p2

    invoke-direct/range {v2 .. v7}, Landroid/car/Car;-><init>(Landroid/content/Context;Landroid/car/ICar;Landroid/content/ServiceConnection;Landroid/car/Car$CarServiceLifecycleListener;Landroid/os/Handler;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    return-object v1
.end method

.method public static createCar(Landroid/content/Context;Landroid/os/Handler;)Landroid/car/Car;
    .locals 11

    .line 1075
    invoke-static {p0}, Landroid/car/Car;->assertNonNullContext(Landroid/content/Context;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    move-object v3, v1

    :goto_0
    const-string v4, "car_service"

    .line 1081
    invoke-static {v4}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v4

    if-nez v3, :cond_0

    .line 1084
    new-instance v3, Landroid/car/Car;

    invoke-static {v4}, Landroid/car/ICar$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICar;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, v3

    move-object v6, p0

    move-object v10, p1

    invoke-direct/range {v5 .. v10}, Landroid/car/Car;-><init>(Landroid/content/Context;Landroid/car/ICar;Landroid/content/ServiceConnection;Landroid/car/Car$CarServiceLifecycleListener;Landroid/os/Handler;)V

    :cond_0
    const-wide/16 v5, 0x32

    if-eqz v4, :cond_3

    if-nez v0, :cond_1

    .line 1090
    invoke-direct {v3}, Landroid/car/Car;->startCarService()V

    return-object v3

    .line 1116
    :cond_1
    monitor-enter v3

    .line 1117
    :try_start_0
    iget-object p0, v3, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-nez p0, :cond_2

    .line 1118
    invoke-static {v4}, Landroid/car/ICar$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICar;

    move-result-object p0

    iput-object p0, v3, Landroid/car/Car;->mService:Landroid/car/ICar;

    const-string p0, "CAR.L"

    .line 1119
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "waited for car_service (ms):"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v0, v2

    mul-long/2addr v0, v5

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    invoke-static {p0, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    const/4 p0, 0x2

    .line 1124
    iput p0, v3, Landroid/car/Car;->mConnectionState:I

    .line 1125
    monitor-exit v3

    return-object v3

    :catchall_0
    move-exception p0

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_3
    if-nez v0, :cond_4

    .line 1096
    invoke-direct {v3}, Landroid/car/Car;->startCarService()V

    const/4 v0, 0x1

    :cond_4
    add-int/lit8 v2, v2, 0x1

    int-to-long v7, v2

    const-wide/16 v9, 0x64

    cmp-long v4, v7, v9

    if-lez v4, :cond_5

    .line 1101
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    const-string p1, "CAR.L"

    const-string v0, "cannot get car_service, waited for car service (ms):5000"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    .line 1108
    :cond_5
    :try_start_1
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 1110
    :catch_0
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    const-string p1, "CAR.L"

    const-string v0, "interrupted while waiting for car_service"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method public static createCar(Landroid/content/Context;Landroid/os/Handler;JLandroid/car/Car$CarServiceLifecycleListener;)Landroid/car/Car;
    .locals 21

    move-wide/from16 v0, p2

    .line 1173
    invoke-static/range {p0 .. p0}, Landroid/car/Car;->assertNonNullContext(Landroid/content/Context;)V

    .line 1174
    invoke-static/range {p4 .. p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const-wide/16 v5, 0x32

    if-lez v4, :cond_0

    .line 1181
    div-long v7, v0, v5

    cmp-long v9, v7, v2

    if-nez v9, :cond_1

    const-wide/16 v7, 0x1

    goto :goto_0

    :cond_0
    move-wide v7, v2

    .line 1187
    :cond_1
    :goto_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v9

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v10

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-ne v9, v10, :cond_2

    move v9, v11

    goto :goto_1

    :cond_2
    move v9, v12

    :goto_1
    const/4 v10, 0x0

    move v13, v12

    :goto_2
    const-string v14, "car_service"

    .line 1189
    invoke-static {v14}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v14

    if-nez v10, :cond_3

    .line 1192
    new-instance v10, Landroid/car/Car;

    invoke-static {v14}, Landroid/car/ICar$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICar;

    move-result-object v17

    const/16 v18, 0x0

    move-object v15, v10

    move-object/from16 v16, p0

    move-object/from16 v19, p4

    move-object/from16 v20, p1

    invoke-direct/range {v15 .. v20}, Landroid/car/Car;-><init>(Landroid/content/Context;Landroid/car/ICar;Landroid/content/ServiceConnection;Landroid/car/Car$CarServiceLifecycleListener;Landroid/os/Handler;)V

    :cond_3
    if-eqz v14, :cond_6

    if-nez v12, :cond_4

    .line 1197
    invoke-direct {v10, v9}, Landroid/car/Car;->dispatchCarReadyToMainThread(Z)V

    .line 1200
    invoke-direct {v10}, Landroid/car/Car;->startCarService()V

    return-object v10

    .line 1235
    :cond_4
    iget-object v15, v10, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v15

    :try_start_0
    const-string v0, "CAR.L"

    .line 1236
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "waited for car_service (ms):"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v2, v13

    mul-long/2addr v2, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2}, Ljava/lang/RuntimeException;-><init>()V

    invoke-static {v0, v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1241
    iget-object v0, v10, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-eqz v0, :cond_5

    .line 1242
    monitor-exit v15

    return-object v10

    .line 1247
    :cond_5
    invoke-static {v14}, Landroid/car/ICar$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICar;

    move-result-object v0

    iput-object v0, v10, Landroid/car/Car;->mService:Landroid/car/ICar;

    const/4 v0, 0x2

    .line 1248
    iput v0, v10, Landroid/car/Car;->mConnectionState:I

    .line 1249
    monitor-exit v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1250
    invoke-direct {v10, v9}, Landroid/car/Car;->dispatchCarReadyToMainThread(Z)V

    return-object v10

    :catchall_0
    move-exception v0

    .line 1249
    :try_start_1
    monitor-exit v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_6
    if-nez v12, :cond_7

    .line 1207
    invoke-direct {v10}, Landroid/car/Car;->startCarService()V

    move v12, v11

    :cond_7
    add-int/lit8 v13, v13, 0x1

    if-gez v4, :cond_8

    int-to-long v14, v13

    const-wide/16 v16, 0x64

    cmp-long v18, v14, v16

    if-ltz v18, :cond_8

    .line 1211
    rem-long v16, v14, v16

    cmp-long v16, v16, v2

    if-nez v16, :cond_8

    .line 1214
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "car_service not ready, waited for car service (ms):"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-long/2addr v14, v5

    invoke-virtual {v2, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/RuntimeException;

    invoke-direct {v3}, Ljava/lang/RuntimeException;-><init>()V

    const-string v14, "CAR.L"

    invoke-static {v14, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    :cond_8
    if-ltz v4, :cond_a

    int-to-long v2, v13

    cmp-long v2, v2, v7

    if-lez v2, :cond_a

    if-lez v4, :cond_9

    .line 1219
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "car_service not ready, waited for car service (ms):"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    const-string v2, "CAR.L"

    invoke-static {v2, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_9
    return-object v10

    .line 1227
    :cond_a
    :goto_3
    :try_start_2
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    const-wide/16 v2, 0x0

    goto/16 :goto_2

    .line 1229
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 1230
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    const-string v1, "CAR.L"

    const-string v2, "interrupted"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v10
.end method

.method private createCarManagerLocked(Ljava/lang/String;Landroid/os/IBinder;)Landroid/car/CarManagerBase;
    .locals 2

    .line 1668
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "vehicle_map_service"

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "configuration"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x18

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "trust_enroll"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x19

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "app_focus"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "car_bugreport"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1b

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "android.car.input"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1e

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "cluster_service"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "car_watchdog"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "uxrestriction"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "car_user_service"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "vehicle_map_subscriber_service"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "power"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "cabin"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "info"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "hvac"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "storage_monitoring"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "car_media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "car_occupant_zone_service"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "drivingstate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "car-service-test"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "package"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_16
    const-string v0, "vendor_extension"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto :goto_1

    :sswitch_17
    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_18
    const-string v0, "player"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_19
    const-string v0, "property"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto :goto_1

    :sswitch_1a
    const-string v0, "diagnostic"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto :goto_1

    :sswitch_1b
    const-string v0, "occupant_awareness"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x17

    goto :goto_1

    :sswitch_1c
    const-string v0, "car_navigation_service"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_1d
    const-string v0, "car_bluetooth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto :goto_1

    :sswitch_1e
    const-string v0, "projection"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    .line 1765
    :pswitch_0
    new-instance p1, Landroid/car/input/CarInputManager;

    invoke-direct {p1, p0, p2}, Landroid/car/input/CarInputManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1762
    :pswitch_1
    new-instance p1, Landroid/car/watchdog/CarWatchdogManager;

    invoke-direct {p1, p0, p2}, Landroid/car/watchdog/CarWatchdogManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1759
    :pswitch_2
    new-instance p1, Landroid/car/user/CarUserManager;

    invoke-direct {p1, p0, p2}, Landroid/car/user/CarUserManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1756
    :pswitch_3
    new-instance p1, Landroid/car/CarBugreportManager;

    invoke-direct {p1, p0, p2}, Landroid/car/CarBugreportManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1753
    :pswitch_4
    new-instance p1, Landroid/car/media/CarMediaManager;

    invoke-direct {p1, p0, p2}, Landroid/car/media/CarMediaManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1750
    :pswitch_5
    new-instance p1, Landroid/car/trust/CarTrustAgentEnrollmentManager;

    invoke-direct {p1, p0, p2}, Landroid/car/trust/CarTrustAgentEnrollmentManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1747
    :pswitch_6
    new-instance p1, Landroid/car/settings/CarConfigurationManager;

    invoke-direct {p1, p0, p2}, Landroid/car/settings/CarConfigurationManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1744
    :pswitch_7
    new-instance p1, Landroid/car/occupantawareness/OccupantAwarenessManager;

    invoke-direct {p1, p0, p2}, Landroid/car/occupantawareness/OccupantAwarenessManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1741
    :pswitch_8
    new-instance p1, Landroid/car/drivingstate/CarUxRestrictionsManager;

    invoke-direct {p1, p0, p2}, Landroid/car/drivingstate/CarUxRestrictionsManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1738
    :pswitch_9
    new-instance p1, Landroid/car/drivingstate/CarDrivingStateManager;

    invoke-direct {p1, p0, p2}, Landroid/car/drivingstate/CarDrivingStateManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1735
    :pswitch_a
    new-instance p1, Landroid/car/storagemonitoring/CarStorageMonitoringManager;

    invoke-direct {p1, p0, p2}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1732
    :pswitch_b
    new-instance p1, Landroid/car/CarBluetoothManager;

    invoke-direct {p1, p0, p2}, Landroid/car/CarBluetoothManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1729
    :pswitch_c
    invoke-virtual {p0, v1}, Landroid/car/Car;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/car/vms/VmsClientManager;

    .line 1728
    invoke-static {p0, p1}, Landroid/car/vms/VmsSubscriberManager;->wrap(Landroid/car/Car;Landroid/car/vms/VmsClientManager;)Landroid/car/vms/VmsSubscriberManager;

    move-result-object p1

    goto/16 :goto_3

    .line 1725
    :pswitch_d
    new-instance p1, Landroid/car/vms/VmsClientManager;

    invoke-direct {p1, p0, p2}, Landroid/car/vms/VmsClientManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1722
    :pswitch_e
    new-instance p1, Landroid/car/test/CarTestManagerBinderWrapper;

    invoke-direct {p1, p0, p2}, Landroid/car/test/CarTestManagerBinderWrapper;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1717
    :pswitch_f
    new-instance p1, Landroid/car/cluster/CarInstrumentClusterManager;

    invoke-direct {p1, p0, p2}, Landroid/car/cluster/CarInstrumentClusterManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1714
    :pswitch_10
    new-instance p1, Landroid/car/hardware/CarVendorExtensionManager;

    invoke-direct {p1, p0, p2}, Landroid/car/hardware/CarVendorExtensionManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1711
    :pswitch_11
    new-instance p1, Landroid/car/hardware/property/CarPropertyManager;

    invoke-static {p2}, Landroid/car/hardware/property/ICarProperty$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarProperty;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Landroid/car/hardware/property/CarPropertyManager;-><init>(Landroid/car/Car;Landroid/car/hardware/property/ICarProperty;)V

    goto/16 :goto_3

    .line 1708
    :pswitch_12
    new-instance p1, Landroid/car/CarProjectionManager;

    invoke-direct {p1, p0, p2}, Landroid/car/CarProjectionManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1705
    :pswitch_13
    new-instance p1, Landroid/car/hardware/power/CarPowerManager;

    invoke-direct {p1, p0, p2}, Landroid/car/hardware/power/CarPowerManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto/16 :goto_3

    .line 1702
    :pswitch_14
    new-instance p1, Landroid/car/hardware/hvac/CarHvacManager;

    invoke-direct {p1, p0, p2}, Landroid/car/hardware/hvac/CarHvacManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto :goto_3

    .line 1699
    :pswitch_15
    new-instance p1, Landroid/car/diagnostic/CarDiagnosticManager;

    invoke-direct {p1, p0, p2}, Landroid/car/diagnostic/CarDiagnosticManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto :goto_3

    .line 1696
    :pswitch_16
    new-instance p1, Landroid/car/hardware/cabin/CarCabinManager;

    invoke-direct {p1, p0, p2}, Landroid/car/hardware/cabin/CarCabinManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto :goto_3

    .line 1693
    :pswitch_17
    new-instance p1, Landroid/car/navigation/CarNavigationStatusManager;

    invoke-direct {p1, p0, p2}, Landroid/car/navigation/CarNavigationStatusManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto :goto_3

    .line 1690
    :pswitch_18
    new-instance p1, Landroid/car/CarOccupantZoneManager;

    invoke-direct {p1, p0, p2}, Landroid/car/CarOccupantZoneManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto :goto_3

    .line 1687
    :pswitch_19
    new-instance p1, Landroid/car/content/pm/CarPackageManager;

    invoke-direct {p1, p0, p2}, Landroid/car/content/pm/CarPackageManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto :goto_3

    .line 1684
    :pswitch_1a
    new-instance p1, Landroid/car/CarAppFocusManager;

    invoke-direct {p1, p0, p2}, Landroid/car/CarAppFocusManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto :goto_3

    .line 1681
    :pswitch_1b
    new-instance p1, Landroid/car/CarInfoManager;

    invoke-direct {p1, p0, p2}, Landroid/car/CarInfoManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto :goto_3

    .line 1678
    :pswitch_1c
    new-instance p1, Landroid/car/hardware/CarSensorManager;

    invoke-direct {p1, p0, p2}, Landroid/car/hardware/CarSensorManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto :goto_3

    .line 1675
    :pswitch_1d
    new-instance p1, Landroid/car/media/CarPlayerManager;

    invoke-direct {p1, p0, p2}, Landroid/car/media/CarPlayerManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto :goto_3

    .line 1671
    :pswitch_1e
    new-instance p1, Landroid/car/hozon/HozonCarAudioManager;

    invoke-direct {p1, p0, p2}, Landroid/car/hozon/HozonCarAudioManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    goto :goto_3

    :goto_2
    const/4 v0, 0x0

    .line 1771
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    invoke-interface {v1, p1}, Landroid/car/ICar;->getCarManagerClassForFeature(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_1

    .line 1777
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot construct CarManager for service:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " : no class defined"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CAR.L"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1781
    :cond_1
    invoke-direct {p0, v1, p2}, Landroid/car/Car;->constructCarManager(Ljava/lang/String;Landroid/os/IBinder;)Landroid/car/CarManagerBase;

    move-result-object p1

    :goto_3
    return-object p1

    :catch_0
    move-exception p1

    .line 1773
    invoke-virtual {p0, p1}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x756b35b1 -> :sswitch_1e
        -0x6e917bfd -> :sswitch_1d
        -0x6e7fee2b -> :sswitch_1c
        -0x5d57624d -> :sswitch_1b
        -0x5c432459 -> :sswitch_1a
        -0x3b32222b -> :sswitch_19
        -0x3ac1651f -> :sswitch_18
        -0x35ffac46 -> :sswitch_17
        -0x341b3df8 -> :sswitch_16
        -0x301acbba -> :sswitch_15
        -0x23f279fd -> :sswitch_14
        -0x1a8272d6 -> :sswitch_13
        -0x185b51c7 -> :sswitch_12
        -0x1664dc47 -> :sswitch_11
        -0xf701374 -> :sswitch_10
        0x310db0 -> :sswitch_f
        0x3164ae -> :sswitch_e
        0x58d9bd6 -> :sswitch_d
        0x5a0abe9 -> :sswitch_c
        0x65e8905 -> :sswitch_b
        0x1d05dc14 -> :sswitch_a
        0x3022a0cc -> :sswitch_9
        0x401b9149 -> :sswitch_8
        0x52f29a18 -> :sswitch_7
        0x6201e570 -> :sswitch_6
        0x62822071 -> :sswitch_5
        0x691dedfd -> :sswitch_4
        0x6d19553a -> :sswitch_3
        0x70ba7c6d -> :sswitch_2
        0x733374f6 -> :sswitch_1
        0x77ee823f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static determineEventHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 1

    if-nez p0, :cond_0

    .line 1314
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    .line 1315
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    move-object p0, v0

    :cond_0
    return-object p0
.end method

.method private static determineMainThreadEventHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 2

    .line 1308
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 1309
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v1, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Landroid/os/Handler;

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    :goto_0
    return-object p0
.end method

.method private dispatchCarReadyToMainThread(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1265
    iget-object p1, p0, Landroid/car/Car;->mStatusChangeCallback:Landroid/car/Car$CarServiceLifecycleListener;

    const/4 v0, 0x1

    invoke-interface {p1, p0, v0}, Landroid/car/Car$CarServiceLifecycleListener;->onLifecycleChanged(Landroid/car/Car;Z)V

    goto :goto_0

    .line 1268
    :cond_0
    iget-object p1, p0, Landroid/car/Car;->mMainThreadEventHandler:Landroid/os/Handler;

    new-instance v0, Landroid/car/-$$Lambda$Car$Y2U0t8cCv-IWFLzW1mxSSFa_QVc;

    invoke-direct {v0, p0}, Landroid/car/-$$Lambda$Car$Y2U0t8cCv-IWFLzW1mxSSFa_QVc;-><init>(Landroid/car/Car;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method private finishClient()V
    .locals 3

    .line 1613
    iget-object v0, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_3

    .line 1616
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_1

    .line 1617
    check-cast v0, Landroid/app/Activity;

    .line 1618
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1619
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Car service crashed, client not handling it, finish Activity, created from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/Car;->mConstructionStack:Ljava/lang/Exception;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAR.L"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1622
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void

    .line 1625
    :cond_1
    instance-of v1, v0, Landroid/app/Service;

    if-eqz v1, :cond_2

    .line 1626
    check-cast v0, Landroid/app/Service;

    .line 1627
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/app/Service;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/car/Car;->killClient(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 1629
    invoke-direct {p0, v0}, Landroid/car/Car;->killClient(Ljava/lang/String;)V

    :goto_0
    return-void

    .line 1614
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Car service has crashed, null Context"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private handleCarDisconnectLocked()V
    .locals 2

    .line 1340
    iget v0, p0, Landroid/car/Car;->mConnectionState:I

    if-nez v0, :cond_0

    return-void

    .line 1344
    :cond_0
    iget-object v0, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/car/Car;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1345
    iget-object v0, p0, Landroid/car/Car;->mMainThreadEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/car/Car;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 1346
    iput v0, p0, Landroid/car/Car;->mConnectionRetryCount:I

    .line 1347
    invoke-direct {p0}, Landroid/car/Car;->tearDownCarManagersLocked()V

    const/4 v1, 0x0

    .line 1348
    iput-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1349
    iput v0, p0, Landroid/car/Car;->mConnectionState:I

    return-void
.end method

.method public static handleRemoteExceptionFromCarService(Landroid/app/Service;Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/app/Service;",
            "Landroid/os/RemoteException;",
            "TT;)TT;"
        }
    .end annotation

    .line 1645
    invoke-static {p0, p1}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/app/Service;Landroid/os/RemoteException;)V

    return-object p2
.end method

.method public static handleRemoteExceptionFromCarService(Landroid/app/Service;Landroid/os/RemoteException;)V
    .locals 4

    .line 1651
    instance-of v0, p1, Landroid/os/TransactionTooLargeException;

    const-string v1, ","

    const-string v2, "CAR.L"

    if-nez v0, :cond_0

    .line 1658
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Car service has crashed, client:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1659
    invoke-virtual {p0}, Landroid/app/Service;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1660
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1658
    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1661
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return-void

    .line 1652
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Car service threw TransactionTooLargeException, client:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1653
    invoke-virtual {p0}, Landroid/app/Service;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1654
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1652
    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1655
    new-instance v0, Landroid/car/CarTransactionException;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 1656
    invoke-virtual {p0}, Landroid/app/Service;->getPackageName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, v2

    const-string p0, "Car service threw TransactionTooLargeException, client: %s, %s"

    invoke-direct {v0, p1, p0, v1}, Landroid/car/CarTransactionException;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method private killClient(Ljava/lang/String;)V
    .locals 2

    .line 1634
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "**Car service has crashed. Client("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") is not handling it. Client should use Car.createCar(..., CarServiceLifecycleListener, ...) to handle it properly. Check pritned callstack to check where other version of Car.createCar() was called. Killing the client process**"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Landroid/car/Car;->mConstructionStack:Ljava/lang/Exception;

    const-string v1, "CAR.L"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1639
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method private startCarService()V
    .locals 6

    .line 1804
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.android.car"

    .line 1805
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.car.ICar"

    .line 1806
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1807
    iget-object v1, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/car/Car;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    sget-object v3, Landroid/os/UserHandle;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    const/4 v4, 0x1

    invoke-virtual {v1, v0, v2, v4, v3}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    move-result v0

    .line 1809
    iget-object v1, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v1

    if-nez v0, :cond_1

    .line 1811
    :try_start_0
    iget v0, p0, Landroid/car/Car;->mConnectionRetryCount:I

    add-int/2addr v0, v4

    iput v0, p0, Landroid/car/Car;->mConnectionRetryCount:I

    int-to-long v2, v0

    const-wide/16 v4, 0x14

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    const-string v0, "CAR.L"

    const-string v2, "cannot bind to car service after max retry"

    .line 1813
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1814
    iget-object v0, p0, Landroid/car/Car;->mMainThreadEventHandler:Landroid/os/Handler;

    iget-object v2, p0, Landroid/car/Car;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 1816
    :cond_0
    iget-object v0, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    iget-object v2, p0, Landroid/car/Car;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    const-wide/16 v3, 0x1f4

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 1820
    :cond_1
    iget-object v0, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    iget-object v2, p0, Landroid/car/Car;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1821
    iget-object v0, p0, Landroid/car/Car;->mMainThreadEventHandler:Landroid/os/Handler;

    iget-object v2, p0, Landroid/car/Car;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 1822
    iput v0, p0, Landroid/car/Car;->mConnectionRetryCount:I

    .line 1823
    iput-boolean v4, p0, Landroid/car/Car;->mServiceBound:Z

    .line 1825
    :goto_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private tearDownCarManagersLocked()V
    .locals 2

    .line 1830
    iget-object v0, p0, Landroid/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/CarManagerBase;

    .line 1831
    invoke-virtual {v1}, Landroid/car/CarManagerBase;->onCarDisconnected()V

    goto :goto_0

    .line 1833
    :cond_0
    iget-object v0, p0, Landroid/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method


# virtual methods
.method public connect()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1330
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1331
    :try_start_0
    iget v1, p0, Landroid/car/Car;->mConnectionState:I

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 1334
    iput v1, p0, Landroid/car/Car;->mConnectionState:I

    .line 1335
    invoke-direct {p0}, Landroid/car/Car;->startCarService()V

    .line 1336
    monitor-exit v0

    return-void

    .line 1332
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "already connected or connecting"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :catchall_0
    move-exception v1

    .line 1336
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public disableFeature(Ljava/lang/String;)I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1501
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1502
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    const/4 v2, 0x3

    if-nez v1, :cond_0

    .line 1503
    monitor-exit v0

    return v2

    .line 1505
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1506
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1508
    :try_start_1
    invoke-interface {v1, p1}, Landroid/car/ICar;->disableFeature(Ljava/lang/String;)I

    move-result p1
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 1510
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :catchall_0
    move-exception p1

    .line 1506
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public disconnect()V
    .locals 3

    .line 1358
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1359
    :try_start_0
    invoke-direct {p0}, Landroid/car/Car;->handleCarDisconnectLocked()V

    .line 1360
    iget-boolean v1, p0, Landroid/car/Car;->mServiceBound:Z

    if-eqz v1, :cond_0

    .line 1361
    iget-object v1, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/car/Car;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v1, 0x0

    .line 1362
    iput-boolean v1, p0, Landroid/car/Car;->mServiceBound:Z

    .line 1364
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public enableFeature(Ljava/lang/String;)I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1475
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1476
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    const/4 v2, 0x3

    if-nez v1, :cond_0

    .line 1477
    monitor-exit v0

    return v2

    .line 1479
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1480
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1482
    :try_start_1
    invoke-interface {v1, p1}, Landroid/car/ICar;->enableFeature(Ljava/lang/String;)I

    move-result p1
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 1484
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :catchall_0
    move-exception p1

    .line 1480
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public getAllEnabledFeatures()Ljava/util/List;
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1524
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1525
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-nez v1, :cond_0

    .line 1526
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    monitor-exit v0

    return-object v1

    .line 1528
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1529
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1531
    :try_start_1
    invoke-interface {v1}, Landroid/car/ICar;->getAllEnabledFeatures()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 1533
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {p0, v0, v1}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0

    :catchall_0
    move-exception v1

    .line 1529
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getAllPendingDisabledFeatures()Ljava/util/List;
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1547
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1548
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-nez v1, :cond_0

    .line 1549
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    monitor-exit v0

    return-object v1

    .line 1551
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1552
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1554
    :try_start_1
    invoke-interface {v1}, Landroid/car/ICar;->getAllPendingDisabledFeatures()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 1556
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {p0, v0, v1}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0

    :catchall_0
    move-exception v1

    .line 1552
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getAllPendingEnabledFeatures()Ljava/util/List;
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1570
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1571
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-nez v1, :cond_0

    .line 1572
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    monitor-exit v0

    return-object v1

    .line 1574
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1575
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1577
    :try_start_1
    invoke-interface {v1}, Landroid/car/ICar;->getAllPendingEnabledFeatures()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 1579
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {p0, v0, v1}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0

    :catchall_0
    move-exception v1

    .line 1575
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getCarConnectionType()I
    .locals 1

    const/4 v0, 0x5

    return v0
.end method

.method public getCarManager(Ljava/lang/String;)Ljava/lang/Object;
    .locals 6

    .line 1405
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1406
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const-string p1, "CAR.L"

    const-string v1, "getCarManager not working while car service not ready"

    .line 1407
    invoke-static {p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1408
    monitor-exit v0

    return-object v2

    .line 1410
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/CarManagerBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_3

    .line 1413
    :try_start_1
    iget-object v3, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    invoke-interface {v3, p1}, Landroid/car/ICar;->getCarService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v3

    if-nez v3, :cond_1

    const-string v3, "CAR.L"

    .line 1415
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCarManager could not get binder for service:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1417
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object v2

    .line 1419
    :cond_1
    :try_start_3
    invoke-direct {p0, p1, v3}, Landroid/car/Car;->createCarManagerLocked(Ljava/lang/String;Landroid/os/IBinder;)Landroid/car/CarManagerBase;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v3, "CAR.L"

    .line 1421
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCarManager could not create manager for service:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1423
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-object v2

    .line 1425
    :cond_2
    :try_start_5
    iget-object v2, p0, Landroid/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1427
    :try_start_6
    invoke-virtual {p0, p1}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 1430
    :cond_3
    :goto_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 1585
    iget-object v0, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getEventHandler()Landroid/os/Handler;
    .locals 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1591
    iget-object v0, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public getServiceConnectionListener()Landroid/content/ServiceConnection;
    .locals 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1391
    iget-object v0, p0, Landroid/car/Car;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    return-object v0
.end method

.method public handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/os/RemoteException;",
            "TT;)TT;"
        }
    .end annotation

    .line 1597
    invoke-virtual {p0, p1}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    return-object p2
.end method

.method handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V
    .locals 3

    .line 1603
    instance-of v0, p1, Landroid/os/TransactionTooLargeException;

    const-string v1, "CAR.L"

    if-nez v0, :cond_0

    const-string v0, "Car service has crashed"

    .line 1607
    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_0
    const-string v0, "Car service threw TransactionTooLargeException"

    .line 1604
    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1605
    new-instance v0, Landroid/car/CarTransactionException;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Car service threw TransactionTooLargException"

    invoke-direct {v0, p1, v2, v1}, Landroid/car/CarTransactionException;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public isConnected()Z
    .locals 2

    .line 1373
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1374
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 1375
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public isConnecting()Z
    .locals 3

    .line 1383
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1384
    :try_start_0
    iget v1, p0, Landroid/car/Car;->mConnectionState:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    monitor-exit v0

    return v2

    :catchall_0
    move-exception v1

    .line 1385
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public isFeatureEnabled(Ljava/lang/String;)Z
    .locals 2

    .line 1453
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1454
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-nez v1, :cond_0

    const/4 p1, 0x0

    .line 1455
    monitor-exit v0

    return p1

    .line 1457
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1458
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1459
    iget-object v0, p0, Landroid/car/Car;->mFeatures:Landroid/car/CarFeatures;

    invoke-virtual {v0, v1, p1}, Landroid/car/CarFeatures;->isFeatureEnabled(Landroid/car/ICar;Ljava/lang/String;)Z

    move-result p1

    return p1

    :catchall_0
    move-exception p1

    .line 1458
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public synthetic lambda$dispatchCarReadyToMainThread$0$Car()V
    .locals 2

    .line 1269
    iget-object v0, p0, Landroid/car/Car;->mStatusChangeCallback:Landroid/car/Car$CarServiceLifecycleListener;

    const/4 v1, 0x1

    invoke-interface {v0, p0, v1}, Landroid/car/Car$CarServiceLifecycleListener;->onLifecycleChanged(Landroid/car/Car;Z)V

    return-void
.end method
