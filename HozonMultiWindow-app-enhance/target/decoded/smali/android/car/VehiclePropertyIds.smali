.class public final Landroid/car/VehiclePropertyIds;
.super Ljava/lang/Object;
.source "VehiclePropertyIds.java"


# static fields
.field public static final ABS_ACTIVE:I = 0x1120040a

.field public static final AP_POWER_BOOTUP_REASON:I = 0x11400a02

.field public static final AP_POWER_STATE_REPORT:I = 0x11410a01

.field public static final AP_POWER_STATE_REQ:I = 0x11410a00

.field public static final CABIN_LIGHTS_STATE:I = 0x11400f01

.field public static final CABIN_LIGHTS_SWITCH:I = 0x11400f02

.field public static final CREATE_USER:I = 0x11e00f09

.field public static final CURRENT_GEAR:I = 0x11400401

.field public static final DISPLAY_BRIGHTNESS:I = 0x11400a03

.field public static final DISTANCE_DISPLAY_UNITS:I = 0x11400600
    .annotation build Landroid/annotation/RequiresPermission$Read;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.READ_CAR_DISPLAY_UNITS"
        .end subannotation
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission$Write;
        value = .subannotation Landroid/annotation/RequiresPermission;
            allOf = {
                "android.car.permission.CONTROL_CAR_DISPLAY_UNITS",
                "android.car.permission.CAR_VENDOR_EXTENSION"
            }
        .end subannotation
    .end annotation
.end field

.field public static final DOOR_LOCK:I = 0x16200b02

.field public static final DOOR_MOVE:I = 0x16400b01

.field public static final DOOR_POS:I = 0x16400b00

.field public static final ENGINE_COOLANT_TEMP:I = 0x11600301

.field public static final ENGINE_OIL_LEVEL:I = 0x11400303

.field public static final ENGINE_OIL_TEMP:I = 0x11600304

.field public static final ENGINE_RPM:I = 0x11600305

.field public static final ENV_OUTSIDE_TEMPERATURE:I = 0x11600703

.field public static final EV_BATTERY_DISPLAY_UNITS:I = 0x11400603
    .annotation build Landroid/annotation/RequiresPermission$Read;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.READ_CAR_DISPLAY_UNITS"
        .end subannotation
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission$Write;
        value = .subannotation Landroid/annotation/RequiresPermission;
            allOf = {
                "android.car.permission.CONTROL_CAR_DISPLAY_UNITS",
                "android.car.permission.CAR_VENDOR_EXTENSION"
            }
        .end subannotation
    .end annotation
.end field

.field public static final EV_BATTERY_INSTANTANEOUS_CHARGE_RATE:I = 0x1160030c

.field public static final EV_BATTERY_LEVEL:I = 0x11600309

.field public static final EV_CHARGE_PORT_CONNECTED:I = 0x1120030b

.field public static final EV_CHARGE_PORT_OPEN:I = 0x1120030a
    .annotation build Landroid/annotation/RequiresPermission$Read;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.CAR_ENERGY_PORTS"
        .end subannotation
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission$Write;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.CONTROL_CAR_ENERGY_PORTS"
        .end subannotation
    .end annotation
.end field

.field public static final FOG_LIGHTS_STATE:I = 0x11400e02

.field public static final FOG_LIGHTS_SWITCH:I = 0x11400e12

.field public static final FUEL_CONSUMPTION_UNITS_DISTANCE_OVER_VOLUME:I = 0x11200604
    .annotation build Landroid/annotation/RequiresPermission$Read;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.READ_CAR_DISPLAY_UNITS"
        .end subannotation
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission$Write;
        value = .subannotation Landroid/annotation/RequiresPermission;
            allOf = {
                "android.car.permission.CONTROL_CAR_DISPLAY_UNITS",
                "android.car.permission.CAR_VENDOR_EXTENSION"
            }
        .end subannotation
    .end annotation
.end field

.field public static final FUEL_DOOR_OPEN:I = 0x11200308
    .annotation build Landroid/annotation/RequiresPermission$Read;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.CAR_ENERGY_PORTS"
        .end subannotation
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission$Write;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.CONTROL_CAR_ENERGY_PORTS"
        .end subannotation
    .end annotation
.end field

.field public static final FUEL_LEVEL:I = 0x11600307

.field public static final FUEL_LEVEL_LOW:I = 0x11200405

