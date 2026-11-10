.class public Lics/com/serialization/someip/SomeIPStreamReader;
.super Ljava/lang/Object;
.source "SomeIPStreamReader.java"


# instance fields
.field private byteBuf:Ljava/nio/ByteBuffer;

.field private capacity:Ljava/lang/Integer;

.field private lastStatus:I

.field private serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

.field private tabStr:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V
    .registers 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 38
    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    if-nez p1, :cond_11

    .line 47
    new-instance p1, Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-direct {p1}, Lics/com/serialization/someip/SomeIPTransformProperty;-><init>()V

    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    goto :goto_13

    .line 49
    :cond_11
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    :goto_13
    const/4 p1, 0x0

    .line 51
    iput p1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->lastStatus:I

    return-void
.end method

.method private push(I)I
    .registers 3

    .line 355
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 356
    invoke-direct {p0, p1}, Lics/com/serialization/someip/SomeIPStreamReader;->readLengthField(I)I

    move-result p1

    .line 357
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    return p1
.end method

.method private readLengthField(I)I
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_21

    :cond_4
    const/4 v0, 0x1

    if-ne v0, p1, :cond_e

    .line 366
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    goto :goto_21

    :cond_e
    const/4 v0, 0x2

    if-ne v0, p1, :cond_18

    .line 368
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    goto :goto_21

    :cond_18
    const/4 v0, 0x4

    if-ne v0, p1, :cond_22

    .line 370
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    :goto_21
    return p1

    .line 372
    :cond_22
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "lengthFieldSize must be 0|1|2|4"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public alignment()V
    .registers 3

    .line 332
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getAlignment()Lics/com/serialization/common/Alignment;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/Alignment;->getValue()I

    move-result v0

    .line 333
    sget-object v1, Lics/com/serialization/common/Alignment;->ALIGNMENT_8BIT:Lics/com/serialization/common/Alignment;

    invoke-virtual {v1}, Lics/com/serialization/common/Alignment;->getValue()I

    move-result v1

    if-le v0, v1, :cond_1f

    .line 334
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    rem-int/2addr v1, v0

    if-lez v1, :cond_1f

    sub-int/2addr v0, v1

    .line 336
    invoke-virtual {p0, v0}, Lics/com/serialization/someip/SomeIPStreamReader;->readPadding(I)V

    :cond_1f
    return-void
.end method

