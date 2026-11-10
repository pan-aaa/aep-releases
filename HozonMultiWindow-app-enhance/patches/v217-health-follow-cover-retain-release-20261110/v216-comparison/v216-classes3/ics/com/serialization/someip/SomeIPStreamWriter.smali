.class public Lics/com/serialization/someip/SomeIPStreamWriter;
.super Ljava/lang/Object;
.source "SomeIPStreamWriter.java"


# instance fields
.field private buffer:[B

.field private byteBuf:Ljava/nio/ByteBuffer;

.field private lastPosition:Ljava/lang/Integer;

.field private lastStatus:I

.field private positionStack:Lics/com/serialization/common/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lics/com/serialization/common/Stack<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

.field private tabStr:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V
    .registers 3

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 44
    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    if-nez p1, :cond_11

    .line 54
    new-instance p1, Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-direct {p1}, Lics/com/serialization/someip/SomeIPTransformProperty;-><init>()V

    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    goto :goto_13

    .line 56
    :cond_11
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    :goto_13
    const/4 p1, 0x0

    .line 58
    iput p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastStatus:I

    const/16 p1, 0x100

    new-array p1, p1, [B

    .line 59
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->buffer:[B

    .line 60
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    .line 61
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 62
    new-instance p1, Lics/com/serialization/common/Stack;

    invoke-direct {p1}, Lics/com/serialization/common/Stack;-><init>()V

    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->positionStack:Lics/com/serialization/common/Stack;

    return-void
.end method

.method private AdjustByteBuffer(I)V
    .registers 5

    .line 135
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    if-eqz v0, :cond_13

    .line 137
    new-array p1, p1, [B

    .line 138
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->buffer:[B

    const/4 v2, 0x0

    invoke-static {v1, v2, p1, v2, v0}, Lics/com/runtime/utils/ByteConverter;->arraycopy([BI[BII)V

    .line 139
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->buffer:[B

    goto :goto_17

    .line 141
    :cond_13
    new-array p1, p1, [B

    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->buffer:[B

    .line 143
    :goto_17
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->buffer:[B

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    .line 144
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 145
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private calculateNewCapacity(I)I
    .registers 6

    const-string v0, "minNewCapacity"

    .line 106
    invoke-static {p1, v0}, Lics/com/runtime/utils/ObjectUtil;->checkPositiveOrZero(ILjava/lang/String;)I

    const v0, 0x7fffffff

    if-gt p1, v0, :cond_2b

    const/high16 v1, 0x400000

    if-ne p1, v1, :cond_f

    return v1

    :cond_f
    if-le p1, v1, :cond_1c

    .line 120
    div-int/2addr p1, v1

    mul-int/2addr p1, v1

    const v2, 0x7fbfffff

    if-le p1, v2, :cond_19

    goto :goto_1b

    :cond_19
    add-int v0, p1, v1

    :goto_1b
    return v0

    :cond_1c
    const/16 v1, 0x40

    .line 130
    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1}, Lics/com/runtime/utils/MathUtil;->findNextPositivePowerOfTwo(I)I

    move-result p1

    .line 131
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1

    .line 108
    :cond_2b
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 110
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v3

    const/4 p1, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, p1

    const-string p1, "minNewCapacity(%d) exceeds maxCapacity(%d)"

    .line 109
    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private final ensureWritable0(I)V
    .registers 10

    .line 83
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr v0, p1

    const/4 v1, 0x2

    const/4 v2, 0x3

    const-string v3, "currentPosition(%d) + minWritableBytes(%d) exceeds maxCapacity(%d)"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ltz v0, :cond_53

    const v6, 0x7fffffff

    if-gt v0, v6, :cond_2f

    if-ltz v0, :cond_18

    move p1, v4

    goto :goto_19

    :cond_18
    move p1, v5

    .line 94
    :goto_19
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    if-gt v0, v1, :cond_22

    goto :goto_23

    :cond_22
    move v4, v5

    :goto_23
    and-int/2addr p1, v4

    if-eqz p1, :cond_27

    return-void

    .line 99
    :cond_27
    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->calculateNewCapacity(I)I

    move-result p1

    .line 102
    invoke-direct {p0, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->AdjustByteBuffer(I)V

    return-void

    .line 90
    :cond_2f
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v7, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    .line 92
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v2, v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v1

    .line 91
    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 85
    :cond_53
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v6, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    .line 87
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v4

    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v1

    .line 86
    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private pop(I)I
    .registers 4

    .line 396
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastPosition:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    sub-int/2addr v0, p1

    .line 397
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastPosition:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v1, p1, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeLengthField(III)V

    .line 398
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->positionStack:Lics/com/serialization/common/Stack;

    invoke-virtual {p1}, Lics/com/serialization/common/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    iput-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastPosition:Ljava/lang/Integer;

    return v0
.end method

.method private push(I)V
    .registers 4

    .line 390
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->positionStack:Lics/com/serialization/common/Stack;

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastPosition:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lics/com/serialization/common/Stack;->push(Ljava/lang/Object;)V

    .line 391
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastPosition:Ljava/lang/Integer;

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 392
    invoke-direct {p0, v0, p1, v1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeLengthField(III)V

    return-void
.end method

.method private writeLengthField(III)V
    .registers 10

    .line 413
    invoke-virtual {p0, p2}, Lics/com/serialization/someip/SomeIPStreamWriter;->ensureWritable(I)V

    const-string v0, "Illegal lengthFieldSize, should be 1 or 2 or 4"

    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x1

    const-string v4, " byte, value: "

    const-string v5, "The lengthFieldSize: "

    if-gez p1, :cond_98

    if-nez p2, :cond_12

    goto/16 :goto_fc

    :cond_12
    if-ne v3, p2, :cond_3d

    .line 417
    invoke-static {p2, p3}, Lics/com/serialization/common/RangeValidate;->validate(II)Z

    move-result p1

    if-eqz p1, :cond_22

    .line 418
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    int-to-byte p2, p3

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    goto/16 :goto_fc

    .line 420
    :cond_22
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3d
    if-ne v2, p2, :cond_68

    .line 423
    invoke-static {p2, p3}, Lics/com/serialization/common/RangeValidate;->validate(II)Z

    move-result p1

    if-eqz p1, :cond_4d

    .line 424
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    int-to-short p2, p3

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    goto/16 :goto_fc

    .line 426
    :cond_4d
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_68
    if-ne v1, p2, :cond_92

    .line 429
    invoke-static {p2, p3}, Lics/com/serialization/common/RangeValidate;->validate(II)Z

    move-result p1

    if-eqz p1, :cond_77

    .line 430
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto/16 :goto_fc

    .line 432
    :cond_77
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 435
    :cond_92
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_98
    if-nez p2, :cond_9b

    goto :goto_fc

    :cond_9b
    if-ne v3, p2, :cond_c5

    .line 440
    invoke-static {p2, p3}, Lics/com/serialization/common/RangeValidate;->validate(II)Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 441
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    int-to-byte p3, p3

    invoke-virtual {p2, p1, p3}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    goto :goto_fc

    .line 443
    :cond_aa
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c5
    if-ne v2, p2, :cond_ef

    .line 446
    invoke-static {p2, p3}, Lics/com/serialization/common/RangeValidate;->validate(II)Z

    move-result v0

    if-eqz v0, :cond_d4

    .line 447
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    int-to-short p3, p3

    invoke-virtual {p2, p1, p3}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    goto :goto_fc

    .line 449
    :cond_d4
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_ef
    if-ne v1, p2, :cond_118

    .line 452
    invoke-static {p2, p3}, Lics/com/serialization/common/RangeValidate;->validate(II)Z

    move-result v0

    if-eqz v0, :cond_fd

    .line 453
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p2, p1, p3}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    :goto_fc
    return-void

    .line 455
    :cond_fd
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 458
    :cond_118
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public alignment()V
    .registers 4

    .line 370
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getAlignment()Lics/com/serialization/common/Alignment;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/Alignment;->getValue()I

    move-result v0

    .line 371
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    rem-int/2addr v1, v0

    .line 372
    sget-object v2, Lics/com/serialization/common/Alignment;->ALIGNMENT_8BIT:Lics/com/serialization/common/Alignment;

    invoke-virtual {v2}, Lics/com/serialization/common/Alignment;->getValue()I

    move-result v2

    if-le v0, v2, :cond_20

    if-lez v1, :cond_20

    sub-int/2addr v0, v1

    const/4 v1, -0x1

    .line 373
    invoke-virtual {p0, v0, v1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writePadding(IB)V

    :cond_20
    return-void
.end method

.method public ensureWritable(I)V
    .registers 3

    const-string v0, "minWritableBytes"

    .line 79
    invoke-static {p1, v0}, Lics/com/runtime/utils/ObjectUtil;->checkPositiveOrZero(ILjava/lang/String;)I

    invoke-direct {p0, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->ensureWritable0(I)V

    return-void
.end method

.method public getLastStatus()I
    .registers 2

    .line 386
    iget v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastStatus:I

    return v0
.end method

.method public toBuffer()[B
    .registers 4

    .line 68
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_16

    .line 69
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->buffer:[B

    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    .line 71
    :goto_17
    iput v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastStatus:I

    .line 72
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 73
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->positionStack:Lics/com/serialization/common/Stack;

    invoke-virtual {v1}, Lics/com/serialization/common/Stack;->clear()V

    return-object v0
.end method

.method public writeArrayListBegin()V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    .line 248
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getArrayLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->push(I)V

    return-void
.end method

.method public writeArrayListEnd(Z)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 254
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getArrayLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->pop(I)I

    .line 255
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    if-eqz p1, :cond_1b

    .line 258
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamWriter;->alignment()V

    :cond_1b
    return-void
.end method

.method public writeBool(Z)V
    .registers 3

    const/4 v0, 0x1

    .line 150
    invoke-virtual {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->ensureWritable(I)V

    int-to-byte p1, p1

    .line 153
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public writeByte(B)V
    .registers 3

    const/4 v0, 0x1

    .line 158
    invoke-virtual {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->ensureWritable(I)V

    .line 160
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public writeDouble(D)V
    .registers 4

    const/16 v0, 0x8

    .line 193
    invoke-virtual {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->ensureWritable(I)V

    .line 195
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public writeFixedArrayBegin()V
    .registers 3

    .line 265
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    .line 266
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getArrayLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->push(I)V

    return-void
.end method

.method public writeFixedArrayEnd()V
    .registers 3

    .line 271
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getArrayLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->pop(I)I

    .line 272
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    return-void
.end method

.method public writeFloat(F)V
    .registers 3

    const/4 v0, 0x4

    .line 186
    invoke-virtual {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->ensureWritable(I)V

    .line 188
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public writeInt(I)V
    .registers 3

    const/4 v0, 0x4

    .line 172
    invoke-virtual {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->ensureWritable(I)V

    .line 174
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public writeLong(J)V
    .registers 4

    const/16 v0, 0x8

    .line 179
    invoke-virtual {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->ensureWritable(I)V

    .line 181
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public writeMapBegin()V
    .registers 3

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    .line 298
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getMapLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->push(I)V

    return-void
.end method

.method public writeMapEnd(Z)V
    .registers 4

    .line 303
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getMapLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->pop(I)I

    .line 304
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    if-eqz p1, :cond_1b

    .line 307
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamWriter;->alignment()V

    :cond_1b
    return-void
.end method

.method public writePadding(IB)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p1, :cond_b

    .line 380
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_b
    return-void
.end method

.method public writeShort(S)V
    .registers 3

    const/4 v0, 0x2

    .line 165
    invoke-virtual {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->ensureWritable(I)V

    .line 167
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public writeString(Ljava/lang/String;Z)V
    .registers 9

    .line 215
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    .line 216
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStringEncoding()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 217
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStringEncoding()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-static {v0}, Lics/com/serialization/common/StringBom;->getBom(Ljava/nio/charset/Charset;)Lics/com/serialization/common/StringBom;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/StringBom;->getBytes()[B

    move-result-object v0

    .line 218
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStringEncoding()Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-static {v1}, Lics/com/serialization/common/StringTerminate;->getTerminates(Ljava/nio/charset/Charset;)Lics/com/serialization/common/StringTerminate;

    move-result-object v1

    invoke-virtual {v1}, Lics/com/serialization/common/StringTerminate;->getBytes()[B

    move-result-object v1

    const/4 v2, -0x1

    .line 221
    :try_start_2c
    iget-object v3, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v3}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStringLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v3

    invoke-virtual {v3}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v3

    array-length v4, v0

    array-length v5, p1

    add-int/2addr v4, v5

    array-length v5, v1

    add-int/2addr v4, v5

    invoke-direct {p0, v2, v3, v4}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeLengthField(III)V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_3e} :catch_3f

    goto :goto_5a

    :catch_3f
    move-exception v2

    .line 224
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "writeLengthFiled error, cause: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 228
    :goto_5a
    array-length v2, p1

    array-length v3, v0

    add-int/2addr v2, v3

    array-length v3, v1

    add-int/2addr v2, v3

    invoke-virtual {p0, v2}, Lics/com/serialization/someip/SomeIPStreamWriter;->ensureWritable(I)V

    .line 229
    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v2}, Lics/com/serialization/someip/SomeIPTransformProperty;->isImplementsLegacyString()Z

    move-result v2

    if-nez v2, :cond_7a

    .line 230
    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 231
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 232
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    goto :goto_7f

    .line 234
    :cond_7a
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    :goto_7f
    if-eqz p2, :cond_84

    .line 239
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamWriter;->alignment()V

    :cond_84
    return-void
.end method

.method public writeStructBegin()V
    .registers 3

    .line 314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    .line 315
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStructLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->push(I)V

    return-void
.end method

.method public writeStructEnd(Z)V
    .registers 4

    .line 320
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getStructLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->pop(I)I

    .line 321
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    if-eqz p1, :cond_1b

    .line 324
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamWriter;->alignment()V

    :cond_1b
    return-void
.end method

.method public writeUnionBegin(I)V
    .registers 4

    .line 348
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    .line 350
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getUnionLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->push(I)V

    .line 352
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getUnionTypeFieldSize()Lics/com/serialization/common/UnionTypeFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/UnionTypeFieldSize;->getValue()I

    move-result v0

    const/4 v1, -0x1

    invoke-direct {p0, v1, v0, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeLengthField(III)V

    return-void
.end method

.method public writeUnionEnd()V
    .registers 4

    .line 358
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamWriter;->alignment()V

    .line 359
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastPosition:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    .line 360
    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPTransformProperty;->getUnionLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v1

    invoke-virtual {v1}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    .line 361
    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPTransformProperty;->getUnionTypeFieldSize()Lics/com/serialization/common/UnionTypeFieldSize;

    move-result-object v1

    invoke-virtual {v1}, Lics/com/serialization/common/UnionTypeFieldSize;->getValue()I

    move-result v1

    sub-int/2addr v0, v1

    .line 362
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastPosition:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v2}, Lics/com/serialization/someip/SomeIPTransformProperty;->getUnionLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v2

    invoke-virtual {v2}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v2

    invoke-direct {p0, v1, v2, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeLengthField(III)V

    .line 363
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->positionStack:Lics/com/serialization/common/Stack;

    invoke-virtual {v0}, Lics/com/serialization/common/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastPosition:Ljava/lang/Integer;

    .line 365
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    return-void
.end method

.method public writeVectorBegin()V
    .registers 3

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    .line 281
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getVectorLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->push(I)V

    return-void
.end method

.method public writeVectorEnd(Z)V
    .registers 4

    .line 286
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->serializeProps:Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;->getVectorLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;

    move-result-object v0

    invoke-virtual {v0}, Lics/com/serialization/common/LengthFieldSize;->getValue()I

    move-result v0

    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->pop(I)I

    .line 287
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    if-eqz p1, :cond_1b

    .line 290
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamWriter;->alignment()V

    :cond_1b
    return-void
.end method

.method public writeWrapperBegin()V
    .registers 3

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->tabStr:Ljava/lang/String;

    const/4 v0, 0x0

    .line 332
    invoke-direct {p0, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->push(I)V

    return-void
.end method

.method public writeWrapperEnd(Z)V
    .registers 3

    .line 337
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastPosition:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 338
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->positionStack:Lics/com/serialization/common/Stack;

    invoke-virtual {v0}, Lics/com/serialization/common/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPStreamWriter;->lastPosition:Ljava/lang/Integer;

    if-eqz p1, :cond_19

    .line 341
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPStreamWriter;->alignment()V

    :cond_19
    return-void
.end method