.field public static final FUEL_VOLUME_DISPLAY_UNITS:I = 0x11400601
    .annotation build Landroid/annotation/RequiresPermission$Read;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.READ_CAR_DISPLAY_UNITS"
        .end subannotation
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission$Write;
        value = .subannotation Landroid/annotation/RequiresPermission;
            allOf = {
                "android.car.permission.CONTROL_CAR_DISPLAY_UNITS",
                "android.car.permission.CAR_VENDOR_EXTENSION"
            }
        .end subannotation
    .end annotation
.end field

.field public static final GEAR_SELECTION:I = 0x11400400

.field public static final HAZARD_LIGHTS_STATE:I = 0x11400e03

.field public static final HAZARD_LIGHTS_SWITCH:I = 0x11400e13

.field public static final HEADLIGHTS_STATE:I = 0x11400e00

.field public static final HEADLIGHTS_SWITCH:I = 0x11400e10

.field public static final HIGH_BEAM_LIGHTS_STATE:I = 0x11400e01

.field public static final HIGH_BEAM_LIGHTS_SWITCH:I = 0x11400e11

.field public static final HVAC_ACTUAL_FAN_SPEED_RPM:I = 0x1540050f

.field public static final HVAC_AC_ON:I = 0x15200505

.field public static final HVAC_AUTO_ON:I = 0x1520050a

.field public static final HVAC_AUTO_RECIRC_ON:I = 0x15200512

.field public static final HVAC_DEFROSTER:I = 0x13200504

.field public static final HVAC_DUAL_ON:I = 0x15200509

.field public static final HVAC_ELECTRIC_DEFROSTER_ON:I = 0x13200514

.field public static final HVAC_FAN_DIRECTION:I = 0x15400501

.field public static final HVAC_FAN_DIRECTION_AVAILABLE:I = 0x15410511

.field public static final HVAC_FAN_SPEED:I = 0x15400500

.field public static final HVAC_MAX_AC_ON:I = 0x15200506

.field public static final HVAC_MAX_DEFROST_ON:I = 0x15200507

.field public static final HVAC_POWER_ON:I = 0x15200510

.field public static final HVAC_RECIRC_ON:I = 0x15200508

.field public static final HVAC_SEAT_TEMPERATURE:I = 0x1540050b

.field public static final HVAC_SEAT_VENTILATION:I = 0x15400513

.field public static final HVAC_SIDE_MIRROR_HEAT:I = 0x1440050c

.field public static final HVAC_STEERING_WHEEL_HEAT:I = 0x1140050d

.field public static final HVAC_TEMPERATURE_CURRENT:I = 0x15600502

.field public static final HVAC_TEMPERATURE_DISPLAY_UNITS:I = 0x1140050e

.field public static final HVAC_TEMPERATURE_SET:I = 0x15600503

.field public static final HW_KEY_INPUT:I = 0x11410a10

.field public static final IGNITION_STATE:I = 0x11400409

.field public static final INFO_DRIVER_SEAT:I = 0x1540010a

.field public static final INFO_EV_BATTERY_CAPACITY:I = 0x11600106

.field public static final INFO_EV_CONNECTOR_TYPE:I = 0x11410107

.field public static final INFO_EV_PORT_LOCATION:I = 0x11400109

.field public static final INFO_EXTERIOR_DIMENSIONS:I = 0x1141010b

.field public static final INFO_FUEL_CAPACITY:I = 0x11600104

.field public static final INFO_FUEL_DOOR_LOCATION:I = 0x11400108

.field public static final INFO_FUEL_TYPE:I = 0x11410105

.field public static final INFO_MAKE:I = 0x11100101

.field public static final INFO_MODEL:I = 0x11100102

.field public static final INFO_MODEL_YEAR:I = 0x11400103

.field public static final INFO_MULTI_EV_PORT_LOCATIONS:I = 0x1141010c

.field public static final INFO_VIN:I = 0x11100100

.field public static final INITIAL_USER_INFO:I = 0x11e00f07

.field public static final INVALID:I = 0x0

.field public static final MIRROR_FOLD:I = 0x11200b45

.field public static final MIRROR_LOCK:I = 0x11200b44

.field public static final MIRROR_Y_MOVE:I = 0x14400b43

.field public static final MIRROR_Y_POS:I = 0x14400b42

.field public static final MIRROR_Z_MOVE:I = 0x14400b41

.field public static final MIRROR_Z_POS:I = 0x14400b40

.field public static final NIGHT_MODE:I = 0x11200407

