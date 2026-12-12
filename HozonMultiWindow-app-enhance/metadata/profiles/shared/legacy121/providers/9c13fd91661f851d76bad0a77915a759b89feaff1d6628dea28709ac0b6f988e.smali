.class public final Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;,
        Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;
    }
.end annotation


# static fields
.field private static final AVAILABLE:[Z

.field private static final CACHE:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;",
            ">;"
        }
    .end annotation
.end field

.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozonauto.systemuilib.ISystemUIAidlInterface"

.field private static final DESKTOP_ACC_SPEED:I = 0x69

.field private static final DESKTOP_ARROW:I = 0x68

.field private static final DESKTOP_CAMERA_LIMIT:I = 0x66

.field private static final DESKTOP_OVER_LIMIT:I = 0x67

.field private static final DESKTOP_ROAD_SPEED:I = 0x65

.field private static final KNOWN:[Z

.field private static final MAIN:Landroid/os/Handler;

.field private static final OBSERVED_RAW:[I

.field private static final PACKAGE:Ljava/lang/String; = "com.hozonauto.systemui"

.field private static final SERVICE:Ljava/lang/String; = "com.hozonauto.systemui.service.SystemUILibService"

.field private static final SPEED_KNOWN:[Z

.field private static final VALIDATED:[Z

.field private static final VALIDATED_RAW:[I

.field private static app:Landroid/content/Context;

.field private static arrowSnapshotKnown:Z

.field private static arrowSpeed:I

.field private static arrowSpeedKnown:Z

.field private static arrowStatus:Ljava/lang/String;

.field private static arrowVisible:Z

.field private static cameraKnown:Z

.field private static cameraLimit:Z

.field private static exceedKnown:Z

.field private static volatile generation:I

.field private static limitKnown:Z

.field private static limitSnapshotKnown:Z

.field private static limitSpeed:I

.field private static limitVisible:Z

.field private static link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

.field private static volatile managerActive:Z

.field private static overLimit:Z

.field private static owner:Landroid/content/Context;

.field private static retry:Ljava/lang/Runnable;

.field private static retryDelay:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    .line 22
    const/4 v0, 0x5

    new-array v1, v0, [Z

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->KNOWN:[Z

    .line 23
    new-array v1, v0, [Z

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->AVAILABLE:[Z

    .line 24
    new-array v1, v0, [I

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->OBSERVED_RAW:[I

    .line 25
    new-array v1, v0, [Z

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->VALIDATED:[Z

    .line 26
    new-array v0, v0, [I

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->VALIDATED_RAW:[I

    .line 27
    const/4 v0, 0x2

    new-array v0, v0, [Z

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->SPEED_KNOWN:[Z

    .line 35
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSpeed:I

    .line 43
    sput v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeed:I

    .line 47
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->CACHE:Ljava/util/LinkedHashMap;

    .line 54
    const/16 v0, 0xbb8

    sput v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accArrow(Ljava/lang/String;Z)V
    .registers 10

    .line 396
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_29

    if-eqz p1, :cond_f

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->validArrow(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_29

    :cond_f
    if-eqz p0, :cond_18

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->validArrow(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_29

    .line 397
    :cond_18
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v5, 0x0

    sget v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const/16 v2, 0x68

    const/4 v3, 0x0

    move-object v4, p0

    move v6, p1

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;IZI)V

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 398
    return-void

    .line 396
    :cond_29
    :goto_29
    return-void
.end method

.method public static accSpeed(Ljava/lang/String;)V
    .registers 9

    .line 401
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_1e

    if-eqz p0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1e

    .line 402
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v6, 0x0

    sget v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const/16 v2, 0x69

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v4, p0

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;IZI)V

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 403
    :cond_1e
    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .line 17
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerActive:Z

    return v0
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .line 17
    sput-boolean p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerActive:Z

    return p0
.end method

.method static synthetic access$100()V
    .registers 0

    .line 17
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->sync()V

    return-void
.end method

.method static synthetic access$1000()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->VALIDATED:[Z

    return-object v0
.end method

.method static synthetic access$1100()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->SPEED_KNOWN:[Z

    return-object v0
.end method

.method static synthetic access$1200()V
    .registers 0

    .line 17
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->clearDesktopSnapshots()V

    return-void
.end method

.method static synthetic access$1300()Landroid/content/Context;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->owner:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$1302(Landroid/content/Context;)Landroid/content/Context;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->owner:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1402(Landroid/content/Context;)Landroid/content/Context;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1500()Z
    .registers 1

    .line 17
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1600(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->replay(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void
.end method

.method static synthetic access$1802(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1900()Landroid/os/Handler;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200()I
    .registers 1

    .line 17
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    return v0
.end method

.method static synthetic access$2002(I)I
    .registers 1

    .line 17
    sput p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    return p0
.end method

.method static synthetic access$208()I
    .registers 2

    .line 17
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    return v0
.end method

.method static synthetic access$2100(Ljava/lang/Runnable;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$2200()[I
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->OBSERVED_RAW:[I

    return-object v0
.end method

.method static synthetic access$2300()[I
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->VALIDATED_RAW:[I

    return-object v0
.end method

.method static synthetic access$2400(Ljava/lang/String;)I
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->index(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2500(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->applyDesktopRequest(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z
    .registers 2

    .line 17
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->send(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    return-object v0
.end method

.method static synthetic access$400(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z
    .registers 5

    .line 17
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z
    .registers 5

    .line 17
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wireAll(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Z)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->disconnect(Z)V

    return-void
.end method

.method static synthetic access$700()Ljava/util/LinkedHashMap;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->CACHE:Ljava/util/LinkedHashMap;

    return-object v0
.end method

.method static synthetic access$800()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->KNOWN:[Z

    return-object v0
.end method

.method static synthetic access$900()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->AVAILABLE:[Z

    return-object v0
.end method

.method private static applyDesktopRequest(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)V
    .registers 8

    .line 406
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerActive:Z

    if-eqz v0, :cond_c9

    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->desktopGeneration:I

    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    if-eq v0, v1, :cond_c

    goto/16 :goto_c9

    .line 407
    :cond_c
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/16 v1, 0x69

    const/16 v2, 0x68

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v0, v2, :cond_1d

    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    if-ne v0, v1, :cond_1b

    goto :goto_1d

    :cond_1b
    move v0, v3

    goto :goto_1e

    :cond_1d
    :goto_1d
    move v0, v4

    .line 408
    :goto_1e
    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/16 v6, 0x65

    if-ne v5, v6, :cond_39

    .line 409
    iget v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    if-ltz v1, :cond_35

    .line 410
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitKnown:Z

    .line 411
    iget v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    sput v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSpeed:I

    .line 412
    iget p0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    if-lez p0, :cond_33

    move v3, v4

    :cond_33
    sput-boolean v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitVisible:Z

    .line 414
    :cond_35
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    goto/16 :goto_a1

    .line 415
    :cond_39
    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/16 v6, 0x66

    if-ne v5, v6, :cond_48

    .line 416
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cameraKnown:Z

    .line 417
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->value:Z

    sput-boolean p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cameraLimit:Z

    .line 418
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    goto :goto_a1

    .line 419
    :cond_48
    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/16 v6, 0x67

    if-ne v5, v6, :cond_5a

    .line 420
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->exceedKnown:Z

    .line 421
    iget p0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    if-lez p0, :cond_55

    move v3, v4

    :cond_55
    sput-boolean v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->overLimit:Z

    .line 422
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    goto :goto_a1

    .line 423
    :cond_5a
    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    if-ne v5, v2, :cond_69

    .line 424
    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->status:Ljava/lang/String;

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowStatus:Ljava/lang/String;

    .line 425
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->value:Z

    sput-boolean p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowVisible:Z

    .line 426
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSnapshotKnown:Z

    goto :goto_a1

    .line 427
    :cond_69
    iget v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    if-ne v2, v1, :cond_a1

    .line 429
    :try_start_6d
    iget-object p0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->status:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_73
    .catch Ljava/lang/NumberFormatException; {:try_start_6d .. :try_end_73} :catch_9f

    .line 430
    nop

    .line 431
    if-gez p0, :cond_77

    return-void

    .line 432
    :cond_77
    nop

    .line 433
    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeedKnown:Z

    if-nez v1, :cond_85

    .line 434
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeedKnown:Z

    .line 435
    sput-boolean v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowVisible:Z

    .line 436
    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowStatus:Ljava/lang/String;

    .line 437
    move v3, v4

    goto :goto_97

    .line 438
    :cond_85
    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeed:I

    if-eq p0, v1, :cond_97

    .line 439
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowVisible:Z

    .line 440
    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeed:I

    if-le p0, v1, :cond_92

    const-string v1, "accarrow_up"

    goto :goto_94

    :cond_92
    const-string v1, "accarrow_down"

    :goto_94
    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowStatus:Ljava/lang/String;

    .line 441
    move v3, v4

    .line 443
    :cond_97
    :goto_97
    sput p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeed:I

    .line 444
    if-eqz v3, :cond_9e

    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSnapshotKnown:Z

    goto :goto_a1

    .line 445
    :cond_9e
    return-void

    .line 430
    :catch_9f
    move-exception p0

    return-void

    .line 447
    :cond_a1
    :goto_a1
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result p0

    if-eqz p0, :cond_c8

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-eqz p0, :cond_c8

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object p0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez p0, :cond_b2

    goto :goto_c8

    .line 448
    :cond_b2
    if-eqz v0, :cond_be

    sget-boolean p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSnapshotKnown:Z

    if-eqz p0, :cond_c7

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->sendArrowSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z

    goto :goto_c7

    .line 449
    :cond_be
    sget-boolean p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    if-eqz p0, :cond_c7

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->sendSpeedLimitSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z

    .line 450
    :cond_c7
    :goto_c7
    return-void

    .line 447
    :cond_c8
    :goto_c8
    return-void

    .line 406
    :cond_c9
    :goto_c9
    return-void
.end method

.method public static cameraLimit(Z)V
    .registers 9

    .line 384
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_16

    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v5, 0x0

    sget v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const/16 v2, 0x66

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v6, p0

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;IZI)V

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 385
    :cond_16
    return-void
.end method

.method private static cancelRetry()V
    .registers 2

    .line 141
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    if-eqz v0, :cond_b

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 142
    :cond_b
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    .line 143
    return-void
.end method

.method private static capture(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z
    .registers 2

    .line 310
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 311
    :cond_8
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 320
    const/4 p0, 0x1

    return p0
.end method

.method private static clearDesktopSnapshots()V
    .registers 2

    .line 348
    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    .line 349
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitKnown:Z

    .line 350
    const/4 v1, -0x1

    sput v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSpeed:I

    .line 351
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitVisible:Z

    .line 352
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cameraKnown:Z

    .line 353
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cameraLimit:Z

    .line 354
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->exceedKnown:Z

    .line 355
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->overLimit:Z

    .line 356
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSnapshotKnown:Z

    .line 357
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeedKnown:Z

    .line 358
    sput v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeed:I

    .line 359
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowVisible:Z

    .line 360
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowStatus:Ljava/lang/String;

    .line 361
    return-void
.end method

.method public static container(Z)Z
    .registers 1

    .line 334
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 335
    :cond_8
    new-instance p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$11;

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$11;-><init>()V

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 336
    const/4 p0, 0x1

    return p0
.end method

.method private static disconnect(Z)V
    .registers 5

    .line 146
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cancelRetry()V

    .line 147
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    .line 148
    if-nez v0, :cond_8

    return-void

    .line 149
    :cond_8
    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    .line 150
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    if-eqz v2, :cond_16

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    iget-object v3, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 151
    :cond_16
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->readyReplay:Ljava/lang/Runnable;

    if-eqz v2, :cond_21

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    iget-object v3, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->readyReplay:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 152
    :cond_21
    const/4 v2, 0x0

    if-eqz p0, :cond_2e

    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz p0, :cond_2e

    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v3, 0x6

    invoke-static {p0, v3, v1, v1, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    .line 153
    :cond_2e
    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz p0, :cond_37

    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    invoke-interface {p0, v0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 154
    :cond_37
    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    .line 155
    iget-boolean p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    if-eqz p0, :cond_46

    .line 156
    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    .line 157
    :try_start_3f
    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->context:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_44
    .catch Ljava/lang/RuntimeException; {:try_start_3f .. :try_end_44} :catch_45

    goto :goto_46

    :catch_45
    move-exception p0

    .line 159
    :cond_46
    :goto_46
    return-void
.end method

.method private static fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 4

    .line 162
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-eq v0, p0, :cond_5

    return-void

    .line 163
    :cond_5
    const/4 p0, 0x0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->disconnect(Z)V

    .line 164
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result p0

    if-nez p0, :cond_10

    return-void

    .line 165
    :cond_10
    new-instance p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$7;

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$7;-><init>()V

    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    .line 166
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 167
    sget p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    mul-int/lit8 p0, p0, 0x2

    const/16 v0, 0x7530

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sput p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    .line 168
    return-void
.end method

.method public static handlesLegacy()Z
    .registers 1

    .line 59
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private static index(Ljava/lang/String;)I
    .registers 2

    .line 214
    const-string v0, "type_acc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 215
    :cond_a
    const-string v0, "type_pilot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x1

    return p0

    .line 216
    :cond_14
    const-string v0, "type_nnp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 p0, 0x2

    return p0

    .line 217
    :cond_1e
    const-string v0, "type_cc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    const/4 p0, 0x3

    return p0

    .line 218
    :cond_28
    const-string v0, "type_adas"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_32

    const/4 p0, 0x4

    return p0

    .line 219
    :cond_32
    const/4 p0, -0x1

    return p0
.end method

.method private static main(Ljava/lang/Runnable;)V
    .registers 3

    .line 63
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_e

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_13

    .line 64
    :cond_e
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 65
    :goto_13
    return-void
.end method

.method public static managerStarted()V
    .registers 1

    .line 68
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$1;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$1;-><init>()V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 69
    :cond_e
    return-void
.end method

.method public static managerStopped()V
    .registers 1

    .line 72
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$2;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$2;-><init>()V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 86
    :cond_e
    return-void
.end method

.method public static observedProperty(Ljava/lang/Object;)V
    .registers 10

    .line 245
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_a2

    if-nez p0, :cond_a

    goto/16 :goto_a2

    .line 247
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 248
    const-string v1, "getPropertyId"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v8
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_23} :catch_9f

    .line 249
    const v1, 0x21400830

    const/4 v3, 0x1

    if-ne v8, v1, :cond_2b

    move v5, v2

    goto :goto_4a

    :cond_2b
    const v1, 0x214008f4

    if-ne v8, v1, :cond_32

    move v5, v3

    goto :goto_4a

    .line 250
    :cond_32
    const v1, 0x21400844

    if-ne v8, v1, :cond_3a

    const/4 v1, 0x2

    :goto_38
    move v5, v1

    goto :goto_4a

    :cond_3a
    const v1, 0x21400695

    if-ne v8, v1, :cond_41

    const/4 v1, 0x3

    goto :goto_38

    :cond_41
    const v1, 0x214009c9

    if-ne v8, v1, :cond_48

    const/4 v1, 0x4

    goto :goto_38

    :cond_48
    const/4 v1, -0x1

    goto :goto_38

    .line 251
    :goto_4a
    if-gez v5, :cond_57

    const v1, 0x21400836

    if-eq v8, v1, :cond_57

    const v1, 0x21400696

    if-eq v8, v1, :cond_57

    return-void

    .line 252
    :cond_57
    nop

    .line 254
    :try_start_58
    const-string v1, "getValue"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 255
    const-string v4, "getStatus"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez p0, :cond_81

    instance-of p0, v1, Ljava/lang/Integer;
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_7e} :catch_8e

    if-eqz p0, :cond_81

    goto :goto_82

    :cond_81
    move v3, v2

    .line 256
    :goto_82
    if-eqz v3, :cond_90

    :try_start_84
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_8a} :catch_8c

    move v2, p0

    goto :goto_90

    .line 257
    :catch_8c
    move-exception v0

    goto :goto_90

    :catch_8e
    move-exception v0

    move v3, v2

    :cond_90
    :goto_90
    move v7, v2

    move v6, v3

    .line 258
    nop

    .line 259
    nop

    .line 260
    :try_start_94
    sget v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    .line 261
    new-instance v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;

    invoke-direct/range {v3 .. v8}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;-><init>(IIZII)V

    invoke-static {v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_9e} :catch_9f

    goto :goto_a0

    .line 288
    :catch_9f
    move-exception v0

    :goto_a0
    nop

    .line 289
    return-void

    .line 245
    :cond_a2
    :goto_a2
    return-void
.end method

.method public static overLimit(I)V
    .registers 9

    .line 388
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_16

    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v6, 0x0

    sget v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const/16 v2, 0x67

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, p0

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;IZI)V

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 389
    :cond_16
    return-void
.end method

.method public static realState(II)V
    .registers 4

    .line 224
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_16

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerActive:Z

    if-nez v0, :cond_b

    goto :goto_16

    .line 225
    :cond_b
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    .line 226
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;

    invoke-direct {v1, v0, p0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;-><init>(III)V

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 241
    return-void

    .line 224
    :cond_16
    :goto_16
    return-void
.end method

.method public static refresh(Landroid/content/Context;)V
    .registers 2

    .line 106
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$5;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$5;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 114
    :cond_e
    return-void
.end method

.method private static replay(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 10

    .line 461
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, p0, :cond_c3

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_c3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_10

    goto/16 :goto_c3

    .line 462
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v1, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void

    .line 463
    :cond_1f
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const-string v4, "type_speedlimit"

    const-string v5, "sl1;c=u;e=u"

    invoke-static {v0, v4, v5, v3, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wireAll(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void

    .line 464
    :cond_2f
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const-string v4, "type_accarrow"

    const/4 v5, -0x1

    invoke-static {v0, v4, v2, v5, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wireAll(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result v0

    if-nez v0, :cond_3e

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void

    .line 465
    :cond_3e
    new-instance v0, Ljava/util/ArrayList;

    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4d
    :goto_4d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_97

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    .line 466
    iget-object v6, v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    invoke-static {v6}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->index(Ljava/lang/String;)I

    move-result v6

    .line 467
    if-ltz v6, :cond_88

    sget-object v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->KNOWN:[Z

    aget-boolean v7, v7, v6

    if-nez v7, :cond_69

    goto :goto_88

    .line 471
    :cond_69
    iget v7, v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/4 v8, 0x4

    if-ne v7, v8, :cond_80

    if-nez v6, :cond_76

    sget-object v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->SPEED_KNOWN:[Z

    aget-boolean v7, v7, v3

    if-nez v7, :cond_80

    :cond_76
    const/4 v7, 0x3

    if-ne v6, v7, :cond_7f

    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->SPEED_KNOWN:[Z

    aget-boolean v5, v6, v5

    if-nez v5, :cond_80

    :cond_7f
    goto :goto_4d

    .line 472
    :cond_80
    invoke-static {p0, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->send(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result v4

    if-nez v4, :cond_87

    return-void

    .line 473
    :cond_87
    goto :goto_4d

    .line 468
    :cond_88
    :goto_88
    iget-object v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v6, 0x5

    iget-object v4, v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    invoke-static {v5, v6, v4, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_4d

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void

    .line 474
    :cond_97
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    if-eqz v0, :cond_a2

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->sendSpeedLimitSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z

    move-result v0

    if-nez v0, :cond_a2

    return-void

    .line 475
    :cond_a2
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSnapshotKnown:Z

    if-eqz v0, :cond_ad

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->sendArrowSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z

    move-result v0

    if-nez v0, :cond_ad

    return-void

    .line 476
    :cond_ad
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, p0, :cond_c2

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_c2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    invoke-static {v0, v1, v2, v2, v5}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_c2

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 477
    :cond_c2
    return-void

    .line 461
    :cond_c3
    :goto_c3
    return-void
.end method

.method public static roadSpeedLimit(I)V
    .registers 9

    .line 380
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_16

    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v6, 0x0

    sget v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const/16 v2, 0x65

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, p0

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;IZI)V

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 381
    :cond_16
    return-void
.end method

.method private static send(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z
    .registers 7

    .line 453
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, p0, :cond_36

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_f

    goto :goto_36

    .line 454
    :cond_f
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    iget v1, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    iget-object v2, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    iget-object v3, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->status:Ljava/lang/String;

    iget v4, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    .line 455
    if-eqz v0, :cond_30

    iget v1, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_30

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    const/4 v2, 0x0

    iget p1, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    const/4 v3, 0x5

    invoke-static {v0, v3, v1, v2, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    .line 456
    :cond_30
    if-nez v0, :cond_35

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 457
    :cond_35
    return v0

    .line 453
    :cond_36
    :goto_36
    const/4 p0, 0x0

    return p0
.end method

.method private static sendArrowSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z
    .registers 6

    .line 372
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    const/4 v1, 0x0

    if-ne v0, p0, :cond_2a

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_10

    goto :goto_2a

    .line 373
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowStatus:Ljava/lang/String;

    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowVisible:Z

    if-eqz v3, :cond_1d

    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeedKnown:Z

    if-eqz v3, :cond_1d

    const/4 v1, 0x1

    :cond_1d
    const-string v3, "type_accarrow"

    const/4 v4, -0x1

    invoke-static {v0, v3, v2, v4, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wireAll(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result v0

    .line 375
    if-nez v0, :cond_29

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 376
    :cond_29
    return v0

    .line 372
    :cond_2a
    :goto_2a
    return v1
.end method

.method private static sendSpeedLimitSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z
    .registers 6

    .line 364
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    const/4 v1, 0x0

    if-ne v0, p0, :cond_37

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_10

    goto :goto_37

    .line 365
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->speedLimitStatus()Ljava/lang/String;

    move-result-object v2

    .line 366
    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitKnown:Z

    if-eqz v3, :cond_1d

    sget v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSpeed:I

    goto :goto_1e

    :cond_1d
    const/4 v3, -0x1

    :goto_1e
    sget-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitVisible:Z

    if-eqz v4, :cond_2b

    sget-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitKnown:Z

    if-eqz v4, :cond_2b

    sget v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSpeed:I

    if-lez v4, :cond_2b

    const/4 v1, 0x1

    .line 365
    :cond_2b
    const-string v4, "type_speedlimit"

    invoke-static {v0, v4, v2, v3, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wireAll(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result v0

    .line 367
    if-nez v0, :cond_36

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 368
    :cond_36
    return v0

    .line 364
    :cond_37
    :goto_37
    return v1
.end method

.method public static speed(Ljava/lang/String;I)Z
    .registers 5

    .line 330
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->capture(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result p0

    return p0
.end method

.method private static speedLimitStatus()Ljava/lang/String;
    .registers 3

    .line 344
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sl1;c="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cameraKnown:Z

    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cameraLimit:Z

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->triState(ZZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";e="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->exceedKnown:Z

    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->overLimit:Z

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->triState(ZZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static start(Landroid/content/Context;)V
    .registers 2

    .line 89
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_10

    if-eqz p0, :cond_10

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$3;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 94
    :cond_10
    return-void
.end method

.method public static status(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    .line 324
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->capture(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result p0

    return p0
.end method

.method public static stop(Landroid/content/Context;)V
    .registers 2

    .line 97
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$4;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 103
    :cond_e
    return-void
.end method

.method private static sync()V
    .registers 6

    .line 122
    const-string v0, "com.hozonauto.systemui"

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_d

    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->disconnect(Z)V

    return-void

    .line 123
    :cond_d
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-eqz v1, :cond_12

    return-void

    .line 124
    :cond_12
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cancelRetry()V

    .line 125
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    invoke-direct {v1, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;-><init>(Landroid/content/Context;)V

    .line 126
    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    .line 128
    :try_start_1e
    new-instance v3, Landroid/content/Intent;

    const-string v4, "hozon.intent.bind.SYSTEMUILIBSERVICE"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 129
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 130
    new-instance v4, Landroid/content/ComponentName;

    const-string v5, "com.hozonauto.systemui.service.SystemUILibService"

    invoke-direct {v4, v0, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 131
    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->context:Landroid/content/Context;

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    .line 132
    iget-boolean v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    if-nez v0, :cond_42

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void

    .line 133
    :cond_42
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$6;

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$6;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    iput-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    .line 136
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    const-wide/16 v3, 0x2710

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_52
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_52} :catch_53

    .line 137
    goto :goto_57

    :catch_53
    move-exception v0

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 138
    :goto_57
    return-void
.end method

.method private static triState(ZZ)Ljava/lang/String;
    .registers 2

    .line 340
    if-nez p0, :cond_5

    const-string p0, "u"

    goto :goto_c

    :cond_5
    if-eqz p1, :cond_a

    const-string p0, "1"

    goto :goto_c

    :cond_a
    const-string p0, "0"

    :goto_c
    return-object p0
.end method

.method private static validArrow(Ljava/lang/String;)Z
    .registers 2

    .line 392
    const-string v0, "accarrow_up"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "accarrow_down"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method public static visible(Ljava/lang/String;Z)Z
    .registers 5

    .line 327
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->capture(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result p0

    return p0
.end method

.method private static wanted()Z
    .registers 4

    .line 117
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerActive:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->owner:Landroid/content/Context;

    if-eqz v0, :cond_20

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    if-eqz v0, :cond_20

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    .line 118
    const-string v2, "roadtest_sp"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "adas_always_on"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_20

    move v1, v3

    goto :goto_21

    :cond_20
    nop

    .line 117
    :goto_21
    return v1
.end method

.method private static wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z
    .registers 9

    .line 497
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 498
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 500
    const/4 v2, 0x0

    :try_start_9
    const-string v3, "com.hozonauto.systemuilib.ISystemUIAidlInterface"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 501
    const/4 v3, 0x6

    if-eq p1, v3, :cond_14

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 502
    :cond_14
    const/4 p2, 0x3

    if-ne p1, p2, :cond_1b

    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_1e

    .line 503
    :cond_1b
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 504
    :goto_1e
    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_22} :catch_47
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_22} :catch_3f
    .catchall {:try_start_9 .. :try_end_22} :catchall_37

    if-nez p0, :cond_2b

    .line 509
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 504
    return v2

    .line 505
    :cond_2b
    :try_start_2b
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_2e} :catch_47
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_2e} :catch_3f
    .catchall {:try_start_2b .. :try_end_2e} :catchall_37

    .line 506
    nop

    .line 509
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 506
    const/4 p0, 0x1

    return p0

    .line 509
    :catchall_37
    move-exception p0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p0

    .line 508
    :catch_3f
    move-exception p0

    .line 509
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 508
    return v2

    .line 507
    :catch_47
    move-exception p0

    .line 509
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 507
    return v2
.end method

.method private static wireAll(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z
    .registers 9

    .line 480
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 481
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 483
    const/4 v2, 0x0

    :try_start_9
    const-string v3, "com.hozonauto.systemuilib.ISystemUIAidlInterface"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 484
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 485
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 486
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 487
    const/4 p1, 0x1

    if-eqz p4, :cond_1c

    move p2, p1

    goto :goto_1d

    :cond_1c
    move p2, v2

    :goto_1d
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 488
    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_24} :catch_48
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_24} :catch_40
    .catchall {:try_start_9 .. :try_end_24} :catchall_38

    if-nez p0, :cond_2d

    .line 493
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 488
    return v2

    .line 489
    :cond_2d
    :try_start_2d
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_30} :catch_48
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_30} :catch_40
    .catchall {:try_start_2d .. :try_end_30} :catchall_38

    .line 490
    nop

    .line 493
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 490
    return p1

    .line 493
    :catchall_38
    move-exception p0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p0

    .line 492
    :catch_40
    move-exception p0

    .line 493
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 492
    return v2

    .line 491
    :catch_48
    move-exception p0

    .line 493
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 491
    return v2
.end method
