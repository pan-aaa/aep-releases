.class public final Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;
.super Ljava/lang/Object;
.source "EgoLightProbe.java"


# static fields
.field private static final ADMITTED:[Z

.field private static final AREA:[I

.field private static final CONTENTION:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final EPOCH:[Ljava/util/concurrent/atomic/AtomicLong;

.field private static final FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final KEYS:I = 0xa0

.field private static final LAST:[J

.field private static final LOCK:Ljava/util/concurrent/locks/ReentrantLock;

.field private static final OBSERVED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final SAMPLED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final SEEN:[Z

.field private static final SLOTS:I = 0x10

.field private static final SOURCE_TIME:[J

.field private static final STAGES:I = 0xa

.field private static windowAt:J

.field private static windowCount:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 13
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    .line 14
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->OBSERVED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->SAMPLED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 15
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->CONTENTION:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    .line 16
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->EPOCH:[Ljava/util/concurrent/atomic/AtomicLong;

    .line 17
    const/16 v0, 0xa0

    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LAST:[J

    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->SOURCE_TIME:[J

    .line 18
    new-array v1, v0, [I

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->AREA:[I

    .line 19
    new-array v1, v0, [Z

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->ADMITTED:[Z

    new-array v0, v0, [Z

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->SEEN:[Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static admit(III)J
    .registers 10

    .line 59
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->OBSERVED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 60
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v0

    const-wide/16 v1, -0x1

    if-nez v0, :cond_15

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->CONTENTION:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-wide v1

    .line 62
    :cond_15
    :try_start_15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    .line 63
    mul-int/lit8 p0, p0, 0xa

    add-int/2addr p0, p1

    mul-int/lit8 p0, p0, 0x10

    add-int/2addr p0, p2

    .line 64
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->ADMITTED:[Z

    aget-boolean p1, p1, p0

    if-eqz p1, :cond_45

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LAST:[J

    aget-wide p1, p1, p0

    cmp-long p1, v3, p1

    if-ltz p1, :cond_45

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LAST:[J

    aget-wide p1, p1, p0

    sub-long p1, v3, p1

    const-wide/32 v5, 0x1dcd6500

    cmp-long p1, p1, v5

    if-gez p1, :cond_45

    .line 65
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->SAMPLED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_3f
    .catchall {:try_start_15 .. :try_end_3f} :catchall_81

    .line 71
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 65
    return-wide v1

    .line 67
    :cond_45
    :try_start_45
    sget-wide p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->windowAt:J

    cmp-long p1, v3, p1

    if-ltz p1, :cond_56

    sget-wide p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->windowAt:J

    sub-long p1, v3, p1

    const-wide/32 v5, 0x3b9aca00

    cmp-long p1, p1, v5

    if-ltz p1, :cond_5b

    :cond_56
    sput-wide v3, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->windowAt:J

    const/4 p1, 0x0

    sput p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->windowCount:I

    .line 68
    :cond_5b
    sget p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->windowCount:I

    const/16 p2, 0x8

    if-lt p1, p2, :cond_6c

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->SAMPLED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_66
    .catchall {:try_start_45 .. :try_end_66} :catchall_81

    .line 71
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 68
    return-wide v1

    .line 69
    :cond_6c
    :try_start_6c
    sget p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->windowCount:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    sput p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->windowCount:I

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->ADMITTED:[Z

    aput-boolean p2, p1, p0

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LAST:[J

    aput-wide v3, p1, p0
    :try_end_7a
    .catchall {:try_start_6c .. :try_end_7a} :catchall_81

    .line 70
    nop

    .line 71
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 70
    return-wide v3

    .line 71
    :catchall_81
    move-exception p0

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method private static bridge(IILjava/lang/String;Ljava/lang/Object;)V
    .registers 18

    .line 100
    move-object/from16 v0, p3

    :try_start_2
    const-string v1, "SR"

    move-object/from16 v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6e

    instance-of v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;

    if-nez v1, :cond_12

    goto/16 :goto_6e

    .line 101
    :cond_12
    check-cast v0, Lcom/hozonauto/bridge/bean/CarMapData;

    .line 102
    const-string v1, "ADAS_SIGNAL"

    iget-object v2, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6d

    iget-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;

    if-nez v1, :cond_23

    goto :goto_6d

    .line 103
    :cond_23
    iget-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;

    .line 104
    iget v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->slot(I)I

    move-result v4

    if-gez v4, :cond_2e

    return-void

    .line 105
    :cond_2e
    invoke-static {p0, p1, v4}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->admit(III)J

    move-result-wide v12

    const-wide/16 v2, 0x0

    cmp-long v0, v12, v2

    if-gez v0, :cond_39

    return-void

    .line 106
    :cond_39
    iget-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    .line 107
    const/4 v2, 0x0

    if-eqz v0, :cond_4e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_4e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3
    :try_end_48
    .catchall {:try_start_2 .. :try_end_48} :catchall_6f

    const/16 v5, 0xb

    if-gt v3, v5, :cond_4e

    const/4 v3, 0x1

    goto :goto_4f

    :cond_4e
    move v3, v2

    .line 108
    :goto_4f
    nop

    .line 109
    if-eqz v3, :cond_5d

    .line 110
    :try_start_52
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_56
    .catch Ljava/lang/NumberFormatException; {:try_start_52 .. :try_end_56} :catch_59
    .catchall {:try_start_52 .. :try_end_56} :catchall_6f

    .line 111
    move v11, v2

    move v10, v3

    goto :goto_5f

    :catch_59
    move-exception v0

    move v10, v2

    move v11, v10

    goto :goto_5f

    .line 109
    :cond_5d
    move v11, v2

    move v10, v3

    .line 113
    :goto_5f
    :try_start_5f
    iget v5, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I

    iget v6, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mAreaId:I

    iget v7, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mStatus:I

    iget-wide v8, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mTimestamp:J

    move v2, p0

    move v3, p1

    invoke-static/range {v2 .. v13}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->tuple(IIIIIIJZIJ)V
    :try_end_6c
    .catchall {:try_start_5f .. :try_end_6c} :catchall_6f

    .line 115
    goto :goto_75

    .line 102
    :cond_6d
    :goto_6d
    return-void

    .line 100
    :cond_6e
    :goto_6e
    return-void

    .line 115
    :catchall_6f
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 116
    :goto_75
    return-void
.end method

.method public static bridgeCall121(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .line 26
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {v0, v1, p0, p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->bridge(IILjava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static bridgeMissing121(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .line 28
    const/4 v0, 0x0

    const/4 v1, 0x4

    invoke-static {v0, v1, p0, p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->bridge(IILjava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static bridgeReturn121(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .line 27
    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {v0, v1, p0, p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->bridge(IILjava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static code(III)V
    .registers 9

    .line 135
    const/4 v0, 0x0

    const/4 v1, 0x5

    :try_start_2
    invoke-static {p0, v1, v0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->admit(III)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_d

    return-void

    .line 136
    :cond_d
    if-ltz p1, :cond_12

    const-string v0, "live_property"

    goto :goto_19

    :cond_12
    if-ltz p2, :cond_17

    const-string v0, "persisted_cache"

    goto :goto_19

    :cond_17
    const-string v0, "prior_static_default"

    .line 137
    :goto_19
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "input=CarConfig.initCarCode live_code="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, " cache_code="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " selected_source_branch="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " runtime_variant=unproved asset_selection=unknown"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v1, v2, v3, p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->emit(IIJLjava/lang/String;)V
    :try_end_49
    .catchall {:try_start_2 .. :try_end_49} :catchall_4a

    .line 139
    goto :goto_50

    :catchall_4a
    move-exception p0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 140
    :goto_50
    return-void
.end method

.method public static code121(II)V
    .registers 3

    .line 29
    const/4 v0, 0x0

    invoke-static {v0, p0, p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->code(III)V

    return-void
.end method

.method public static destroy121(Ljava/lang/Object;)V
    .registers 3

    .line 33
    const/4 v0, 0x0

    const/16 v1, 0x9

    invoke-static {v0, v1, p0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->lifecycle(IILjava/lang/Object;)V

    return-void
.end method

.method private static emit(IIJLjava/lang/String;)V
    .registers 7

    .line 170
    nop

    .line 171
    if-nez p1, :cond_6

    const-string p1, "manager_raw_before_normalization"

    goto :goto_40

    :cond_6
    const/4 v0, 0x1

    if-ne p1, v0, :cond_c

    const-string p1, "sr_input_before_gate"

    goto :goto_40

    .line 172
    :cond_c
    const/4 v0, 0x2

    if-ne p1, v0, :cond_12

    const-string p1, "java_interface_call"

    goto :goto_40

    :cond_12
    const/4 v0, 0x3

    if-ne p1, v0, :cond_18

    const-string p1, "java_interface_return"

    goto :goto_40

    .line 173
    :cond_18
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1e

    const-string p1, "java_interface_missing"

    goto :goto_40

    :cond_1e
    const/4 v0, 0x5

    if-ne p1, v0, :cond_24

    const-string p1, "car_config_source"

    goto :goto_40

    .line 174
    :cond_24
    const/4 v0, 0x6

    if-ne p1, v0, :cond_2a

    const-string p1, "variant_inputs"

    goto :goto_40

    :cond_2a
    const/4 v0, 0x7

    if-ne p1, v0, :cond_30

    const-string p1, "variant_java_selected"

    goto :goto_40

    .line 175
    :cond_30
    const/16 v0, 0x8

    if-ne p1, v0, :cond_37

    const-string p1, "init_enter"

    goto :goto_40

    :cond_37
    const/16 v0, 0x9

    if-ne p1, v0, :cond_3e

    const-string p1, "destroy_enter"

    goto :goto_40

    :cond_3e
    const-string p1, "core_desired_only"

    .line 176
    :goto_40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "profile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "121"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " boundary="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " diagnostic_epoch_at_receipt="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 177
    if-ltz p0, :cond_6c

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->EPOCH:[Ljava/util/concurrent/atomic/AtomicLong;

    aget-object p0, v0, p0

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    goto :goto_6e

    :cond_6c
    const-wide/16 v0, -0x1

    :goto_6e
    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " epoch_scope=probe_lifecycle_not_source_token model_generation=unknown mono_ns="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " config_scope=diagnostic121_default logging_enabled=true display_default=false rgb_default_configured=false consumer_bound=false actual_apply=unknown actual_clear=unknown rendered=unknown suppression_gate=disabled_rgb_unconfigured_unproven_inputs_consumer sampling=fixed_key_2ps_global_8ps observed="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->OBSERVED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 182
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " sampled="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->SAMPLED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " lock_dropped="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->CONTENTION:Ljava/util/concurrent/atomic/AtomicLong;

    .line 183
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " capture_failures="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 176
    const-string p1, "sr_ego_probe"

    invoke-static {p1, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    return-void
.end method

.method public static ingress121(Landroid/car/hardware/CarPropertyValue;)V
    .registers 3

    .line 25
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {v0, v1, p0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->property(IILandroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method private static lifecycle(IILjava/lang/Object;)V
    .registers 10

    .line 161
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->EPOCH:[Ljava/util/concurrent/atomic/AtomicLong;

    aget-object v0, v0, p0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    .line 162
    const/4 v2, 0x0

    invoke-static {p0, p1, v2}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->admit(III)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-gez v5, :cond_14

    return-void

    .line 163
    :cond_14
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "input=SrUnityHelper.lifecycle_method_enter owner_identity="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 164
    if-nez p2, :cond_22

    goto :goto_26

    :cond_22
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    :goto_26
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " epoch_after_enter="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " init_completed=unknown connected=unknown clear_on_destroy=unknown"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 163
    invoke-static {p0, p1, v3, v4, p2}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->emit(IIJLjava/lang/String;)V
    :try_end_41
    .catchall {:try_start_0 .. :try_end_41} :catchall_42

    .line 166
    goto :goto_48

    :catchall_42
    move-exception p0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 167
    :goto_48
    return-void
.end method

.method public static manager121(Landroid/car/hardware/CarPropertyValue;)V
    .registers 2

    .line 24
    const/4 v0, 0x0

    invoke-static {v0, v0, p0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->property(IILandroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method private static order(IIIIJ)Ljava/lang/String;
    .registers 7

    .line 75
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v0

    if-nez v0, :cond_10

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->CONTENTION:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const-string p0, "unobserved_contention"

    return-object p0

    .line 77
    :cond_10
    mul-int/lit8 p0, p0, 0xa

    add-int/2addr p0, p1

    mul-int/lit8 p0, p0, 0x10

    add-int/2addr p0, p2

    .line 78
    :try_start_16
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->SEEN:[Z

    aget-boolean p1, p1, p0

    if-eqz p1, :cond_3c

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->AREA:[I

    aget p1, p1, p0

    if-eq p1, p3, :cond_23

    goto :goto_3c

    .line 79
    :cond_23
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->SOURCE_TIME:[J

    aget-wide p1, p1, p0

    cmp-long p1, p4, p1

    if-nez p1, :cond_2e

    const-string p1, "duplicate"

    goto :goto_3e

    :cond_2e
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->SOURCE_TIME:[J

    aget-wide p1, p1, p0

    cmp-long p1, p4, p1

    if-lez p1, :cond_39

    const-string p1, "advanced"

    goto :goto_3e

    :cond_39
    const-string p1, "regressed"

    goto :goto_3e

    .line 78
    :cond_3c
    :goto_3c
    const-string p1, "first_or_area_changed"

    .line 80
    :goto_3e
    sget-object p2, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->SEEN:[Z

    const/4 v0, 0x1

    aput-boolean v0, p2, p0

    sget-object p2, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->AREA:[I

    aput p3, p2, p0

    sget-object p2, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->SOURCE_TIME:[J

    aput-wide p4, p2, p0
    :try_end_4b
    .catchall {:try_start_16 .. :try_end_4b} :catchall_52

    .line 81
    nop

    .line 82
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 81
    return-object p1

    .line 82
    :catchall_52
    move-exception p0

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method private static property(IILandroid/car/hardware/CarPropertyValue;)V
    .registers 15

    .line 87
    if-nez p2, :cond_3

    return-void

    .line 88
    :cond_3
    :try_start_3
    invoke-virtual {p2}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v3

    invoke-static {v3}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->slot(I)I

    move-result v2

    .line 89
    if-gez v2, :cond_e

    return-void

    .line 90
    :cond_e
    invoke-static {p0, p1, v2}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->admit(III)J

    move-result-wide v10

    const-wide/16 v0, 0x0

    cmp-long v0, v10, v0

    if-gez v0, :cond_19

    return-void

    .line 92
    :cond_19
    invoke-virtual {p2}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 93
    invoke-virtual {p2}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v4

    invoke-virtual {p2}, Landroid/car/hardware/CarPropertyValue;->getStatus()I

    move-result v5

    invoke-virtual {p2}, Landroid/car/hardware/CarPropertyValue;->getTimestamp()J

    move-result-wide v6

    instance-of v8, v0, Ljava/lang/Integer;

    .line 94
    instance-of p2, v0, Ljava/lang/Integer;

    if-eqz p2, :cond_36

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_37

    :cond_36
    const/4 p2, 0x0

    :goto_37
    move v9, p2

    .line 93
    move v0, p0

    move v1, p1

    invoke-static/range {v0 .. v11}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->tuple(IIIIIIJZIJ)V
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_3e

    .line 95
    goto :goto_44

    :catchall_3e
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 96
    :goto_44
    return-void
.end method

.method private static selected(II)V
    .registers 8

    .line 153
    const/4 v0, 0x0

    const/4 v1, 0x7

    :try_start_2
    invoke-static {p0, v1, v0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->admit(III)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_d

    return-void

    .line 154
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "input=SrUnityHelper.initVehicleType unity_vehicle_type="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " source=final_java_field_write selector_native=unproved asset_selection=unknown"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v1, v2, v3, p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->emit(IIJLjava/lang/String;)V
    :try_end_29
    .catchall {:try_start_2 .. :try_end_29} :catchall_2a

    .line 156
    goto :goto_30

    :catchall_2a
    move-exception p0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 157
    :goto_30
    return-void
.end method

.method public static selected121(I)V
    .registers 2

    .line 31
    const/4 v0, 0x0

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->selected(II)V

    return-void
.end method

.method private static slot(I)I
    .registers 1

    .line 37
    sparse-switch p0, :sswitch_data_2c

    .line 53
    const/4 p0, -0x1

    return p0

    .line 47
    :sswitch_5
    const/16 p0, 0xa

    return p0

    .line 40
    :sswitch_8
    const/4 p0, 0x3

    return p0

    .line 50
    :sswitch_a
    const/16 p0, 0xd

    return p0

    .line 46
    :sswitch_d
    const/16 p0, 0x9

    return p0

    .line 49
    :sswitch_10
    const/16 p0, 0xc

    return p0

    .line 48
    :sswitch_13
    const/16 p0, 0xb

    return p0

    .line 44
    :sswitch_16
    const/4 p0, 0x7

    return p0

    .line 38
    :sswitch_18
    const/4 p0, 0x1

    return p0

    .line 45
    :sswitch_1a
    const/16 p0, 0x8

    return p0

    .line 43
    :sswitch_1d
    const/4 p0, 0x6

    return p0

    .line 39
    :sswitch_1f
    const/4 p0, 0x2

    return p0

    .line 42
    :sswitch_21
    const/4 p0, 0x5

    return p0

    .line 41
    :sswitch_23
    const/4 p0, 0x4

    return p0

    .line 52
    :sswitch_25
    const/16 p0, 0xf

    return p0

    .line 51
    :sswitch_28
    const/16 p0, 0xe

    return p0

    nop

    :sswitch_data_2c
    .sparse-switch
        0x11400408 -> :sswitch_28
        0x11400e03 -> :sswitch_25
        0x21400825 -> :sswitch_23
        0x21400827 -> :sswitch_21
        0x21400844 -> :sswitch_1f
        0x214008c0 -> :sswitch_1d
        0x214008e1 -> :sswitch_1a
        0x214008f4 -> :sswitch_18
        0x214009f2 -> :sswitch_16
        0x21400c0b -> :sswitch_13
        0x21400c0c -> :sswitch_10
        0x21400c14 -> :sswitch_d
        0x21400c58 -> :sswitch_a
        0x26400826 -> :sswitch_8
        0x26400c15 -> :sswitch_5
    .end sparse-switch
.end method

.method public static start121(Ljava/lang/Object;)V
    .registers 3

    .line 32
    const/4 v0, 0x0

    const/16 v1, 0x8

    invoke-static {v0, v1, p0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->lifecycle(IILjava/lang/Object;)V

    return-void
.end method

.method private static tuple(IIIIIIJZIJ)V
    .registers 15

    .line 120
    const v0, 0x214008f4

    if-ne p3, v0, :cond_8

    const-string v0, "pilot_raw"

    goto :goto_19

    :cond_8
    const v0, 0x21400844

    if-ne p3, v0, :cond_10

    const-string v0, "nnp_raw"

    goto :goto_19

    .line 121
    :cond_10
    const/16 v0, 0xe

    if-lt p2, v0, :cond_17

    const-string v0, "framework_constant_unbound"

    goto :goto_19

    :cond_17
    const-string v0, "opaque_oem_candidate"

    .line 122
    :goto_19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "input="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " property="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " area="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " status="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p5, " raw_known="

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p5, " raw="

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 123
    if-eqz p8, :cond_5d

    invoke-static {p9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p5

    goto :goto_5f

    :cond_5d
    const-string p5, "unknown"

    :goto_5f
    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p5, " source_time="

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p6, p7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p5, " source_unit=unknown source_clock=unknown receipt_ns="

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p10, p11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p5, " source_age_ns=unknown freshness=unverified source_order_among_admitted="

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 126
    move p5, p1

    move-wide p8, p6

    move p6, p2

    move p7, p4

    move p4, p0

    invoke-static/range {p4 .. p9}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->order(IIIIJ)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " tuple_atomicity=unknown active_semantic=unknown cached_or_replay=unknown whole_turn_request=unknown hazard_request=unknown dark_phase=unknown java_call="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 p1, 0x2

    const/4 p2, 0x1

    const/4 p3, 0x0

    if-ne p5, p1, :cond_97

    move p1, p2

    goto :goto_98

    :cond_97
    move p1, p3

    :goto_98
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " java_normal_return="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 p1, 0x3

    if-ne p5, p1, :cond_a7

    move p1, p2

    goto :goto_a8

    :cond_a7
    move p1, p3

    :goto_a8
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " interface_missing="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 p1, 0x4

    if-ne p5, p1, :cond_b6

    goto :goto_b7

    :cond_b6
    move p2, p3

    :goto_b7
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 122
    invoke-static {p4, p5, p10, p11, p0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->emit(IIJLjava/lang/String;)V

    .line 131
    return-void
.end method

.method private static variant(IIII)V
    .registers 10

    .line 144
    const/4 v0, 0x0

    const/4 v1, 0x6

    :try_start_2
    invoke-static {p0, v1, v0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->admit(III)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_d

    return-void

    .line 145
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "input=SrUnityHelper.initVehicleType door_type="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " wheel_drive_type="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " tire_specs="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " source=existing_local_property_reads defaults_may_apply=true asset_selection=unknown"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v1, v2, v3, p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->emit(IIJLjava/lang/String;)V
    :try_end_3d
    .catchall {:try_start_2 .. :try_end_3d} :catchall_3e

    .line 148
    goto :goto_44

    :catchall_3e
    move-exception p0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 149
    :goto_44
    return-void
.end method

.method public static variant121(III)V
    .registers 4

    .line 30
    const/4 v0, 0x0

    invoke-static {v0, p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->variant(IIII)V

    return-void
.end method