.field public static final OBD2_FREEZE_FRAME:I = 0x11e00d01

.field public static final OBD2_FREEZE_FRAME_CLEAR:I = 0x11e00d03

.field public static final OBD2_FREEZE_FRAME_INFO:I = 0x11e00d02

.field public static final OBD2_LIVE_FRAME:I = 0x11e00d00

.field public static final PARKING_BRAKE_AUTO_APPLY:I = 0x11200403

.field public static final PARKING_BRAKE_ON:I = 0x11200402

.field public static final PERF_ODOMETER:I = 0x11600204

.field public static final PERF_REAR_STEERING_ANGLE:I = 0x11600210

.field public static final PERF_STEERING_ANGLE:I = 0x11600209

.field public static final PERF_VEHICLE_SPEED:I = 0x11600207

.field public static final PERF_VEHICLE_SPEED_DISPLAY:I = 0x11600208

.field public static final RANGE_REMAINING:I = 0x11600308
    .annotation build Landroid/annotation/RequiresPermission$Read;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.CAR_ENERGY"
        .end subannotation
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission$Write;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.ADJUST_RANGE_REMAINING"
        .end subannotation
    .end annotation
.end field

.field public static final READING_LIGHTS_STATE:I = 0x15400f03

.field public static final READING_LIGHTS_SWITCH:I = 0x15400f04

.field public static final REMOVE_USER:I = 0x11e00f0a

.field public static final SEAT_BACKREST_ANGLE_1_MOVE:I = 0x15400b88

.field public static final SEAT_BACKREST_ANGLE_1_POS:I = 0x15400b87

.field public static final SEAT_BACKREST_ANGLE_2_MOVE:I = 0x15400b8a

.field public static final SEAT_BACKREST_ANGLE_2_POS:I = 0x15400b89

.field public static final SEAT_BELT_BUCKLED:I = 0x15200b82

.field public static final SEAT_BELT_HEIGHT_MOVE:I = 0x15400b84

.field public static final SEAT_BELT_HEIGHT_POS:I = 0x15400b83

.field public static final SEAT_DEPTH_MOVE:I = 0x15400b8e

.field public static final SEAT_DEPTH_POS:I = 0x15400b8d

.field public static final SEAT_FORE_AFT_MOVE:I = 0x15400b86

.field public static final SEAT_FORE_AFT_POS:I = 0x15400b85

.field public static final SEAT_HEADREST_ANGLE_MOVE:I = 0x15400b98

.field public static final SEAT_HEADREST_ANGLE_POS:I = 0x15400b97

.field public static final SEAT_HEADREST_FORE_AFT_MOVE:I = 0x15400b9a

.field public static final SEAT_HEADREST_FORE_AFT_POS:I = 0x15400b99

.field public static final SEAT_HEADREST_HEIGHT_MOVE:I = 0x15400b96

.field public static final SEAT_HEADREST_HEIGHT_POS:I = 0x11400b95

.field public static final SEAT_HEIGHT_MOVE:I = 0x15400b8c

.field public static final SEAT_HEIGHT_POS:I = 0x15400b8b

.field public static final SEAT_LUMBAR_FORE_AFT_MOVE:I = 0x15400b92

.field public static final SEAT_LUMBAR_FORE_AFT_POS:I = 0x15400b91

.field public static final SEAT_LUMBAR_SIDE_SUPPORT_MOVE:I = 0x15400b94

.field public static final SEAT_LUMBAR_SIDE_SUPPORT_POS:I = 0x15400b93

.field public static final SEAT_MEMORY_SELECT:I = 0x15400b80

.field public static final SEAT_MEMORY_SET:I = 0x15400b81

.field public static final SEAT_OCCUPANCY:I = 0x15400bb0

.field public static final SEAT_TILT_MOVE:I = 0x15400b90

.field public static final SEAT_TILT_POS:I = 0x15400b8f

.field public static final SWITCH_USER:I = 0x11e00f08

.field public static final TIRE_PRESSURE:I = 0x17600309

.field public static final TIRE_PRESSURE_DISPLAY_UNITS:I = 0x11400602
    .annotation build Landroid/annotation/RequiresPermission$Read;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.READ_CAR_DISPLAY_UNITS"
        .end subannotation
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission$Write;
        value = .subannotation Landroid/annotation/RequiresPermission;
            allOf = {
                "android.car.permission.CONTROL_CAR_DISPLAY_UNITS",
                "android.car.permission.CAR_VENDOR_EXTENSION"
            }
        .end subannotation
    .end annotation
