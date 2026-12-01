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

.field private static final KNOWN:[Z

.field private static final MAIN:Landroid/os/Handler;

.field private static final OBSERVED_RAW:[I

.field private static final PACKAGE:Ljava/lang/String; = "com.hozonauto.systemui"

.field private static final SERVICE:Ljava/lang/String; = "com.hozonauto.systemui.service.SystemUILibService"

.field private static final SPEED_KNOWN:[Z

.field private static final VALIDATED:[Z

.field private static final VALIDATED_RAW:[I

.field private static app:Landroid/content/Context;

.field private static volatile generation:I

.field private static link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

.field private static volatile managerActive:Z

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

    .line 29
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->CACHE:Ljava/util/LinkedHashMap;

    .line 36
    const/16 v0, 0xbb8

    sput v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

.method static synthetic access$1002(Landroid/content/Context;)Landroid/content/Context;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    return-object v0
.end method

.method static synthetic access$1200()Z
    .registers 1

    .line 17
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1300(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->replay(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void
.end method

.method static synthetic access$1502(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1600()Landroid/os/Handler;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1702(I)I
    .registers 1

    .line 17
    sput p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    return p0
.end method

.method static synthetic access$1800(Ljava/lang/Runnable;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$1900()[I
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->OBSERVED_RAW:[I

    return-object v0
.end method

.method static synthetic access$200()I
    .registers 1

    .line 17
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    return v0
.end method

.method static synthetic access$2000()[I
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->VALIDATED_RAW:[I

    return-object v0
.end method

.method static synthetic access$208()I
    .registers 2

    .line 17
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    return v0
.end method

.method static synthetic access$2100(Ljava/lang/String;)I
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->index(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2200(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z
    .registers 5

    .line 17
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2300(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z
    .registers 2

    .line 17
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->send(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Z)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->disconnect(Z)V

    return-void
.end method

.method static synthetic access$400()Ljava/util/LinkedHashMap;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->CACHE:Ljava/util/LinkedHashMap;

    return-object v0
.end method

.method static synthetic access$500()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->KNOWN:[Z

    return-object v0
.end method

.method static synthetic access$600()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->AVAILABLE:[Z

    return-object v0
.end method

.method static synthetic access$700()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->VALIDATED:[Z

    return-object v0
.end method

.method static synthetic access$800()[Z
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->SPEED_KNOWN:[Z

    return-object v0
.end method

.method static synthetic access$900()Landroid/content/Context;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->owner:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$902(Landroid/content/Context;)Landroid/content/Context;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->owner:Landroid/content/Context;

    return-object p0
.end method

.method private static cancelRetry()V
    .registers 2

    .line 117
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    if-eqz v0, :cond_b

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 118
    :cond_b
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    .line 119
    return-void
.end method

.method private static capture(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z
    .registers 2

    .line 276
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 277
    :cond_8
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 286
    const/4 p0, 0x1

    return p0
.end method

.method public static container(Z)Z
    .registers 1

    .line 300
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 301
    :cond_8
    new-instance p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$11;

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$11;-><init>()V

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 302
    const/4 p0, 0x1

    return p0
.end method

.method private static disconnect(Z)V
    .registers 5

    .line 122
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cancelRetry()V

    .line 123
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    .line 124
    if-nez v0, :cond_8

    return-void

    .line 125
    :cond_8
    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    .line 126
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    if-eqz v2, :cond_16

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    iget-object v3, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 127
    :cond_16
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->readyReplay:Ljava/lang/Runnable;

    if-eqz v2, :cond_21

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    iget-object v3, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->readyReplay:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 128
    :cond_21
    const/4 v2, 0x0

    if-eqz p0, :cond_2e

    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz p0, :cond_2e

    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v3, 0x6

    invoke-static {p0, v3, v1, v1, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    .line 129
    :cond_2e
    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz p0, :cond_37

    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    invoke-interface {p0, v0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 130
    :cond_37
    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    .line 131
    iget-boolean p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    if-eqz p0, :cond_46

    .line 132
    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    .line 133
    :try_start_3f
    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->context:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_44
    .catch Ljava/lang/RuntimeException; {:try_start_3f .. :try_end_44} :catch_45

    goto :goto_46

    :catch_45
    move-exception p0

    .line 135
    :cond_46
    :goto_46
    return-void
.end method

.method private static fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 4

    .line 138
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-eq v0, p0, :cond_5

    return-void

    .line 139
    :cond_5
    const/4 p0, 0x0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->disconnect(Z)V

    .line 140
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result p0

    if-nez p0, :cond_10

    return-void

    .line 141
    :cond_10
    new-instance p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$7;

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$7;-><init>()V

    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    .line 142
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retry:Ljava/lang/Runnable;

    sget v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 143
    sget p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    mul-int/lit8 p0, p0, 0x2

    const/16 v0, 0x7530

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sput p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->retryDelay:I

    .line 144
    return-void
.end method

.method public static handlesLegacy()Z
    .registers 1

    .line 41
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

    .line 190
    const-string v0, "type_acc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 191
    :cond_a
    const-string v0, "type_pilot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x1

    return p0

    .line 192
    :cond_14
    const-string v0, "type_nnp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 p0, 0x2

    return p0

    .line 193
    :cond_1e
    const-string v0, "type_cc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    const/4 p0, 0x3

    return p0

    .line 194
    :cond_28
    const-string v0, "type_adas"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_32

    const/4 p0, 0x4

    return p0

    .line 195
    :cond_32
    const/4 p0, -0x1

    return p0
.end method

.method private static main(Ljava/lang/Runnable;)V
    .registers 3

    .line 45
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_e

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_13

    .line 46
    :cond_e
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 47
    :goto_13
    return-void
.end method

.method public static managerStarted()V
    .registers 1

    .line 50
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$1;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$1;-><init>()V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 51
    :cond_e
    return-void
.end method

.method public static managerStopped()V
    .registers 1

    .line 54
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$2;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$2;-><init>()V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 62
    :cond_e
    return-void
.end method

.method public static observedProperty(Ljava/lang/Object;)V
    .registers 10

    .line 221
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_a2

    if-nez p0, :cond_a

    goto/16 :goto_a2

    .line 223
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 224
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

    .line 225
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

    .line 226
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

    .line 227
    :goto_4a
    if-gez v5, :cond_57

    const v1, 0x21400836

    if-eq v8, v1, :cond_57

    const v1, 0x21400696

    if-eq v8, v1, :cond_57

    return-void

    .line 228
    :cond_57
    nop

    .line 230
    :try_start_58
    const-string v1, "getValue"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 231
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

    .line 232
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

    .line 233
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

    .line 234
    nop

    .line 235
    nop

    .line 236
    :try_start_94
    sget v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    .line 237
    new-instance v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;

    invoke-direct/range {v3 .. v8}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;-><init>(IIZII)V

    invoke-static {v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_9e} :catch_9f

    goto :goto_a0

    .line 264
    :catch_9f
    move-exception v0

    :goto_a0
    nop

    .line 265
    return-void

    .line 221
    :cond_a2
    :goto_a2
    return-void
.end method

.method public static realState(II)V
    .registers 4

    .line 200
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_16

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerActive:Z

    if-nez v0, :cond_b

    goto :goto_16

    .line 201
    :cond_b
    sget v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->generation:I

    .line 202
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;

    invoke-direct {v1, v0, p0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;-><init>(III)V

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 217
    return-void

    .line 200
    :cond_16
    :goto_16
    return-void
.end method

.method public static refresh(Landroid/content/Context;)V
    .registers 2

    .line 82
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$5;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$5;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 90
    :cond_e
    return-void
.end method

.method private static replay(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 10

    .line 314
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, p0, :cond_8e

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_8e

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_10

    goto/16 :goto_8e

    .line 315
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

    .line 316
    :cond_1f
    new-instance v0, Ljava/util/ArrayList;

    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2e
    :goto_2e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_78

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    .line 317
    iget-object v6, v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    invoke-static {v6}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->index(Ljava/lang/String;)I

    move-result v6

    .line 318
    if-ltz v6, :cond_69

    sget-object v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->KNOWN:[Z

    aget-boolean v7, v7, v6

    if-nez v7, :cond_4a

    goto :goto_69

    .line 322
    :cond_4a
    iget v7, v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/4 v8, 0x4

    if-ne v7, v8, :cond_61

    if-nez v6, :cond_57

    sget-object v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->SPEED_KNOWN:[Z

    aget-boolean v7, v7, v3

    if-nez v7, :cond_61

    :cond_57
    const/4 v7, 0x3

    if-ne v6, v7, :cond_60

    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->SPEED_KNOWN:[Z

    aget-boolean v5, v6, v5

    if-nez v5, :cond_61

    :cond_60
    goto :goto_2e

    .line 323
    :cond_61
    invoke-static {p0, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->send(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result v4

    if-nez v4, :cond_68

    return-void

    .line 324
    :cond_68
    goto :goto_2e

    .line 319
    :cond_69
    :goto_69
    iget-object v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v6, 0x5

    iget-object v4, v4, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    invoke-static {v5, v6, v4, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_2e

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void

    .line 325
    :cond_78
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, p0, :cond_8d

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_8d

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    invoke-static {v0, v1, v2, v2, v5}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_8d

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 326
    :cond_8d
    return-void

    .line 314
    :cond_8e
    :goto_8e
    return-void
.end method

.method private static send(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z
    .registers 7

    .line 306
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, p0, :cond_36

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_f

    goto :goto_36

    .line 307
    :cond_f
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    iget v1, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    iget-object v2, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    iget-object v3, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->status:Ljava/lang/String;

    iget v4, p1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    .line 308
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

    .line 309
    :cond_30
    if-nez v0, :cond_35

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 310
    :cond_35
    return v0

    .line 306
    :cond_36
    :goto_36
    const/4 p0, 0x0

    return p0
.end method

.method public static speed(Ljava/lang/String;I)Z
    .registers 5

    .line 296
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->capture(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result p0

    return p0
.end method

.method public static start(Landroid/content/Context;)V
    .registers 2

    .line 65
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_10

    if-eqz p0, :cond_10

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$3;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 70
    :cond_10
    return-void
.end method

.method public static status(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    .line 290
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->capture(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    move-result p0

    return p0
.end method

.method public static stop(Landroid/content/Context;)V
    .registers 2

    .line 73
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$4;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->main(Ljava/lang/Runnable;)V

    .line 79
    :cond_e
    return-void
.end method

.method private static sync()V
    .registers 6

    .line 98
    const-string v0, "com.hozonauto.systemui"

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->wanted()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_d

    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->disconnect(Z)V

    return-void

    .line 99
    :cond_d
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-eqz v1, :cond_12

    return-void

    .line 100
    :cond_12
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cancelRetry()V

    .line 101
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    invoke-direct {v1, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;-><init>(Landroid/content/Context;)V

    .line 102
    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->link:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    .line 104
    :try_start_1e
    new-instance v3, Landroid/content/Intent;

    const-string v4, "hozon.intent.bind.SYSTEMUILIBSERVICE"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 105
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 106
    new-instance v4, Landroid/content/ComponentName;

    const-string v5, "com.hozonauto.systemui.service.SystemUILibService"

    invoke-direct {v4, v0, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 107
    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->context:Landroid/content/Context;

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    .line 108
    iget-boolean v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->bound:Z

    if-nez v0, :cond_42

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void

    .line 109
    :cond_42
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$6;

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$6;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    iput-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    .line 112
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->MAIN:Landroid/os/Handler;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    const-wide/16 v3, 0x2710

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_52
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_52} :catch_53

    .line 113
    goto :goto_57

    :catch_53
    move-exception v0

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->fail(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 114
    :goto_57
    return-void
.end method

.method public static visible(Ljava/lang/String;Z)Z
    .registers 5

    .line 293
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

    .line 93
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerActive:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->owner:Landroid/content/Context;

    if-eqz v0, :cond_20

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    if-eqz v0, :cond_20

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->app:Landroid/content/Context;

    .line 94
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

    .line 93
    :goto_21
    return v1
.end method

.method private static wire(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z
    .registers 9

    .line 329
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 330
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 332
    const/4 v2, 0x0

    :try_start_9
    const-string v3, "com.hozonauto.systemuilib.ISystemUIAidlInterface"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 333
    const/4 v3, 0x6

    if-eq p1, v3, :cond_14

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 334
    :cond_14
    const/4 p2, 0x3

    if-ne p1, p2, :cond_1b

    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_1e

    .line 335
    :cond_1b
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 336
    :goto_1e
    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_22} :catch_47
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_22} :catch_3f
    .catchall {:try_start_9 .. :try_end_22} :catchall_37

    if-nez p0, :cond_2b

    .line 341
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 336
    return v2

    .line 337
    :cond_2b
    :try_start_2b
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_2e} :catch_47
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_2e} :catch_3f
    .catchall {:try_start_2b .. :try_end_2e} :catchall_37

    .line 338
    nop

    .line 341
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 338
    const/4 p0, 0x1

    return p0

    .line 341
    :catchall_37
    move-exception p0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p0

    .line 340
    :catch_3f
    move-exception p0

    .line 341
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 340
    return v2

    .line 339
    :catch_47
    move-exception p0

    .line 341
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 339
    return v2
.end method
