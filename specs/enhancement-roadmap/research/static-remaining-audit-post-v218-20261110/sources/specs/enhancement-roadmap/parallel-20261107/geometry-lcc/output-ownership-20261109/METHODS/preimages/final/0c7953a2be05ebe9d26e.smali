.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 185
    iget-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 186
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 187
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 188
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 189
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 190
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 191
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 192
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 193
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 194
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 195
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 196
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 197
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 198
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 199
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 200
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 201
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 202
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 203
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 204
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 205
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 206
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 207
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 208
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 209
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 210
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 211
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 212
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 213
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 214
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 215
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 216
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 217
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 218
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 219
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    return-void
.end method
