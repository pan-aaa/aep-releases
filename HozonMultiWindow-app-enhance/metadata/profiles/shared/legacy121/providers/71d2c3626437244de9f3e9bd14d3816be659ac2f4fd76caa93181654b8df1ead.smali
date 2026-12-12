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

.field private static volatile diagnosticGateLast:Ljava/lang/String;

.field private static volatile diagnosticHandlesLast:I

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
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->CACHE:Ljava/util/LinkedHashMap;

    .line 54
    const/16 v1, 0xbb8

    sput v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    .line 98
    sput v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticHandlesLast:I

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

    .line 540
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

    .line 541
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

    .line 542
    return-void

    .line 540
    :cond_29
    :goto_29
    return-void
.end method

.method public static accSpeed(Ljava/lang/String;)V
    .registers 9

    .line 545
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_1e

    if-eqz p0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1e

    .line 546
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v6, 0x0

    sget v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const/16 v2, 0x69

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v4, p0

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;IZI)V

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 547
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

.method static synthetic access$100()I
    .registers 1

    .line 17
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    return v0
.end method

.method static synthetic access$1000()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->AVAILABLE:[Z

    return-object v0
.end method

.method static synthetic access$108()I
    .registers 2

    .line 17
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    return v0
.end method

.method static synthetic access$1100()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->VALIDATED:[Z

    return-object v0
.end method

.method static synthetic access$1200()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->SPEED_KNOWN:[Z

    return-object v0
.end method

.method static synthetic access$1300()V
    .registers 0

    .line 17
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->clearDesktopSnapshots()V

    return-void
.end method

.method static synthetic access$1400()Landroid/content/Context;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->owner:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$1402(Landroid/content/Context;)Landroid/content/Context;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->owner:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1502(Landroid/content/Context;)Landroid/content/Context;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1600()Z
    .registers 1

    .line 17
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1700(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->replay(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void
.end method

.method static synthetic access$1902(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 3

    .line 17
    invoke-static {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticEvent(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$2000(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 17
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$2100()Landroid/os/Handler;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2202(I)I
    .registers 1

    .line 17
    sput p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    return p0
.end method

.method static synthetic access$2300(Ljava/lang/Runnable;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$2400(Ljava/lang/String;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 2

    .line 17
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticLink(Ljava/lang/String;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void
.end method

.method static synthetic access$2500()[I
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->OBSERVED_RAW:[I

    return-object v0
.end method

.method static synthetic access$2600()[I
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->VALIDATED_RAW:[I

    return-object v0
.end method

.method static synthetic access$2700(Ljava/lang/String;)I
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->index(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2800(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->applyDesktopRequest(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)V

    return-void
.end method

.method static synthetic access$2900(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z
    .registers 2

    .line 17
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->send(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300()V
    .registers 0

    .line 17
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->sync()V

    return-void
.end method

.method static synthetic access$400()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    return-object v0
.end method

.method static synthetic access$500(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z
    .registers 5

    .line 17
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z
    .registers 5

    .line 17
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wireAll(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Z)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->disconnect(Z)V

    return-void
.end method

.method static synthetic access$800()Ljava/util/LinkedHashMap;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->CACHE:Ljava/util/LinkedHashMap;

    return-object v0
.end method

.method static synthetic access$900()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->KNOWN:[Z

    return-object v0
.end method

.method private static applyDesktopRequest(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)V
    .registers 8

    .line 550
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerActive:Z

    if-eqz v0, :cond_c9

    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->desktopGeneration:I

    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    if-eq v0, v1, :cond_c

    goto/16 :goto_c9

    .line 551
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

    .line 552
    :goto_1e
    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/16 v6, 0x65

    if-ne v5, v6, :cond_39

    .line 553
    iget v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    if-ltz v1, :cond_35

    .line 554
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitKnown:Z

    .line 555
    iget v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    sput v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSpeed:I

    .line 556
    iget p0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    if-lez p0, :cond_33

    move v3, v4

    :cond_33
    sput-boolean v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitVisible:Z

    .line 558
    :cond_35
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    goto/16 :goto_a1

    .line 559
    :cond_39
    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/16 v6, 0x66

    if-ne v5, v6, :cond_48

    .line 560
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cameraKnown:Z

    .line 561
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->value:Z

    sput-boolean p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cameraLimit:Z

    .line 562
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    goto :goto_a1

    .line 563
    :cond_48
    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/16 v6, 0x67

    if-ne v5, v6, :cond_5a

    .line 564
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->exceedKnown:Z

    .line 565
    iget p0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    if-lez p0, :cond_55

    move v3, v4

    :cond_55
    sput-boolean v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->overLimit:Z

    .line 566
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    goto :goto_a1

    .line 567
    :cond_5a
    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    if-ne v5, v2, :cond_69

    .line 568
    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->status:Ljava/lang/String;

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowStatus:Ljava/lang/String;

    .line 569
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->value:Z

    sput-boolean p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowVisible:Z

    .line 570
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSnapshotKnown:Z

    goto :goto_a1

    .line 571
    :cond_69
    iget v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    if-ne v2, v1, :cond_a1

    .line 573
    :try_start_6d
    iget-object p0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->status:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_73
    .catch Ljava/lang/NumberFormatException; {:try_start_6d .. :try_end_73} :catch_9f

    .line 574
    nop

    .line 575
    if-gez p0, :cond_77

    return-void

    .line 576
    :cond_77
    nop

    .line 577
    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeedKnown:Z

    if-nez v1, :cond_85

    .line 578
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeedKnown:Z

    .line 579
    sput-boolean v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowVisible:Z

    .line 580
    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowStatus:Ljava/lang/String;

    .line 581
    move v3, v4

    goto :goto_97

    .line 582
    :cond_85
    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeed:I

    if-eq p0, v1, :cond_97

    .line 583
    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowVisible:Z

    .line 584
    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeed:I

    if-le p0, v1, :cond_92

    const-string v1, "accarrow_up"

    goto :goto_94

    :cond_92
    const-string v1, "accarrow_down"

    :goto_94
    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowStatus:Ljava/lang/String;

    .line 585
    move v3, v4

    .line 587
    :cond_97
    :goto_97
    sput p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeed:I

    .line 588
    if-eqz v3, :cond_9e

    sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSnapshotKnown:Z

    goto :goto_a1

    .line 589
    :cond_9e
    return-void

    .line 574
    :catch_9f
    move-exception p0

    return-void

    .line 591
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

    .line 592
    :cond_b2
    if-eqz v0, :cond_be

    sget-boolean p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSnapshotKnown:Z

    if-eqz p0, :cond_c7

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->sendArrowSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z

    goto :goto_c7

    .line 593
    :cond_be
    sget-boolean p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    if-eqz p0, :cond_c7

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->sendSpeedLimitSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z

    .line 594
    :cond_c7
    :goto_c7
    return-void

    .line 591
    :cond_c8
    :goto_c8
    return-void

    .line 550
    :cond_c9
    :goto_c9
    return-void
.end method

.method public static cameraLimit(Z)V
    .registers 9

    .line 528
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

    .line 529
    :cond_16
    return-void
.end method

.method private static cancelRetry()V
    .registers 2

    .line 244
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    if-eqz v0, :cond_b

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 245
    :cond_b
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    .line 246
    return-void
.end method

.method private static capture(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z
    .registers 2

    .line 454
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 455
    :cond_8
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 464
    const/4 p0, 0x1

    return p0
.end method

.method private static clearDesktopSnapshots()V
    .registers 2

    .line 492
    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    .line 493
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitKnown:Z

    .line 494
    const/4 v1, -0x1

    sput v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSpeed:I

    .line 495
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitVisible:Z

    .line 496
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cameraKnown:Z

    .line 497
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cameraLimit:Z

    .line 498
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->exceedKnown:Z

    .line 499
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->overLimit:Z

    .line 500
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSnapshotKnown:Z

    .line 501
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeedKnown:Z

    .line 502
    sput v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSpeed:I

    .line 503
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowVisible:Z

    .line 504
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowStatus:Ljava/lang/String;

    .line 505
    return-void
.end method

.method public static container(Z)Z
    .registers 1

    .line 478
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 479
    :cond_8
    new-instance p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$11;

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$11;-><init>()V

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 480
    const/4 p0, 0x1

    return p0
.end method

.method private static diagnosticBool(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 7

    .line 66
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " generation="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_0 .. :try_end_34} :catchall_35

    goto :goto_36

    .line 67
    :catchall_35
    move-exception p0

    :goto_36
    nop

    .line 68
    return-void
.end method

.method private static diagnosticEvent(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 60
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " generation="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_21

    goto :goto_22

    .line 61
    :catchall_21
    move-exception p0

    :goto_22
    nop

    .line 62
    return-void
.end method

.method private static diagnosticGate(ZLjava/lang/String;I)V
    .registers 5

    .line 102
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "wanted="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " reason="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " managerActive="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerActive:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " ownerPresent="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->owner:Landroid/content/Context;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_33

    move p1, v0

    goto :goto_34

    :cond_33
    move p1, v1

    :goto_34
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " appPresent="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    if-eqz p1, :cond_43

    goto :goto_44

    :cond_43
    move v0, v1

    :goto_44
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " ownerId="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->owner:Landroid/content/Context;

    .line 104
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " generation="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " adas_always_on="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 105
    if-gez p2, :cond_6f

    const-string p1, "not_read_short_circuit"

    goto :goto_73

    :cond_6f
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    :goto_73
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 106
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticGateLast:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8c

    .line 107
    const-string p1, "sr_gate"

    invoke-static {p1, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticGateLast:Ljava/lang/String;
    :try_end_8a
    .catchall {:try_start_0 .. :try_end_8a} :catchall_8b

    goto :goto_8c

    .line 110
    :catchall_8b
    move-exception p0

    :cond_8c
    :goto_8c
    nop

    .line 111
    return-void
.end method

.method private static diagnosticInt(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V
    .registers 7

    .line 72
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " generation="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_0 .. :try_end_34} :catchall_35

    goto :goto_36

    .line 73
    :catchall_35
    move-exception p0

    :goto_36
    nop

    .line 74
    return-void
.end method

.method private static diagnosticLink(Ljava/lang/String;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 5

    .line 115
    :try_start_0
    const-string v0, "sr_conn"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " generation="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " eventLink="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 116
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " currentLink="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    .line 117
    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " isCurrent="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne p1, v1, :cond_47

    const/4 p1, 0x1

    goto :goto_48

    :cond_47
    const/4 p1, 0x0

    :goto_48
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 115
    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_53
    .catchall {:try_start_0 .. :try_end_53} :catchall_54

    goto :goto_55

    .line 118
    :catchall_54
    move-exception p0

    :goto_55
    nop

    .line 119
    return-void
.end method

.method private static diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 6

    .line 78
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " generation="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " reason="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_2b

    goto :goto_2c

    .line 79
    :catchall_2b
    move-exception p0

    :goto_2c
    nop

    .line 80
    return-void
.end method

.method private static diagnosticRetry(IIZ)V
    .registers 6

    .line 84
    :try_start_0
    const-string v0, "sr_conn"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event=retry_post_return generation="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " delay_ms="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " accepted="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2d

    goto :goto_2e

    .line 85
    :catchall_2d
    move-exception p0

    :goto_2e
    nop

    .line 86
    return-void
.end method

.method private static diagnosticStepOp(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V
    .registers 7

    .line 90
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " generation="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " step="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " op="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_0 .. :try_end_34} :catchall_35

    goto :goto_36

    .line 91
    :catchall_35
    move-exception p0

    :goto_36
    nop

    .line 92
    return-void
.end method

.method private static disconnect(Z)V
    .registers 5

    .line 249
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cancelRetry()V

    .line 250
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    .line 251
    if-nez v0, :cond_8

    return-void

    .line 252
    :cond_8
    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    .line 253
    const-string v2, "disconnect_old"

    invoke-static {v2, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticLink(Ljava/lang/String;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 254
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    if-eqz v2, :cond_1b

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    iget-object v3, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 255
    :cond_1b
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->readyReplay:Ljava/lang/Runnable;

    if-eqz v2, :cond_26

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    iget-object v3, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->readyReplay:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 256
    :cond_26
    const/4 v2, 0x0

    if-eqz p0, :cond_33

    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz p0, :cond_33

    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v3, 0x6

    invoke-static {p0, v3, v1, v1, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    .line 257
    :cond_33
    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz p0, :cond_3c

    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    invoke-interface {p0, v0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 258
    :cond_3c
    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    .line 259
    iget-boolean p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    if-eqz p0, :cond_4b

    .line 260
    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    .line 261
    :try_start_44
    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->context:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_49
    .catch Ljava/lang/RuntimeException; {:try_start_44 .. :try_end_49} :catch_4a

    goto :goto_4b

    :catch_4a
    move-exception p0

    .line 263
    :cond_4b
    :goto_4b
    return-void
.end method

.method private static fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 5

    .line 266
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-eq v0, p0, :cond_5

    .line 267
    return-void

    .line 269
    :cond_5
    const/4 p0, 0x0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->disconnect(Z)V

    .line 270
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result p0

    if-nez p0, :cond_1b

    .line 271
    :try_start_f
    const-string p0, "sr_conn"

    const-string v0, "retry_suppressed"

    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {p0, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticEvent(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_19

    goto :goto_1a

    :catchall_19
    move-exception p0

    .line 272
    :goto_1a
    return-void

    .line 274
    :cond_1b
    new-instance p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$7;

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$7;-><init>()V

    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    .line 278
    sget p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    .line 279
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    int-to-long v2, p0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v0

    .line 280
    :try_start_2d
    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {v1, p0, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticRetry(IIZ)V
    :try_end_32
    .catchall {:try_start_2d .. :try_end_32} :catchall_33

    goto :goto_34

    :catchall_33
    move-exception p0

    .line 281
    :goto_34
    sget p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    mul-int/lit8 p0, p0, 0x2

    const/16 v0, 0x7530

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sput p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    .line 282
    return-void
.end method

.method public static handlesLegacy()Z
    .registers 8

    .line 122
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    .line 123
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v3

    if-eqz v3, :cond_10

    move v3, v1

    goto :goto_11

    :cond_10
    move v3, v2

    .line 125
    :goto_11
    if-eqz v0, :cond_19

    if-eqz v3, :cond_17

    const/4 v4, 0x2

    goto :goto_1a

    :cond_17
    move v4, v1

    goto :goto_1a

    :cond_19
    move v4, v2

    .line 126
    :goto_1a
    :try_start_1a
    sget v5, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticHandlesLast:I

    if-eq v4, v5, :cond_5e

    .line 127
    const-string v5, "sr_conn"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "event=handles_legacy ep32="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " mapFullScreen="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 128
    if-eqz v0, :cond_3c

    invoke-static {v3}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v7

    goto :goto_3e

    :cond_3c
    const-string v7, "not_read_short_circuit"

    :goto_3e
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " returned="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v0, :cond_4e

    if-nez v3, :cond_4e

    move v7, v1

    goto :goto_4f

    :cond_4e
    move v7, v2

    :goto_4f
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 127
    invoke-static {v5, v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    sput v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticHandlesLast:I
    :try_end_5c
    .catchall {:try_start_1a .. :try_end_5c} :catchall_5d

    goto :goto_5e

    .line 132
    :catchall_5d
    move-exception v4

    :cond_5e
    :goto_5e
    nop

    .line 133
    if-eqz v0, :cond_64

    if-nez v3, :cond_64

    goto :goto_65

    :cond_64
    move v1, v2

    :goto_65
    return v1
.end method

.method private static index(Ljava/lang/String;)I
    .registers 2

    .line 358
    const-string v0, "type_acc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 359
    :cond_a
    const-string v0, "type_pilot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x1

    return p0

    .line 360
    :cond_14
    const-string v0, "type_nnp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 p0, 0x2

    return p0

    .line 361
    :cond_1e
    const-string v0, "type_cc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    const/4 p0, 0x3

    return p0

    .line 362
    :cond_28
    const-string v0, "type_adas"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_32

    const/4 p0, 0x4

    return p0

    .line 363
    :cond_32
    const/4 p0, -0x1

    return p0
.end method

.method private static main(Ljava/lang/Runnable;)V
    .registers 3

    .line 137
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_e

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_13

    .line 138
    :cond_e
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 139
    :goto_13
    return-void
.end method

.method public static managerStarted()V
    .registers 1

    .line 142
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$1;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$1;-><init>()V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 147
    :cond_e
    return-void
.end method

.method public static managerStopped()V
    .registers 1

    .line 150
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$2;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$2;-><init>()V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 165
    :cond_e
    return-void
.end method

.method public static observedProperty(Ljava/lang/Object;)V
    .registers 10

    .line 389
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_a2

    if-nez p0, :cond_a

    goto/16 :goto_a2

    .line 391
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 392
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

    .line 393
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

    .line 394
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

    .line 395
    :goto_4a
    if-gez v5, :cond_57

    const v1, 0x21400836

    if-eq v8, v1, :cond_57

    const v1, 0x21400696

    if-eq v8, v1, :cond_57

    return-void

    .line 396
    :cond_57
    nop

    .line 398
    :try_start_58
    const-string v1, "getValue"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 399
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

    .line 400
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

    .line 401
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

    .line 402
    nop

    .line 403
    nop

    .line 404
    :try_start_94
    sget v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    .line 405
    new-instance v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;

    invoke-direct/range {v3 .. v8}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;-><init>(IIZII)V

    invoke-static {v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_9e} :catch_9f

    goto :goto_a0

    .line 432
    :catch_9f
    move-exception v0

    :goto_a0
    nop

    .line 433
    return-void

    .line 389
    :cond_a2
    :goto_a2
    return-void
.end method

.method public static overLimit(I)V
    .registers 9

    .line 532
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

    .line 533
    :cond_16
    return-void
.end method

.method public static realState(II)V
    .registers 4

    .line 368
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_16

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerActive:Z

    if-nez v0, :cond_b

    goto :goto_16

    .line 369
    :cond_b
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    .line 370
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;

    invoke-direct {v1, v0, p0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;-><init>(III)V

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 385
    return-void

    .line 368
    :cond_16
    :goto_16
    return-void
.end method

.method public static refresh(Landroid/content/Context;)V
    .registers 2

    .line 187
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$5;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$5;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 196
    :cond_e
    return-void
.end method

.method private static replay(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 12

    .line 605
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    const-string v1, "sr_replay"

    if-ne v0, p0, :cond_132

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_132

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_12

    goto/16 :goto_132

    .line 609
    :cond_12
    :try_start_12
    const-string v0, "begin"

    sget v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {v1, v0, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticEvent(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_1a

    goto :goto_1b

    :catchall_1a
    move-exception v0

    .line 610
    :goto_1b
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v2, 0x6

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v2, v3, v3, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    const-string v5, "failure"

    if-nez v0, :cond_35

    .line 611
    :try_start_28
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string v2, "initial_hide"

    invoke-static {v1, v5, v0, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_2f
    .catchall {:try_start_28 .. :try_end_2f} :catchall_30

    goto :goto_31

    :catchall_30
    move-exception v0

    .line 612
    :goto_31
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 613
    return-void

    .line 615
    :cond_35
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const-string v6, "type_speedlimit"

    const-string v7, "sl1;c=u;e=u"

    invoke-static {v0, v6, v7, v4, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wireAll(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result v0

    if-nez v0, :cond_4e

    .line 616
    :try_start_41
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string v2, "clear_speedlimit"

    invoke-static {v1, v5, v0, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_48
    .catchall {:try_start_41 .. :try_end_48} :catchall_49

    goto :goto_4a

    :catchall_49
    move-exception v0

    .line 617
    :goto_4a
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 618
    return-void

    .line 620
    :cond_4e
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const-string v6, "type_accarrow"

    const/4 v7, -0x1

    invoke-static {v0, v6, v3, v7, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wireAll(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result v0

    if-nez v0, :cond_66

    .line 621
    :try_start_59
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string v2, "clear_accarrow"

    invoke-static {v1, v5, v0, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_60
    .catchall {:try_start_59 .. :try_end_60} :catchall_61

    goto :goto_62

    :catchall_61
    move-exception v0

    .line 622
    :goto_62
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 623
    return-void

    .line 625
    :cond_66
    new-instance v0, Ljava/util/ArrayList;

    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_75
    :goto_75
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_d5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    .line 626
    iget-object v8, v6, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    invoke-static {v8}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->index(Ljava/lang/String;)I

    move-result v8

    .line 627
    if-ltz v8, :cond_bb

    sget-object v9, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->KNOWN:[Z

    aget-boolean v9, v9, v8

    if-nez v9, :cond_91

    goto :goto_bb

    .line 635
    :cond_91
    iget v9, v6, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/4 v10, 0x4

    if-ne v9, v10, :cond_a8

    if-nez v8, :cond_9e

    sget-object v9, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->SPEED_KNOWN:[Z

    aget-boolean v9, v9, v4

    if-nez v9, :cond_a8

    :cond_9e
    const/4 v9, 0x3

    if-ne v8, v9, :cond_a7

    sget-object v8, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->SPEED_KNOWN:[Z

    aget-boolean v7, v8, v7

    if-nez v7, :cond_a8

    :cond_a7
    goto :goto_75

    .line 636
    :cond_a8
    invoke-static {p0, v6}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->send(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result v7

    if-nez v7, :cond_ba

    .line 637
    :try_start_ae
    sget p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string v0, "request"

    iget v2, v6, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    invoke-static {v1, v5, p0, v0, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticStepOp(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V
    :try_end_b7
    .catchall {:try_start_ae .. :try_end_b7} :catchall_b8

    goto :goto_b9

    :catchall_b8
    move-exception p0

    .line 638
    :goto_b9
    return-void

    .line 640
    :cond_ba
    goto :goto_75

    .line 628
    :cond_bb
    :goto_bb
    iget-object v7, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v8, 0x5

    iget-object v9, v6, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    invoke-static {v7, v8, v9, v3, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v7

    if-nez v7, :cond_75

    .line 629
    :try_start_c6
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string v2, "unknown_request"

    iget v3, v6, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    invoke-static {v1, v5, v0, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticStepOp(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V
    :try_end_cf
    .catchall {:try_start_c6 .. :try_end_cf} :catchall_d0

    goto :goto_d1

    :catchall_d0
    move-exception v0

    .line 630
    :goto_d1
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 631
    return-void

    .line 641
    :cond_d5
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->limitSnapshotKnown:Z

    if-eqz v0, :cond_e9

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->sendSpeedLimitSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z

    move-result v0

    if-nez v0, :cond_e9

    .line 642
    :try_start_df
    sget p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string v0, "speedlimit_snapshot"

    invoke-static {v1, v5, p0, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_e6
    .catchall {:try_start_df .. :try_end_e6} :catchall_e7

    goto :goto_e8

    :catchall_e7
    move-exception p0

    .line 643
    :goto_e8
    return-void

    .line 645
    :cond_e9
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->arrowSnapshotKnown:Z

    if-eqz v0, :cond_fd

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->sendArrowSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z

    move-result v0

    if-nez v0, :cond_fd

    .line 646
    :try_start_f3
    sget p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string v0, "accarrow_snapshot"

    invoke-static {v1, v5, p0, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_fa
    .catchall {:try_start_f3 .. :try_end_fa} :catchall_fb

    goto :goto_fc

    :catchall_fb
    move-exception p0

    .line 647
    :goto_fc
    return-void

    .line 649
    :cond_fd
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, p0, :cond_126

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_126

    .line 650
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    invoke-static {v0, v2, v3, v3, v7}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    const-string v2, "returned"

    const-string v3, "final_show"

    if-nez v0, :cond_11e

    .line 651
    :try_start_113
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {v1, v3, v0, v2, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticBool(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)V
    :try_end_118
    .catchall {:try_start_113 .. :try_end_118} :catchall_119

    goto :goto_11a

    :catchall_119
    move-exception v0

    .line 652
    :goto_11a
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    goto :goto_131

    .line 654
    :cond_11e
    :try_start_11e
    sget p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {v1, v3, p0, v2, v7}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticBool(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)V
    :try_end_123
    .catchall {:try_start_11e .. :try_end_123} :catchall_124

    goto :goto_131

    :catchall_124
    move-exception p0

    goto :goto_131

    .line 657
    :cond_126
    :try_start_126
    const-string p0, "final_show_skipped"

    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string v2, "link_or_gate"

    invoke-static {v1, p0, v0, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_12f
    .catchall {:try_start_126 .. :try_end_12f} :catchall_130

    goto :goto_131

    :catchall_130
    move-exception p0

    .line 659
    :goto_131
    return-void

    .line 606
    :cond_132
    :goto_132
    :try_start_132
    const-string p0, "skip"

    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string v2, "link_gate_or_remote_missing"

    invoke-static {v1, p0, v0, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_13b
    .catchall {:try_start_132 .. :try_end_13b} :catchall_13c

    goto :goto_13d

    :catchall_13c
    move-exception p0

    .line 607
    :goto_13d
    return-void
.end method

.method public static roadSpeedLimit(I)V
    .registers 9

    .line 524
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

    .line 525
    :cond_16
    return-void
.end method

.method private static send(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z
    .registers 7

    .line 597
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, p0, :cond_36

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_f

    goto :goto_36

    .line 598
    :cond_f
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    iget v1, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    iget-object v2, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    iget-object v3, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->status:Ljava/lang/String;

    iget v4, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    .line 599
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

    .line 600
    :cond_30
    if-nez v0, :cond_35

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 601
    :cond_35
    return v0

    .line 597
    :cond_36
    :goto_36
    const/4 p0, 0x0

    return p0
.end method

.method private static sendArrowSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z
    .registers 6

    .line 516
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    const/4 v1, 0x0

    if-ne v0, p0, :cond_2a

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_10

    goto :goto_2a

    .line 517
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

    .line 519
    if-nez v0, :cond_29

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 520
    :cond_29
    return v0

    .line 516
    :cond_2a
    :goto_2a
    return v1
.end method

.method private static sendSpeedLimitSnapshot(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)Z
    .registers 6

    .line 508
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    const/4 v1, 0x0

    if-ne v0, p0, :cond_37

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_10

    goto :goto_37

    .line 509
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->speedLimitStatus()Ljava/lang/String;

    move-result-object v2

    .line 510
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

    .line 509
    :cond_2b
    const-string v4, "type_speedlimit"

    invoke-static {v0, v4, v2, v3, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wireAll(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result v0

    .line 511
    if-nez v0, :cond_36

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 512
    :cond_36
    return v0

    .line 508
    :cond_37
    :goto_37
    return v1
.end method

.method public static speed(Ljava/lang/String;I)Z
    .registers 5

    .line 474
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

    .line 488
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

    .line 168
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_10

    if-eqz p0, :cond_10

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$3;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 174
    :cond_10
    return-void
.end method

.method public static status(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    .line 468
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->capture(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result p0

    return p0
.end method

.method public static stop(Landroid/content/Context;)V
    .registers 2

    .line 177
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$4;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 184
    :cond_e
    return-void
.end method

.method private static sync()V
    .registers 7

    .line 209
    const-string v0, "com.hozonauto.systemui"

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, "sr_conn"

    if-nez v1, :cond_18

    .line 210
    :try_start_b
    const-string v0, "sync_gate_blocked"

    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {v3, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticEvent(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_13

    goto :goto_14

    :catchall_13
    move-exception v0

    .line 211
    :goto_14
    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->disconnect(Z)V

    .line 212
    return-void

    .line 214
    :cond_18
    :try_start_18
    const-string v1, "sync_gate_passed"

    sget v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {v3, v1, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticEvent(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_20

    goto :goto_21

    :catchall_20
    move-exception v1

    .line 215
    :goto_21
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-eqz v1, :cond_2f

    .line 216
    :try_start_25
    const-string v0, "sync_existing_link"

    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {v3, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticEvent(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_2c
    .catchall {:try_start_25 .. :try_end_2c} :catchall_2d

    goto :goto_2e

    :catchall_2d
    move-exception v0

    .line 217
    :goto_2e
    return-void

    .line 219
    :cond_2f
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cancelRetry()V

    .line 220
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    invoke-direct {v1, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;-><init>(Landroid/content/Context;)V

    .line 221
    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    .line 222
    const-string v4, "bind_attempt"

    invoke-static {v4, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticLink(Ljava/lang/String;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 224
    :try_start_40
    new-instance v4, Landroid/content/Intent;

    const-string v5, "hozon.intent.bind.SYSTEMUILIBSERVICE"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 225
    invoke-virtual {v4, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 226
    new-instance v5, Landroid/content/ComponentName;

    const-string v6, "com.hozonauto.systemui.service.SystemUILibService"

    invoke-direct {v5, v0, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 227
    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->context:Landroid/content/Context;

    invoke-virtual {v0, v4, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z
    :try_end_5c
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_5c} :catch_82

    .line 228
    :try_start_5c
    const-string v0, "bind_return"

    sget v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string v4, "bound"

    iget-boolean v5, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    invoke-static {v3, v0, v2, v4, v5}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticBool(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)V
    :try_end_67
    .catchall {:try_start_5c .. :try_end_67} :catchall_68

    goto :goto_69

    :catchall_68
    move-exception v0

    .line 229
    :goto_69
    :try_start_69
    iget-boolean v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    if-nez v0, :cond_71

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void

    .line 230
    :cond_71
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$6;

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$6;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    iput-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    .line 236
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    const-wide/16 v4, 0x2710

    invoke-virtual {v0, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_81
    .catch Ljava/lang/RuntimeException; {:try_start_69 .. :try_end_81} :catch_82

    .line 240
    goto :goto_91

    .line 237
    :catch_82
    move-exception v0

    .line 238
    :try_start_83
    const-string v0, "bind_exception"

    sget v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string v4, "runtime_exception"

    invoke-static {v3, v0, v2, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_8c
    .catchall {:try_start_83 .. :try_end_8c} :catchall_8d

    goto :goto_8e

    :catchall_8d
    move-exception v0

    .line 239
    :goto_8e
    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 241
    :goto_91
    return-void
.end method

.method private static triState(ZZ)Ljava/lang/String;
    .registers 2

    .line 484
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

    .line 536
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

    .line 471
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->capture(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result p0

    return p0
.end method

.method private static wanted()Z
    .registers 3

    .line 200
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerActive:Z

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-nez v0, :cond_c

    const-string v0, "manager_inactive"

    invoke-static {v2, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticGate(ZLjava/lang/String;I)V

    return v2

    .line 201
    :cond_c
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->owner:Landroid/content/Context;

    if-nez v0, :cond_16

    const-string v0, "owner_missing"

    invoke-static {v2, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticGate(ZLjava/lang/String;I)V

    return v2

    .line 202
    :cond_16
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    if-nez v0, :cond_20

    const-string v0, "app_missing"

    invoke-static {v2, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticGate(ZLjava/lang/String;I)V

    return v2

    .line 203
    :cond_20
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    const-string v1, "roadtest_sp"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "adas_always_on"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 204
    if-eqz v0, :cond_34

    const-string v1, "all_passed"

    goto :goto_36

    :cond_34
    const-string v1, "preference_disabled"

    :goto_36
    invoke-static {v0, v1, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticGate(ZLjava/lang/String;I)V

    .line 205
    return v0
.end method

.method private static wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z
    .registers 11

    .line 688
    const-string v0, "wire"

    const-string v1, "sr_tx"

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 689
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 691
    const/4 v4, 0x0

    :try_start_d
    const-string v5, "com.hozonauto.systemuilib.ISystemUIAidlInterface"

    invoke-virtual {v2, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 692
    const/4 v5, 0x6

    if-eq p1, v5, :cond_18

    invoke-virtual {v2, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 693
    :cond_18
    const/4 p2, 0x3

    if-ne p1, p2, :cond_1f

    invoke-virtual {v2, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_22

    .line 694
    :cond_1f
    invoke-virtual {v2, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 695
    :goto_22
    invoke-interface {p0, p1, v2, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_26} :catch_61
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_26} :catch_4f
    .catchall {:try_start_d .. :try_end_26} :catchall_47

    if-nez p0, :cond_3b

    .line 696
    :try_start_28
    const-string p0, "transact_false"

    sget p2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string p3, "wire_code"

    invoke-static {v1, p0, p2, p3, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticInt(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V
    :try_end_31
    .catchall {:try_start_28 .. :try_end_31} :catchall_32

    goto :goto_33

    :catchall_32
    move-exception p0

    .line 697
    :goto_33
    nop

    .line 709
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 697
    return v4

    .line 699
    :cond_3b
    :try_start_3b
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_3e} :catch_61
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_3e} :catch_4f
    .catchall {:try_start_3b .. :try_end_3e} :catchall_47

    .line 700
    nop

    .line 709
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 700
    const/4 p0, 0x1

    return p0

    .line 709
    :catchall_47
    move-exception p0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw p0

    .line 705
    :catch_4f
    move-exception p0

    .line 706
    :try_start_50
    const-string p0, "runtime_exception"

    sget p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {v1, p0, p1, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_57
    .catchall {:try_start_50 .. :try_end_57} :catchall_58

    goto :goto_59

    :catchall_58
    move-exception p0

    .line 707
    :goto_59
    nop

    .line 709
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 707
    return v4

    .line 701
    :catch_61
    move-exception p0

    .line 702
    :try_start_62
    const-string p0, "remote_exception"

    sget p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {v1, p0, p1, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_69
    .catchall {:try_start_62 .. :try_end_69} :catchall_6a

    goto :goto_6b

    :catchall_6a
    move-exception p0

    .line 703
    :goto_6b
    nop

    .line 709
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 703
    return v4
.end method

.method private static wireAll(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z
    .registers 11

    .line 662
    const-string v0, "wireAll"

    const-string v1, "sr_tx"

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 663
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 665
    const/4 v4, 0x0

    :try_start_d
    const-string v5, "com.hozonauto.systemuilib.ISystemUIAidlInterface"

    invoke-virtual {v2, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 666
    invoke-virtual {v2, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 667
    invoke-virtual {v2, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 668
    invoke-virtual {v2, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 669
    const/4 p1, 0x1

    if-eqz p4, :cond_20

    move p2, p1

    goto :goto_21

    :cond_20
    move p2, v4

    :goto_21
    invoke-virtual {v2, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 670
    invoke-interface {p0, p1, v2, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_28} :catch_62
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_28} :catch_50
    .catchall {:try_start_d .. :try_end_28} :catchall_48

    if-nez p0, :cond_3d

    .line 671
    :try_start_2a
    const-string p0, "transact_false"

    sget p2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    const-string p3, "wireAll_code"

    invoke-static {v1, p0, p2, p3, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticInt(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V
    :try_end_33
    .catchall {:try_start_2a .. :try_end_33} :catchall_34

    goto :goto_35

    :catchall_34
    move-exception p0

    .line 672
    :goto_35
    nop

    .line 684
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 672
    return v4

    .line 674
    :cond_3d
    :try_start_3d
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_3d .. :try_end_40} :catch_62
    .catch Ljava/lang/RuntimeException; {:try_start_3d .. :try_end_40} :catch_50
    .catchall {:try_start_3d .. :try_end_40} :catchall_48

    .line 675
    nop

    .line 684
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 675
    return p1

    .line 684
    :catchall_48
    move-exception p0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw p0

    .line 680
    :catch_50
    move-exception p0

    .line 681
    :try_start_51
    const-string p0, "runtime_exception"

    sget p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {v1, p0, p1, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_58
    .catchall {:try_start_51 .. :try_end_58} :catchall_59

    goto :goto_5a

    :catchall_59
    move-exception p0

    .line 682
    :goto_5a
    nop

    .line 684
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 682
    return v4

    .line 676
    :catch_62
    move-exception p0

    .line 677
    :try_start_63
    const-string p0, "remote_exception"

    sget p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    invoke-static {v1, p0, p1, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->diagnosticReason(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_6a
    .catchall {:try_start_63 .. :try_end_6a} :catchall_6b

    goto :goto_6c

    :catchall_6b
    move-exception p0

    .line 678
    :goto_6c
    nop

    .line 684
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 678
    return v4
.end method
