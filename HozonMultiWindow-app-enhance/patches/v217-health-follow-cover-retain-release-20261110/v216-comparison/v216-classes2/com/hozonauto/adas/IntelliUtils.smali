.class public Lcom/hozonauto/adas/IntelliUtils;
.super Ljava/lang/Object;
.source "IntelliUtils.java"


# static fields
.field public static TRAFFIC_LIGHT_RES:[[I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const-string v0, "content://com.hozonauto.splitMode/item"

    .line 29
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    const/4 v0, 0x3

    new-array v1, v0, [[I

    const/4 v2, 0x4

    new-array v3, v2, [I

    .line 193
    sget v4, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_go_stragiht_no_signal:I

    const/4 v5, 0x0

    aput v4, v3, v5

    sget v4, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_go_straight_red:I

    const/4 v6, 0x1

    aput v4, v3, v6

    sget v4, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_go_stragiht_yellow:I

    const/4 v7, 0x2

    aput v4, v3, v7

    sget v4, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_go_stragiht_green:I

    aput v4, v3, v0

    aput-object v3, v1, v5

    new-array v3, v2, [I

    sget v4, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_left_no_signal:I

    aput v4, v3, v5

    sget v4, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_left_red:I

    aput v4, v3, v6

    sget v4, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_left_yellow:I

    aput v4, v3, v7

    sget v4, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_left_green:I

    aput v4, v3, v0

    aput-object v3, v1, v6

    new-array v2, v2, [I

    sget v3, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_right_no_signal:I

    aput v3, v2, v5

    sget v3, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_right_red:I

    aput v3, v2, v6

    sget v3, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_right_yellow:I

    aput v3, v2, v7

    sget v3, Lcom/hozonauto/adas/R$drawable;->adas_traffic_lights_right_green:I

    aput v3, v2, v0

    aput-object v2, v1, v7

    sput-object v1, Lcom/hozonauto/adas/IntelliUtils;->TRAFFIC_LIGHT_RES:[[I

    return-void
.end method

.method public static getPropIdList()Ljava/util/HashMap;
    .registers 3

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const v1, 0x21400582

    .line 74
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400830

    .line 75
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400836

    .line 76
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400818

    .line 77
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v1

    if-nez v1, :cond_56

    const v1, 0x21400815

    .line 79
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400816

    .line 80
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x26400817

    .line 81
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_56
    const v1, 0x214008f4

    .line 83
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400844

    .line 84
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x26400820

    .line 85
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isCcsEnable()Z

    move-result v1

    if-eqz v1, :cond_8e

    const v1, 0x21400695

    .line 87
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400696

    .line 88
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8e
    const v1, 0x21400839

    .line 90
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x214009c9

    .line 91
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400c7b

    .line 92
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400c7d

    .line 93
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x214009f0

    .line 94
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x214009ef

    .line 95
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static getSelfCalibrationProgress(I)I
    .registers 1

    add-int/lit8 p0, p0, -0x1

    mul-int/lit8 p0, p0, 0xa

    return p0
.end method

.method public static getTsrLimitSpeed(I)I
    .registers 1

    packed-switch p0, :pswitch_data_32

    const/4 p0, 0x0

    goto :goto_30

    :pswitch_5
    const/16 p0, 0x78

    goto :goto_30

    :pswitch_8
    const/16 p0, 0x6e

    goto :goto_30

    :pswitch_b
    const/16 p0, 0x64

    goto :goto_30

    :pswitch_e
    const/16 p0, 0x5a

    goto :goto_30

    :pswitch_11
    const/16 p0, 0x50

    goto :goto_30

    :pswitch_14
    const/16 p0, 0x46

    goto :goto_30

    :pswitch_17
    const/16 p0, 0x3c

    goto :goto_30

    :pswitch_1a
    const/16 p0, 0x32

    goto :goto_30

    :pswitch_1d
    const/16 p0, 0x28

    goto :goto_30

    :pswitch_20
    const/16 p0, 0x23

    goto :goto_30

    :pswitch_23
    const/16 p0, 0x1e

    goto :goto_30

    :pswitch_26
    const/16 p0, 0x14

    goto :goto_30

    :pswitch_29
    const/16 p0, 0xf

    goto :goto_30

    :pswitch_2c
    const/16 p0, 0xa

    goto :goto_30

    :pswitch_2f
    const/4 p0, 0x5

    :goto_30
    return p0

    nop

    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static getTsrProhibitIcon(I)I
    .registers 1

    packed-switch p0, :pswitch_data_1e

    const/4 p0, 0x0

    return p0

    .line 188
    :pswitch_5
    sget p0, Lcom/hozonauto/adas/R$drawable;->simulation_icon_no_in_medium_idle:I

    return p0

    .line 186
    :pswitch_8
    sget p0, Lcom/hozonauto/adas/R$drawable;->simulation_icon_no_turns_medium_idle:I

    return p0

    .line 184
    :pswitch_b
    sget p0, Lcom/hozonauto/adas/R$drawable;->simulation_icon_no_entry_medium_idle:I

    return p0

    .line 182
    :pswitch_e
    sget p0, Lcom/hozonauto/adas/R$drawable;->simulation_icon_no_parking_medium_idle:I

    return p0

    .line 180
    :pswitch_11
    sget p0, Lcom/hozonauto/adas/R$drawable;->simulation_icon_no_turning_medium_idle:I

    return p0

    .line 178
    :pswitch_14
    sget p0, Lcom/hozonauto/adas/R$drawable;->simulation_icon_dont_go_straight_medium_idle:I

    return p0

    .line 176
    :pswitch_17
    sget p0, Lcom/hozonauto/adas/R$drawable;->simulation_icon_dont_turn_right_medium_idle:I

    return p0

    .line 174
    :pswitch_1a
    sget p0, Lcom/hozonauto/adas/R$drawable;->simulation_icon_dont_turn_left_medium_idle:I

    return p0

    nop

    :pswitch_data_1e
    .packed-switch 0x1
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method
