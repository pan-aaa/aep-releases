.class public Lcom/android/car/unity/bean/EnvironmentData;
.super Ljava/lang/Object;
.source "EnvironmentData.java"


# instance fields
.field public brakeLightStatus:[B

.field public carLightStatus:[B

.field public heading:[F

.field public height:[F

.field public id:[I

.field public isHighlight:[I

.field private laneColor:[B

.field private laneEndX:[F

.field private laneEndY:[F

.field private laneEquationC0:[F

.field private laneEquationC1:[F

.field private laneEquationC2:[F

.field private laneEquationC3:[F

.field private laneID:[B

.field private laneLineWidth:[F

.field private laneStartX:[F

.field private laneStartY:[F

.field private laneState:[B

.field private laneType:[B

.field private laneWidth:[F

.field public length:[F

.field private s_id:[I

.field private s_type:[B

.field public s_x:[F

.field public s_y:[F

.field public s_z:[F

.field public type:[B

.field public width:[F

.field public x:[F

.field public y:[F

.field public z:[F


# direct methods
.method public constructor <init>(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .locals 8

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->laneData:Lap_datatype_package/datatypes/ics/IDT_LaneDataProperties_Array;

    iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_LaneDataProperties_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;

    .line 53
    array-length v1, v0

    .line 54
    new-array v2, v1, [B

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneState:[B

    .line 55
    new-array v2, v1, [B

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneColor:[B

    .line 56
    new-array v2, v1, [B

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneType:[B

    .line 57
    new-array v2, v1, [B

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneID:[B

    .line 58
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEquationC0:[F

    .line 59
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEquationC1:[F

    .line 60
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEquationC2:[F

    .line 61
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEquationC3:[F

    .line 62
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneWidth:[F

    .line 63
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneLineWidth:[F

    .line 64
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneStartX:[F

    .line 65
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneStartY:[F

    .line 66
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEndX:[F

    .line 67
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEndY:[F

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    .line 69
    aget-object v4, v0, v3

    .line 70
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneState:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_state:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 71
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneColor:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_color:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 72
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneType:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_type:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 73
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneID:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_ID:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 74
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEquationC0:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C0:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 75
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEquationC1:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C1:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 76
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEquationC2:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C2:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 77
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEquationC3:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C3:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 78
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneWidth:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->laneWidth:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 79
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneLineWidth:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->laneLineWidth:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 80
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneStartX:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_start_X:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 81
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneStartY:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_start_Y:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 82
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEndX:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_end_X:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 83
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->laneEndY:[F

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_end_Y:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 86
    :cond_0
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->dynamicSRData:Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Array;

    iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;

    .line 87
    array-length v1, v0

    .line 88
    new-array v3, v1, [I

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->id:[I

    .line 89
    new-array v3, v1, [B

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->type:[B

    .line 90
    new-array v3, v1, [B

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->brakeLightStatus:[B

    .line 91
    new-array v3, v1, [B

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->carLightStatus:[B

    .line 92
    new-array v3, v1, [F

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->x:[F

    .line 93
    new-array v3, v1, [F

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->y:[F

    .line 94
    new-array v3, v1, [F

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->z:[F

    .line 95
    new-array v3, v1, [F

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->length:[F

    .line 96
    new-array v3, v1, [F

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->width:[F

    .line 97
    new-array v3, v1, [F

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->height:[F

    .line 98
    new-array v3, v1, [F

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->heading:[F

    .line 99
    new-array v3, v1, [I

    iput-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->isHighlight:[I

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_1

    .line 101
    aget-object v4, v0, v3

    .line 102
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->id:[I

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->id:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v5, v3

    .line 103
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->type:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->type:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 104
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->brakeLightStatus:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->brakeLightStatus:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 105
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->carLightStatus:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->carLightStatus:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 106
    iget-object v5, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    .line 107
    iget-object v6, p0, Lcom/android/car/unity/bean/EnvironmentData;->x:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 108
    iget-object v6, p0, Lcom/android/car/unity/bean/EnvironmentData;->y:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 109
    iget-object v6, p0, Lcom/android/car/unity/bean/EnvironmentData;->z:[F

    iget-object v5, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Z:Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    aput v5, v6, v3

    .line 110
    iget-object v5, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->obSize:Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;

    .line 111
    iget-object v6, p0, Lcom/android/car/unity/bean/EnvironmentData;->length:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_length:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 112
    iget-object v6, p0, Lcom/android/car/unity/bean/EnvironmentData;->width:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_width:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 113
    iget-object v6, p0, Lcom/android/car/unity/bean/EnvironmentData;->height:[F

    iget-object v5, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_height:Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    aput v5, v6, v3

    .line 114
    iget-object v5, p0, Lcom/android/car/unity/bean/EnvironmentData;->isHighlight:[I

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->isHighlight:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 117
    :cond_1
    iget-object p1, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->staticSRData:Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Array;

    iget-object p1, p1, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;

    .line 118
    array-length v0, p1

    .line 119
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/car/unity/bean/EnvironmentData;->s_id:[I

    .line 120
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/android/car/unity/bean/EnvironmentData;->s_type:[B

    .line 121
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/android/car/unity/bean/EnvironmentData;->s_x:[F

    .line 122
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/android/car/unity/bean/EnvironmentData;->s_y:[F

    .line 123
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/android/car/unity/bean/EnvironmentData;->s_z:[F

    :goto_2
    if-ge v2, v0, :cond_2

    .line 125
    aget-object v1, p1, v2

    .line 126
    iget-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->s_id:[I

    iget-object v4, v1, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->id:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v3, v2

    .line 127
    iget-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->s_type:[B

    iget-object v4, v1, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->type:Ljava/lang/Byte;

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    aput-byte v4, v3, v2

    .line 128
    iget-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->s_x:[F

    iget-object v4, v1, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v3, v2

    .line 129
    iget-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->s_y:[F

    iget-object v4, v1, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v3, v2

    .line 130
    iget-object v3, p0, Lcom/android/car/unity/bean/EnvironmentData;->s_z:[F

    iget-object v1, v1, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v1, v1, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Z:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    aput v1, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method
