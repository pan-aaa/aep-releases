.method private static sample(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;Landroid/view/View;IIIII)V
    .registers 24

    .line 124
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p7

    iget v4, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->rows:I

    const/4 v5, 0x7

    if-lt v4, v5, :cond_e

    return-void

    .line 125
    :cond_e
    iget v4, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->rows:I

    add-int/lit8 v5, v4, 0x1

    iput v5, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->rows:I

    mul-int/lit16 v4, v4, 0x80

    .line 126
    iget-object v5, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    add-int/lit16 v6, v4, 0x80

    const-wide/high16 v7, -0x8000000000000000L

    invoke-static {v5, v4, v6, v7, v8}, Ljava/util/Arrays;->fill([JIIJ)V

    .line 127
    iget-object v5, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    .line 128
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    aput-wide v6, v5, v4

    add-int/lit8 v6, v4, 0x2

    int-to-long v7, v2

    aput-wide v7, v5, v6

    .line 130
    const/4 v6, 0x3

    const/4 v7, 0x1

    if-lt v2, v7, :cond_50

    if-gt v2, v6, :cond_50

    .line 131
    add-int/lit8 v2, v4, 0x3

    move/from16 v8, p4

    int-to-long v8, v8

    aput-wide v8, v5, v2

    add-int/lit8 v2, v4, 0x4

    move/from16 v8, p5

    int-to-long v8, v8

    aput-wide v8, v5, v2

    add-int/lit8 v2, v4, 0x5

    move/from16 v8, p6

    int-to-long v8, v8

    aput-wide v8, v5, v2

    .line 133
    if-eqz v3, :cond_4b

    if-ne v3, v7, :cond_50

    :cond_4b
    add-int/lit8 v2, v4, 0x6

    int-to-long v8, v3

    aput-wide v8, v5, v2

    .line 135
    :cond_50
    add-int/lit8 v2, v4, 0x38

    iget v3, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->coalesced:I

    int-to-long v8, v3

    aput-wide v8, v5, v2

    add-int/lit8 v2, v4, 0x39

    iget v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->failures:I

    int-to-long v8, v3

    aput-wide v8, v5, v2

    .line 136
    add-int/lit8 v2, v4, 0x7d

    iget-boolean v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->searchTruncated:Z

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x1

    if-eqz v3, :cond_6a

    move-wide v12, v10

    goto :goto_6b

    :cond_6a
    move-wide v12, v8

    :goto_6b
    aput-wide v12, v5, v2

    add-int/lit8 v2, v4, 0x7e

    aput-wide v10, v5, v2

    .line 137
    iget-object v1, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->target:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/SurfaceView;

    .line 138
    add-int/lit8 v2, v4, 0x7

    if-nez v1, :cond_7f

    move-wide v12, v8

    goto :goto_80

    :cond_7f
    move-wide v12, v10

    :goto_80
    aput-wide v12, v5, v2

    .line 139
    if-eqz v1, :cond_1eb

    .line 140
    add-int/lit8 v2, v4, 0x8

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getLeft()I

    move-result v3

    int-to-long v12, v3

    aput-wide v12, v5, v2

    add-int/lit8 v2, v4, 0x9

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getTop()I

    move-result v3

    int-to-long v12, v3

    aput-wide v12, v5, v2

    .line 141
    add-int/lit8 v2, v4, 0xa

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getRight()I

    move-result v3

    int-to-long v12, v3

    aput-wide v12, v5, v2

    add-int/lit8 v2, v4, 0xb

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getBottom()I

    move-result v3

    int-to-long v12, v3

    aput-wide v12, v5, v2

    .line 142
    iget-object v2, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    invoke-virtual {v1, v2}, Landroid/view/SurfaceView;->getLocationInWindow([I)V

    add-int/lit8 v2, v4, 0xc

    iget-object v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    const/4 v12, 0x0

    aget v3, v3, v12

    int-to-long v13, v3

    aput-wide v13, v5, v2

    add-int/lit8 v2, v4, 0xd

    iget-object v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    aget v3, v3, v7

    int-to-long v13, v3

    aput-wide v13, v5, v2

    .line 143
    iget-object v2, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    invoke-virtual {v1, v2}, Landroid/view/SurfaceView;->getLocationOnScreen([I)V

    add-int/lit8 v2, v4, 0xe

    iget-object v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    aget v3, v3, v12

    int-to-long v13, v3

    aput-wide v13, v5, v2

    add-int/lit8 v2, v4, 0xf

    iget-object v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    aget v3, v3, v7

    int-to-long v13, v3

    aput-wide v13, v5, v2

    .line 144
    add-int/lit8 v2, v4, 0x10

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getWidth()I

    move-result v3

    int-to-long v13, v3

    aput-wide v13, v5, v2

    add-int/lit8 v2, v4, 0x11

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHeight()I

    move-result v3

    int-to-long v13, v3

    aput-wide v13, v5, v2

    .line 145
    add-int/lit8 v2, v4, 0x12

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getVisibility()I

    move-result v3

    int-to-long v13, v3

    aput-wide v13, v5, v2

    add-int/lit8 v2, v4, 0x13

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getWindowVisibility()I

    move-result v3

    int-to-long v13, v3

    aput-wide v13, v5, v2

    .line 146
    add-int/lit8 v2, v4, 0x14

    invoke-virtual {v1}, Landroid/view/SurfaceView;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_105

    move-wide v13, v10

    goto :goto_106

    :cond_105
    move-wide v13, v8

    :goto_106
    aput-wide v13, v5, v2

    .line 147
    add-int/lit8 v2, v4, 0x15

    invoke-virtual {v1}, Landroid/view/SurfaceView;->isLayoutRequested()Z

    move-result v3

    if-eqz v3, :cond_112

    move-wide v13, v10

    goto :goto_113

    :cond_112
    move-wide v13, v8

    :goto_113
    aput-wide v13, v5, v2

    .line 148
    add-int/lit8 v2, v4, 0x16

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getClipToOutline()Z

    move-result v3

    if-eqz v3, :cond_11f

    move-wide v13, v10

    goto :goto_120

    :cond_11f
    move-wide v13, v8

    :goto_120
    aput-wide v13, v5, v2

    .line 149
    iget-object v2, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->clip:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/view/SurfaceView;->getClipBounds(Landroid/graphics/Rect;)Z

    move-result v2

    .line 150
    add-int/lit8 v3, v4, 0x3f

    if-eqz v2, :cond_12e

    move-wide v13, v10

    goto :goto_12f

    :cond_12e
    move-wide v13, v8

    :goto_12f
    aput-wide v13, v5, v3

    .line 151
    if-eqz v2, :cond_13a

    iget-object v2, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->clip:Landroid/graphics/Rect;

    add-int/lit8 v3, v4, 0x17

    invoke-static {v2, v5, v3}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->rect(Landroid/graphics/Rect;[JI)V

    .line 152
    :cond_13a
    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v2

    .line 153
    add-int/lit8 v3, v4, 0x1b

    if-eqz v2, :cond_14e

    invoke-virtual {v2}, Landroid/view/Surface;->isValid()Z

    move-result v2

    if-eqz v2, :cond_14e

    move-wide v13, v10

    goto :goto_14f

    :cond_14e
    move-wide v13, v8

    :goto_14f
    aput-wide v13, v5, v3

    .line 154
    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object v2

    .line 155
    if-eqz v2, :cond_16d

    add-int/lit8 v3, v4, 0x1c

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v13

    int-to-long v13, v13

    aput-wide v13, v5, v3

    add-int/lit8 v3, v4, 0x1d

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-long v13, v2

    aput-wide v13, v5, v3

    .line 156
    :cond_16d
    add-int/lit8 v2, v4, 0x1e

    .line 157
    move v3, v12

    :goto_170
    iget-object v13, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->fields:[Ljava/lang/reflect/Field;

    array-length v13, v13

    if-ge v3, v13, :cond_1b6

    .line 158
    invoke-static {v0, v3, v1}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->read(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;ILandroid/view/SurfaceView;)Ljava/lang/Object;

    move-result-object v13

    .line 159
    instance-of v14, v13, Landroid/graphics/Rect;

    if-eqz v14, :cond_183

    check-cast v13, Landroid/graphics/Rect;

    invoke-static {v13, v5, v2}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->rect(Landroid/graphics/Rect;[JI)V

    goto :goto_1a2

    .line 160
    :cond_183
    instance-of v14, v13, Ljava/lang/Boolean;

    if-eqz v14, :cond_195

    check-cast v13, Ljava/lang/Boolean;

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    if-eqz v13, :cond_191

    move-wide v13, v10

    goto :goto_192

    :cond_191
    move-wide v13, v8

    :goto_192
    aput-wide v13, v5, v2

    goto :goto_1a2

    .line 161
    :cond_195
    instance-of v14, v13, Ljava/lang/Integer;

    if-eqz v14, :cond_1a2

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    int-to-long v13, v13

    aput-wide v13, v5, v2

    .line 162
    :cond_1a2
    :goto_1a2
    const/4 v13, 0x2

    if-ge v3, v13, :cond_1a7

    const/4 v13, 0x4

    goto :goto_1a8

    :cond_1a7
    move v13, v7

    :goto_1a8
    add-int/2addr v2, v13

    .line 163
    add-int/lit8 v13, v4, 0x2d

    add-int/2addr v13, v3

    iget-object v14, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->cap:[B

    aget-byte v14, v14, v3

    int-to-long v14, v14

    aput-wide v14, v5, v13

    .line 157
    add-int/lit8 v3, v3, 0x1

    goto :goto_170

    .line 165
    :cond_1b6
    move v2, v12

    .line 166
    :goto_1b7
    if-eqz v1, :cond_1d8

    const/16 v3, 0xc

    if-ge v12, v3, :cond_1d8

    .line 167
    if-ge v2, v6, :cond_1c9

    add-int/lit8 v3, v4, 0x40

    mul-int/lit8 v13, v2, 0x14

    add-int/2addr v3, v13

    invoke-static {v1, v0, v5, v3}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->parent(Landroid/view/View;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;[JI)V

    add-int/lit8 v2, v2, 0x1

    .line 168
    :cond_1c9
    add-int/lit8 v12, v12, 0x1

    .line 169
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v3, v1, Landroid/view/View;

    if-eqz v3, :cond_1d6

    check-cast v1, Landroid/view/View;

    goto :goto_1d7

    :cond_1d6
    const/4 v1, 0x0

    .line 170
    :goto_1d7
    goto :goto_1b7

    .line 171
    :cond_1d8
    add-int/lit8 v0, v4, 0x36

    int-to-long v13, v12

    aput-wide v13, v5, v0

    add-int/lit8 v0, v4, 0x37

    int-to-long v13, v2

    aput-wide v13, v5, v0

    .line 172
    add-int/lit8 v0, v4, 0x7c

    if-gt v12, v2, :cond_1e8

    if-eqz v1, :cond_1e9

    :cond_1e8
    move-wide v8, v10

    :cond_1e9
    aput-wide v8, v5, v0

    .line 174
    :cond_1eb
    if-eqz p2, :cond_211

    .line 175
    add-int/lit8 v0, v4, 0x3b

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, v5, v0

    add-int/lit8 v0, v4, 0x3c

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, v5, v0

    .line 176
    add-int/lit8 v0, v4, 0x3d

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getRight()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, v5, v0

    add-int/lit8 v0, v4, 0x3e

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getBottom()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, v5, v0

    .line 178
    :cond_211
    add-int/2addr v4, v7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    aput-wide v0, v5, v4

    .line 179
    return-void
.end method
