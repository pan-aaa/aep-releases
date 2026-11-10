.method public readFromParcel(Landroid/os/Parcel;)V
    .registers 4

    .line 223
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    .line 224
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    .line 225
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    .line 226
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    .line 227
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    .line 228
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    .line 229
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    .line 230
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    .line 231
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    .line 232
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    .line 233
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    .line 234
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    .line 235
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    .line 236
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    .line 237
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    .line 238
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    .line 239
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    .line 240
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    .line 241
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    .line 242
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    .line 243
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    .line 244
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    .line 245
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    .line 246
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    .line 247
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    .line 248
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    .line 249
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    .line 250
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    .line 251
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    .line 252
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    .line 253
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    .line 254
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    .line 255
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    .line 256
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    .line 257
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    return-void
.end method