.method public fromBuffer([B)V
    .registers 3

    .line 56
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->lastStatus:I

    .line 58
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 59
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 60
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    return-void
.end method

.method public getIndex()I
    .registers 2

    .line 378
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    return v0
.end method

.method public getLastStatus()I
    .registers 2

    .line 351
    iget v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->lastStatus:I

    return v0
.end method

.method public readArrayListBegin()I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 185
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPTransformProperty;->getArrayLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v1

    invoke-virtual {v1}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_1b

    const/4 v0, 0x0

    return v0

    .line 188
    :cond_1b
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 189
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getArrayLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamReader;->push(I)I

    move-result v0

    .line 191
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    return v0
.end method

.method public readArrayListEnd(Z)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 198
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    if-eqz p1, :cond_e

    .line 202
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamReader;->alignment()V

    :cond_e
    return-void
.end method

.method public readBool()Z
    .registers 5

    .line 66
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x0

    if-le v0, v2, :cond_12

    return v3

    .line 69
    :cond_12
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 70
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    if-ne v0, v1, :cond_20

    goto :goto_21

    :cond_20
    move v1, v3

    :goto_21
    return v1
.end method

.method public readByte()B
    .registers 3

    .line 77
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_12

    const/4 v0, 0x0

    return v0

    .line 80
    :cond_12
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 81
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    return v0
.end method

.method public readDouble()D
    .registers 3

    .line 132
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_13

    const-wide/16 v0, 0x0

    return-wide v0

    .line 135
    :cond_13
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 136
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public readFixedArrayBegin()I
    .registers 4

    .line 208
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPTransformProperty;->getArrayLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v1

    invoke-virtual {v1}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_1b

    const/4 v0, 0x0

    return v0

    .line 211
    :cond_1b
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 212
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getArrayLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamReader;->push(I)I

    move-result v0

    .line 214
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    return v0
.end method

.method public readFixedArrayEnd()V
    .registers 3

    .line 220
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 221
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    :cond_11
    return-void
.end method

.method public readFloat()F
    .registers 3

    .line 121
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_12

    const/4 v0, 0x0

    return v0

    .line 124
    :cond_12
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 125
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v0

    return v0
.end method

.method public readInt()I
    .registers 3

    .line 99
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_12

    const/4 v0, 0x0

    return v0

    .line 102
    :cond_12
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 103
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    return v0
.end method

.method public readLong()J
    .registers 3

    .line 110
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_13

    const-wide/16 v0, 0x0

    return-wide v0

    .line 113
    :cond_13
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 114
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public readMapBegin()I
    .registers 4

    .line 250
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPTransformProperty;->getMapLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v1

    invoke-virtual {v1}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_1b

    const/4 v0, 0x0

    return v0

    .line 253
    :cond_1b
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 254
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getMapLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamReader;->push(I)I

    move-result v0

    .line 256
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    return v0
.end method

.method public readMapEnd(Z)V
    .registers 4

    .line 262
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    if-eqz p1, :cond_e

    .line 266
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamReader;->alignment()V

    :cond_e
    return-void
.end method

.method public readPadding(I)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p1, :cond_22

    .line 344
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 345
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "padding value: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_22
    return-void
.end method

.method public readShort()S
    .registers 3

    .line 88
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_12

    const/4 v0, 0x0

    return v0

    .line 91
    :cond_12
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 92
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    return v0
.end method

.method public readString(Z)Ljava/lang/String;
    .registers 9

    .line 148
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStringLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v1

    invoke-virtual {v1}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_1b

    const/4 p1, 0x0

    return-object p1

    .line 151
    :cond_1b
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 154
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStringLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v1

    invoke-virtual {v1}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v1

    invoke-direct {p0, v1}, Lics/com/serialization/someip/SomeIPStreamReader;->readLengthField(I)I

    move-result v1

    .line 155
    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v2}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStringEncoding()Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-static {v2}, Lics/com/serialization/common/StringBom;->getBom(Ljava/nio/charset/Charset;)Lics/com/serialization/common/StringBom;

    move-result-object v2

    invoke-virtual {v2}, Lics/com/serialization/common/StringBom;->getBytes()[B

    move-result-object v2

    .line 156
    iget-object v3, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v3}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStringEncoding()Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-static {v3}, Lics/com/serialization/common/StringTerminate;->getTerminates(Ljava/nio/charset/Charset;)Lics/com/serialization/common/StringTerminate;

    move-result-object v3

    invoke-virtual {v3}, Lics/com/serialization/common/StringTerminate;->getBytes()[B

    move-result-object v3

    .line 159
    array-length v4, v2

    array-length v5, v3

    add-int/2addr v4, v5

    if-lt v1, v4, :cond_9e

    .line 164
    iget-object v4, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-static {v4, v2}, Lics/com/serialization/common/StringBom;->checkBom(Ljava/nio/ByteBuffer;[B)Z

    move-result v4

    if-eqz v4, :cond_96

    .line 170
    new-instance v4, Ljava/lang/String;

    iget-object v5, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v5

    iget-object v6, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    array-length v2, v2

    sub-int v2, v1, v2

    array-length v3, v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v3}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStringEncoding()Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {v4, v5, v6, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 171
    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    iget-object v3, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v3}, Lics/com/serialization/someip/SomeIPTransformProperty;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 172
    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    add-int/2addr v0, v1

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStringLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v1

    invoke-virtual {v1}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    if-eqz p1, :cond_95

    .line 177
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamReader;->alignment()V

    :cond_95
    return-object v4

    .line 165
    :cond_96
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "incorrect bom encoding."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 160
    :cond_9e
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "insufficient data, Size: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Required size: >="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, v2

    array-length v2, v3

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public readStructBegin()Z
    .registers 3

    .line 272
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStructLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v1

    invoke-virtual {v1}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_1b

    const/4 v0, 0x0

    return v0

    .line 275
    :cond_1b
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 276
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStructLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamReader;->push(I)I

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    const/4 v0, 0x1

    return v0
.end method

.method public readStructEnd(Z)V
    .registers 4

    .line 284
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    if-eqz p1, :cond_e

    .line 288
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamReader;->alignment()V

    :cond_e
    return-void
.end method

.method public readVectorBegin()I
    .registers 4

    .line 228
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPTransformProperty;->getVectorLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v1

    invoke-virtual {v1}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->capacity:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_1b

    const/4 v0, 0x0

    return v0

    .line 231
    :cond_1b
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 232
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getVectorLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamReader;->push(I)I

    move-result v0

    .line 234
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    return v0
.end method

.method public readVectorEnd(Z)V
    .registers 4

    .line 240
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    if-eqz p1, :cond_e

    .line 244
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamReader;->alignment()V

    :cond_e
    return-void
.end method

.method public readWrapperBegin()Z
    .registers 3

    .line 294
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    const/4 v0, 0x1

    return v0
.end method

.method public readWrapperEnd(Z)V
    .registers 4

    .line 302
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamReader;->tabStr:Ljava/lang/String;

    if-eqz p1, :cond_e

    .line 305
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamReader;->alignment()V

    :cond_e
    return-void
.end method