.end field

.field public static final TRACTION_CONTROL_ACTIVE:I = 0x1120040b

.field public static final TURN_SIGNAL_STATE:I = 0x11400408

.field public static final USER_IDENTIFICATION_ASSOCIATION:I = 0x11e00f0b

.field public static final VEHICLE_MAP_SERVICE:I = 0x11e00c00

.field public static final VEHICLE_SPEED_DISPLAY_UNITS:I = 0x11400604
    .annotation build Landroid/annotation/RequiresPermission$Read;
        value = .subannotation Landroid/annotation/RequiresPermission;
            value = "android.car.permission.READ_CAR_DISPLAY_UNITS"
        .end subannotation
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission$Write;
        value = .subannotation Landroid/annotation/RequiresPermission;
            allOf = {
                "android.car.permission.CONTROL_CAR_DISPLAY_UNITS",
                "android.car.permission.CAR_VENDOR_EXTENSION"
            }
        .end subannotation
    .end annotation
.end field

.field public static final WHEEL_TICK:I = 0x11510306

.field public static final WINDOW_LOCK:I = 0x13200bc4

.field public static final WINDOW_MOVE:I = 0x13400bc1

.field public static final WINDOW_POS:I = 0x13400bc0


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static toString(I)Ljava/lang/String;
    .locals 2

    sparse-switch p0, :sswitch_data_0

    .line 1342
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_0
    const-string p0, "TIRE_PRESSURE"

    return-object p0

    :sswitch_1
    const-string p0, "DOOR_MOVE"

    return-object p0

    :sswitch_2
    const-string p0, "DOOR_POS"

    return-object p0

    :sswitch_3
    const-string p0, "DOOR_LOCK"

    return-object p0

    :sswitch_4
    const-string p0, "HVAC_TEMPERATURE_SET"

    return-object p0

    :sswitch_5
    const-string p0, "HVAC_TEMPERATURE_CURRENT"

    return-object p0

    :sswitch_6
    const-string p0, "HVAC_FAN_DIRECTION_AVAILABLE"

    return-object p0

    :sswitch_7
    const-string p0, "READING_LIGHTS_SWITCH"

    return-object p0

    :sswitch_8
    const-string p0, "READING_LIGHTS_STATE"

    return-object p0

    :sswitch_9
    const-string p0, "SEAT_OCCUPANCY"

    return-object p0

    :sswitch_a
    const-string p0, "SEAT_HEADREST_FORE_AFT_MOVE"

    return-object p0

    :sswitch_b
    const-string p0, "SEAT_HEADREST_FORE_AFT_POS"

    return-object p0

    :sswitch_c
    const-string p0, "SEAT_HEADREST_ANGLE_MOVE"

    return-object p0

    :sswitch_d
    const-string p0, "SEAT_HEADREST_ANGLE_POS"

    return-object p0

    :sswitch_e
    const-string p0, "SEAT_HEADREST_HEIGHT_MOVE"

    return-object p0

    :sswitch_f
    const-string p0, "SEAT_LUMBAR_SIDE_SUPPORT_MOVE"

    return-object p0

    :sswitch_10
    const-string p0, "SEAT_LUMBAR_SIDE_SUPPORT_POS"

    return-object p0

    :sswitch_11
    const-string p0, "SEAT_LUMBAR_FORE_AFT_MOVE"

    return-object p0

    :sswitch_12
    const-string p0, "SEAT_LUMBAR_FORE_AFT_POS"

    return-object p0

    :sswitch_13
    const-string p0, "SEAT_TILT_MOVE"

    return-object p0

    :sswitch_14
    const-string p0, "SEAT_TILT_POS"

    return-object p0

    :sswitch_15
    const-string p0, "SEAT_DEPTH_MOVE"

    return-object p0

    :sswitch_16
    const-string p0, "SEAT_DEPTH_POS"

    return-object p0

    :sswitch_17
    const-string p0, "SEAT_HEIGHT_MOVE"

    return-object p0

    :sswitch_18
    const-string p0, "SEAT_HEIGHT_POS"

    return-object p0

    :sswitch_19
    const-string p0, "SEAT_BACKREST_ANGLE_2_MOVE"

    return-object p0

    :sswitch_1a
    const-string p0, "SEAT_BACKREST_ANGLE_2_POS"

    return-object p0

    :sswitch_1b
    const-string p0, "SEAT_BACKREST_ANGLE_1_MOVE"

    return-object p0

    :sswitch_1c
    const-string p0, "SEAT_BACKREST_ANGLE_1_POS"

    return-object p0

    :sswitch_1d
    const-string p0, "SEAT_FORE_AFT_MOVE"

    return-object p0

    :sswitch_1e
    const-string p0, "SEAT_FORE_AFT_POS"

    return-object p0

    :sswitch_1f
    const-string p0, "SEAT_BELT_HEIGHT_MOVE"

    return-object p0

    :sswitch_20
    const-string p0, "SEAT_BELT_HEIGHT_POS"

    return-object p0

    :sswitch_21
    const-string p0, "SEAT_MEMORY_SET"

    return-object p0

    :sswitch_22
    const-string p0, "SEAT_MEMORY_SELECT"

    return-object p0

    :sswitch_23
    const-string p0, "HVAC_SEAT_VENTILATION"

    return-object p0

    :sswitch_24
    const-string p0, "HVAC_ACTUAL_FAN_SPEED_RPM"

    return-object p0

    :sswitch_25
    const-string p0, "HVAC_SEAT_TEMPERATURE"

    return-object p0

    :sswitch_26
    const-string p0, "HVAC_FAN_DIRECTION"

    return-object p0

    :sswitch_27
    const-string p0, "HVAC_FAN_SPEED"

    return-object p0

    :sswitch_28
    const-string p0, "INFO_DRIVER_SEAT"

    return-object p0

    :sswitch_29
    const-string p0, "SEAT_BELT_BUCKLED"

    return-object p0

    :sswitch_2a
    const-string p0, "HVAC_AUTO_RECIRC_ON"

    return-object p0

    :sswitch_2b
    const-string p0, "HVAC_POWER_ON"

    return-object p0

    :sswitch_2c
    const-string p0, "HVAC_AUTO_ON"

    return-object p0

    :sswitch_2d
    const-string p0, "HVAC_DUAL_ON"

    return-object p0

    :sswitch_2e
    const-string p0, "HVAC_RECIRC_ON"

    return-object p0

    :sswitch_2f
    const-string p0, "HVAC_MAX_DEFROST_ON"

    return-object p0

    :sswitch_30
    const-string p0, "HVAC_MAX_AC_ON"

    return-object p0

    :sswitch_31
    const-string p0, "HVAC_AC_ON"

    return-object p0

    :sswitch_32
    const-string p0, "MIRROR_Y_MOVE"

    return-object p0

    :sswitch_33
    const-string p0, "MIRROR_Y_POS"

    return-object p0

    :sswitch_34
    const-string p0, "MIRROR_Z_MOVE"

    return-object p0

    :sswitch_35
    const-string p0, "MIRROR_Z_POS"

    return-object p0

    :sswitch_36
    const-string p0, "HVAC_SIDE_MIRROR_HEAT"

    return-object p0

    :sswitch_37
    const-string p0, "WINDOW_MOVE"

    return-object p0

    :sswitch_38
    const-string p0, "WINDOW_POS"

    return-object p0

    :sswitch_39
    const-string p0, "WINDOW_LOCK"

    return-object p0

    :sswitch_3a
    const-string p0, "HVAC_ELECTRIC_DEFROSTER_ON"

    return-object p0

    :sswitch_3b
    const-string p0, "HVAC_DEFROSTER"

    return-object p0

    :sswitch_3c
    const-string p0, "USER_IDENTIFICATION_ASSOCIATION"

    return-object p0

    :sswitch_3d
    const-string p0, "REMOVE_USER"

    return-object p0

    :sswitch_3e
    const-string p0, "CREATE_USER"

    return-object p0

    :sswitch_3f
    const-string p0, "SWITCH_USER"

    return-object p0

    :sswitch_40
    const-string p0, "INITIAL_USER_INFO"

    return-object p0

    :sswitch_41
    const-string p0, "OBD2_FREEZE_FRAME_CLEAR"

    return-object p0

    :sswitch_42
    const-string p0, "OBD2_FREEZE_FRAME_INFO"

    return-object p0

    :sswitch_43
    const-string p0, "OBD2_FREEZE_FRAME"

    return-object p0

    :sswitch_44
    const-string p0, "OBD2_LIVE_FRAME"

    return-object p0

    :sswitch_45
    const-string p0, "VEHICLE_MAP_SERVICE"

    return-object p0

    :sswitch_46
    const-string p0, "ENV_OUTSIDE_TEMPERATURE"

    return-object p0

    :sswitch_47
    const-string p0, "EV_BATTERY_INSTANTANEOUS_CHARGE_RATE"

    return-object p0

    :sswitch_48
    const-string p0, "EV_BATTERY_LEVEL"

    return-object p0

    :sswitch_49
    const-string p0, "RANGE_REMAINING"

    return-object p0

    :sswitch_4a
    const-string p0, "FUEL_LEVEL"

    return-object p0

    :sswitch_4b
    const-string p0, "ENGINE_RPM"

    return-object p0

    :sswitch_4c
    const-string p0, "ENGINE_OIL_TEMP"

    return-object p0

    :sswitch_4d
    const-string p0, "ENGINE_COOLANT_TEMP"

    return-object p0

    :sswitch_4e
    const-string p0, "PERF_REAR_STEERING_ANGLE"

    return-object p0

    :sswitch_4f
    const-string p0, "PERF_STEERING_ANGLE"

    return-object p0

    :sswitch_50
    const-string p0, "PERF_VEHICLE_SPEED_DISPLAY"

    return-object p0

    :sswitch_51
    const-string p0, "PERF_VEHICLE_SPEED"

    return-object p0

    :sswitch_52
    const-string p0, "PERF_ODOMETER"

    return-object p0

    :sswitch_53
    const-string p0, "INFO_EV_BATTERY_CAPACITY"

    return-object p0

    :sswitch_54
    const-string p0, "INFO_FUEL_CAPACITY"

    return-object p0

    :sswitch_55
    const-string p0, "WHEEL_TICK"

    return-object p0

    :sswitch_56
    const-string p0, "HW_KEY_INPUT"

    return-object p0

    :sswitch_57
    const-string p0, "AP_POWER_STATE_REPORT"

    return-object p0

    :sswitch_58
    const-string p0, "AP_POWER_STATE_REQ"

    return-object p0

    :sswitch_59
    const-string p0, "INFO_MULTI_EV_PORT_LOCATIONS"

    return-object p0

    :sswitch_5a
    const-string p0, "INFO_EXTERIOR_DIMENSIONS"

    return-object p0

    :sswitch_5b
    const-string p0, "INFO_EV_CONNECTOR_TYPE"

    return-object p0

    :sswitch_5c
    const-string p0, "INFO_FUEL_TYPE"

    return-object p0

    :sswitch_5d
    const-string p0, "CABIN_LIGHTS_SWITCH"

    return-object p0

    :sswitch_5e
    const-string p0, "CABIN_LIGHTS_STATE"

    return-object p0

    :sswitch_5f
    const-string p0, "HAZARD_LIGHTS_SWITCH"

    return-object p0

    :sswitch_60
    const-string p0, "FOG_LIGHTS_SWITCH"

    return-object p0

    :sswitch_61
    const-string p0, "HIGH_BEAM_LIGHTS_SWITCH"

    return-object p0

    :sswitch_62
    const-string p0, "HEADLIGHTS_SWITCH"

    return-object p0

    :sswitch_63
    const-string p0, "HAZARD_LIGHTS_STATE"

    return-object p0

    :sswitch_64
    const-string p0, "FOG_LIGHTS_STATE"

    return-object p0

    :sswitch_65
    const-string p0, "HIGH_BEAM_LIGHTS_STATE"

    return-object p0

    :sswitch_66
    const-string p0, "HEADLIGHTS_STATE"

    return-object p0

    :sswitch_67
    const-string p0, "SEAT_HEADREST_HEIGHT_POS"

    return-object p0

    :sswitch_68
    const-string p0, "DISPLAY_BRIGHTNESS"

    return-object p0

    :sswitch_69
    const-string p0, "AP_POWER_BOOTUP_REASON"

    return-object p0

    :sswitch_6a
    const-string p0, "VEHICLE_SPEED_DISPLAY_UNITS"

    return-object p0

    :sswitch_6b
    const-string p0, "EV_BATTERY_DISPLAY_UNITS"

    return-object p0

    :sswitch_6c
    const-string p0, "TIRE_PRESSURE_DISPLAY_UNITS"

    return-object p0

    :sswitch_6d
    const-string p0, "FUEL_VOLUME_DISPLAY_UNITS"

    return-object p0

    :sswitch_6e
    const-string p0, "DISTANCE_DISPLAY_UNITS"

    return-object p0

    :sswitch_6f
    const-string p0, "HVAC_TEMPERATURE_DISPLAY_UNITS"

    return-object p0

    :sswitch_70
    const-string p0, "HVAC_STEERING_WHEEL_HEAT"

    return-object p0

    :sswitch_71
    const-string p0, "IGNITION_STATE"

    return-object p0

    :sswitch_72
    const-string p0, "TURN_SIGNAL_STATE"

    return-object p0

    :sswitch_73
    const-string p0, "CURRENT_GEAR"

    return-object p0

    :sswitch_74
    const-string p0, "GEAR_SELECTION"

    return-object p0

    :sswitch_75
    const-string p0, "ENGINE_OIL_LEVEL"

    return-object p0

    :sswitch_76
    const-string p0, "INFO_EV_PORT_LOCATION"

    return-object p0

    :sswitch_77
    const-string p0, "INFO_FUEL_DOOR_LOCATION"

    return-object p0

    :sswitch_78
    const-string p0, "INFO_MODEL_YEAR"

    return-object p0

    :sswitch_79
    const-string p0, "MIRROR_FOLD"

    return-object p0

    :sswitch_7a
    const-string p0, "MIRROR_LOCK"

    return-object p0

    :sswitch_7b
    const-string p0, "FUEL_CONSUMPTION_UNITS_DISTANCE_OVER_VOLUME"

    return-object p0

    :sswitch_7c
    const-string p0, "TRACTION_CONTROL_ACTIVE"

    return-object p0

    :sswitch_7d
    const-string p0, "ABS_ACTIVE"

    return-object p0

    :sswitch_7e
    const-string p0, "NIGHT_MODE"

    return-object p0

    :sswitch_7f
    const-string p0, "FUEL_LEVEL_LOW"

    return-object p0

    :sswitch_80
    const-string p0, "PARKING_BRAKE_AUTO_APPLY"

    return-object p0

    :sswitch_81
    const-string p0, "PARKING_BRAKE_ON"

    return-object p0

    :sswitch_82
    const-string p0, "EV_CHARGE_PORT_CONNECTED"

    return-object p0

    :sswitch_83
    const-string p0, "EV_CHARGE_PORT_OPEN"

    return-object p0

    :sswitch_84
    const-string p0, "FUEL_DOOR_OPEN"

    return-object p0

    :sswitch_85
    const-string p0, "INFO_MODEL"

    return-object p0

    :sswitch_86
    const-string p0, "INFO_MAKE"

    return-object p0

    :sswitch_87
    const-string p0, "INFO_VIN"

    return-object p0

    :sswitch_88
    const-string p0, "INVALID"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_88
        0x11100100 -> :sswitch_87
        0x11100101 -> :sswitch_86
        0x11100102 -> :sswitch_85
        0x11200308 -> :sswitch_84
        0x1120030a -> :sswitch_83
        0x1120030b -> :sswitch_82
        0x11200402 -> :sswitch_81
        0x11200403 -> :sswitch_80
        0x11200405 -> :sswitch_7f
        0x11200407 -> :sswitch_7e
        0x1120040a -> :sswitch_7d
        0x1120040b -> :sswitch_7c
        0x11200604 -> :sswitch_7b
        0x11200b44 -> :sswitch_7a
        0x11200b45 -> :sswitch_79
        0x11400103 -> :sswitch_78
        0x11400108 -> :sswitch_77
        0x11400109 -> :sswitch_76
        0x11400303 -> :sswitch_75
        0x11400400 -> :sswitch_74
        0x11400401 -> :sswitch_73
        0x11400408 -> :sswitch_72
        0x11400409 -> :sswitch_71
        0x1140050d -> :sswitch_70
        0x1140050e -> :sswitch_6f
        0x11400600 -> :sswitch_6e
        0x11400601 -> :sswitch_6d
        0x11400602 -> :sswitch_6c
        0x11400603 -> :sswitch_6b
        0x11400604 -> :sswitch_6a
        0x11400a02 -> :sswitch_69
        0x11400a03 -> :sswitch_68
        0x11400b95 -> :sswitch_67
        0x11400e00 -> :sswitch_66
        0x11400e01 -> :sswitch_65
        0x11400e02 -> :sswitch_64
        0x11400e03 -> :sswitch_63
        0x11400e10 -> :sswitch_62
        0x11400e11 -> :sswitch_61
        0x11400e12 -> :sswitch_60
        0x11400e13 -> :sswitch_5f
        0x11400f01 -> :sswitch_5e
        0x11400f02 -> :sswitch_5d
        0x11410105 -> :sswitch_5c
        0x11410107 -> :sswitch_5b
        0x1141010b -> :sswitch_5a
        0x1141010c -> :sswitch_59
        0x11410a00 -> :sswitch_58
        0x11410a01 -> :sswitch_57
        0x11410a10 -> :sswitch_56
        0x11510306 -> :sswitch_55
        0x11600104 -> :sswitch_54
        0x11600106 -> :sswitch_53
        0x11600204 -> :sswitch_52
        0x11600207 -> :sswitch_51
        0x11600208 -> :sswitch_50
        0x11600209 -> :sswitch_4f
        0x11600210 -> :sswitch_4e
        0x11600301 -> :sswitch_4d
        0x11600304 -> :sswitch_4c
        0x11600305 -> :sswitch_4b
        0x11600307 -> :sswitch_4a
        0x11600308 -> :sswitch_49
        0x11600309 -> :sswitch_48
        0x1160030c -> :sswitch_47
        0x11600703 -> :sswitch_46
        0x11e00c00 -> :sswitch_45
        0x11e00d00 -> :sswitch_44
        0x11e00d01 -> :sswitch_43
        0x11e00d02 -> :sswitch_42
        0x11e00d03 -> :sswitch_41
        0x11e00f07 -> :sswitch_40
        0x11e00f08 -> :sswitch_3f
        0x11e00f09 -> :sswitch_3e
        0x11e00f0a -> :sswitch_3d
        0x11e00f0b -> :sswitch_3c
        0x13200504 -> :sswitch_3b
        0x13200514 -> :sswitch_3a
        0x13200bc4 -> :sswitch_39
        0x13400bc0 -> :sswitch_38
        0x13400bc1 -> :sswitch_37
        0x1440050c -> :sswitch_36
        0x14400b40 -> :sswitch_35
        0x14400b41 -> :sswitch_34
        0x14400b42 -> :sswitch_33
        0x14400b43 -> :sswitch_32
        0x15200505 -> :sswitch_31
        0x15200506 -> :sswitch_30
        0x15200507 -> :sswitch_2f
        0x15200508 -> :sswitch_2e
        0x15200509 -> :sswitch_2d
        0x1520050a -> :sswitch_2c
        0x15200510 -> :sswitch_2b
        0x15200512 -> :sswitch_2a
        0x15200b82 -> :sswitch_29
        0x1540010a -> :sswitch_28
        0x15400500 -> :sswitch_27
        0x15400501 -> :sswitch_26
        0x1540050b -> :sswitch_25
        0x1540050f -> :sswitch_24
        0x15400513 -> :sswitch_23
        0x15400b80 -> :sswitch_22
        0x15400b81 -> :sswitch_21
        0x15400b83 -> :sswitch_20
        0x15400b84 -> :sswitch_1f
        0x15400b85 -> :sswitch_1e
        0x15400b86 -> :sswitch_1d
        0x15400b87 -> :sswitch_1c
        0x15400b88 -> :sswitch_1b
        0x15400b89 -> :sswitch_1a
        0x15400b8a -> :sswitch_19
        0x15400b8b -> :sswitch_18
        0x15400b8c -> :sswitch_17
        0x15400b8d -> :sswitch_16
        0x15400b8e -> :sswitch_15
        0x15400b8f -> :sswitch_14
        0x15400b90 -> :sswitch_13
        0x15400b91 -> :sswitch_12
        0x15400b92 -> :sswitch_11
        0x15400b93 -> :sswitch_10
        0x15400b94 -> :sswitch_f
        0x15400b96 -> :sswitch_e
        0x15400b97 -> :sswitch_d
        0x15400b98 -> :sswitch_c
        0x15400b99 -> :sswitch_b
        0x15400b9a -> :sswitch_a
        0x15400bb0 -> :sswitch_9
        0x15400f03 -> :sswitch_8
        0x15400f04 -> :sswitch_7
        0x15410511 -> :sswitch_6
        0x15600502 -> :sswitch_5
        0x15600503 -> :sswitch_4
        0x16200b02 -> :sswitch_3
        0x16400b00 -> :sswitch_2
        0x16400b01 -> :sswitch_1
        0x17600309 -> :sswitch_0
    .end sparse-switch
.end method
