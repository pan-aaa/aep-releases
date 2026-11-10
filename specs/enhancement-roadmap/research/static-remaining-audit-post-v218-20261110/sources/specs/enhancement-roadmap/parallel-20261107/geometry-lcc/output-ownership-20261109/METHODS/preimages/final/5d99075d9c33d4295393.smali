.method public setEnvironmentData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .registers 10

    .line 71
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->timestamp:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    .line 73
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->laneData:Lap_datatype_package/datatypes/ics/IDT_LaneDataProperties_Array;

    const/4 v1, 0x0

    if-eqz v0, :cond_e3

    iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_LaneDataProperties_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;

    if-eqz v0, :cond_e3

    .line 75
    array-length v2, v0

    .line 76
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    .line 77
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    .line 78
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    .line 79
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    .line 80
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    .line 81
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    .line 82
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    .line 83
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    .line 84
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    .line 85
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    .line 86
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    .line 87
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    .line 88
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    .line 89
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    move v3, v1

    :goto_4b
    if-ge v3, v2, :cond_e3

    .line 91
    aget-object v4, v0, v3

    .line 92
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_state:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 93
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_color:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 94
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_type:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 95
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_ID:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 96
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C0:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    if-nez v3, :cond_85

    sput v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLaneC0:F

    .line 97
    :cond_85
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C1:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 98
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C2:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 99
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C3:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 100
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->laneWidth:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 101
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->laneLineWidth:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 102
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_start_X:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 103
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_start_Y:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 104
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_end_X:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 105
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_end_Y:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_4b

    .line 108
    :cond_e3
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->dynamicSRData:Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Array;

    if-eqz v0, :cond_1a1

    iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;

    if-eqz v0, :cond_1a1

    .line 110
    array-length v2, v0

    .line 111
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    .line 112
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    .line 113
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    .line 114
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    .line 115
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    .line 116
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    .line 117
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    .line 118
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    .line 119
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    .line 120
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    .line 121
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    .line 122
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    move v3, v1

    :goto_11d
    if-ge v3, v2, :cond_1a1

    .line 124
    aget-object v4, v0, v3

    .line 125
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->id:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v5, v3

    .line 126
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->type:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 127
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->brakeLightStatus:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 128
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->carLightStatus:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 129
    iget-object v5, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    .line 130
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 131
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 132
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    iget-object v5, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Z:Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    aput v5, v6, v3

    .line 133
    iget-object v5, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->obSize:Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;

    .line 134
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_length:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 135
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_width:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 136
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    iget-object v5, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_height:Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    aput v5, v6, v3

    .line 137
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->heading:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 138
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->isHighlight:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_11d

    .line 142
    :cond_1a1
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->staticSRData:Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Array;

    if-eqz v0, :cond_1fe

    iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;

    if-eqz v0, :cond_1fe

    .line 144
    array-length v2, v0

    .line 145
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    .line 146
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    .line 147
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    .line 148
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    .line 149
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    move v3, v1

    :goto_1bf
    if-ge v3, v2, :cond_1fe

    .line 151
    aget-object v4, v0, v3

    .line 152
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->id:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v5, v3

    .line 153
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->type:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 154
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v6, v6, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 155
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v6, v6, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 156
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Z:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1bf

    .line 160
    :cond_1fe
    iget-object p1, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->decisionInfo:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_Array;

    if-eqz p1, :cond_26c

    iget-object p1, p1, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    if-eqz p1, :cond_26c

    .line 162
    array-length v0, p1

    .line 163
    new-array v2, v0, [F

    iput-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    .line 164
    new-array v2, v0, [F

    iput-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    .line 165
    new-array v2, v0, [F

    iput-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    new-array v2, v0, [F

    sput-object v2, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiX:[F

    new-array v2, v0, [F

    sput-object v2, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiY:[F

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiN:I

    const/4 v3, 0x0

    sput-boolean v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sUseDecisionInfo:Z

    :goto_220
    if-ge v1, v0, :cond_272

    .line 167
    aget-object v2, p1, v1

    if-lez v1, :cond_243

    .line 168
    iget-object v3, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    float-to-double v3, v3

    const-wide/16 v5, 0x0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_243

    iget-object v3, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_243

    goto :goto_269

    .line 171
    :cond_243
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    iget-object v4, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v3, v1

    sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiX:[F

    aput v4, v3, v1

    .line 172
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    iget-object v4, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v3, v1

    sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiY:[F

    aput v4, v3, v1

    .line 173
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    iget-object v2, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Z:Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    aput v2, v3, v1

    :goto_269
    add-int/lit8 v1, v1, 0x1

    goto :goto_220

    :cond_26c
    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sUseDecisionInfo:Z

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiN:I

    goto :goto_272

    :cond_272
    :goto_272
    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->makeDecisionPts()V

    invoke-static {}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ssLogGeom()V

    .line 399
    return-void
.end method
