.class public Lics/com/serialization/someip/SomeIPObjectOutput;
.super Lics/com/serialization/api/ObjectOutput;
.source "SomeIPObjectOutput.java"


# instance fields
.field private lastStatus:I

.field private writer:Lics/com/serialization/someip/SomeIPStreamWriter;


# direct methods
.method public constructor <init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Lics/com/serialization/api/ObjectOutput;-><init>()V

    .line 44
    new-instance v0, Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-direct {v0, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;-><init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    return-void
.end method

.method private writeWrapper(Ljava/lang/Object;Z)V
    .registers 8

    .line 224
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 227
    :try_start_4
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeWrapperBegin()V

    .line 229
    invoke-virtual {v0}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    .line 231
    invoke-static {v0}, Lics/com/runtime/utils/FieldUtil;->getOrderedField([Ljava/lang/reflect/Field;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 232
    :goto_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_40

    .line 233
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Field;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 234
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Field;

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3, v1}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    .line 235
    iget-object v3, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v3}, Lics/com/serialization/someip/SomeIPStreamWriter;->getLastStatus()I

    move-result v3
    :try_end_36
    .catch Ljava/lang/IllegalAccessException; {:try_start_4 .. :try_end_36} :catch_3c

    if-eqz v3, :cond_39

    goto :goto_40

    :cond_39
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :catch_3c
    move-exception p1

    .line 240
    invoke-virtual {p1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 242
    :cond_40
    :goto_40
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {p1, p2}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeWrapperEnd(Z)V

    return-void
.end method


# virtual methods
.method public serialize(Ljava/lang/Object;)[B
    .registers 5

    const-string v0, "ics_com_serialize"

    .line 49
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 50
    iput v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->lastStatus:I

    .line 51
    invoke-virtual {p0, p1, v0}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    .line 52
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->getLastStatus()I

    move-result p1

    .line 53
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPStreamWriter;->toBuffer()[B

    move-result-object v1

    .line 54
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 55
    iget v2, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->lastStatus:I

    if-nez v2, :cond_21

    if-nez p1, :cond_21

    return-object v1

    :cond_21
    new-array p1, v0, [B

    return-object p1
.end method

.method public write(Ljava/lang/Object;Z)V
    .registers 6

    const/4 v0, -0x1

    if-nez p1, :cond_d

    .line 248
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "Null Object"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 249
    iput v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->lastStatus:I

    return-void

    .line 253
    :cond_d
    instance-of v1, p1, Ljava/lang/Boolean;

    if-eqz v1, :cond_1e

    .line 254
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p2, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeBool(Z)V

    goto/16 :goto_124

    .line 255
    :cond_1e
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_2f

    .line 256
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    check-cast p1, Ljava/lang/Byte;

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    invoke-virtual {p2, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeByte(B)V

    goto/16 :goto_124

    .line 257
    :cond_2f
    instance-of v1, p1, Ljava/lang/Short;

    if-eqz v1, :cond_40

    .line 258
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    check-cast p1, Ljava/lang/Short;

    invoke-virtual {p1}, Ljava/lang/Short;->shortValue()S

    move-result p1

    invoke-virtual {p2, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeShort(S)V

    goto/16 :goto_124

    .line 259
    :cond_40
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_51

    .line 260
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p2, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeInt(I)V

    goto/16 :goto_124

    .line 261
    :cond_51
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_62

    .line 262
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeLong(J)V

    goto/16 :goto_124

    .line 263
    :cond_62
    instance-of v1, p1, Ljava/lang/Float;

    if-eqz v1, :cond_73

    .line 264
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p2, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeFloat(F)V

    goto/16 :goto_124

    .line 265
    :cond_73
    instance-of v1, p1, Ljava/lang/Double;

    if-eqz v1, :cond_84

    .line 266
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeDouble(D)V

    goto/16 :goto_124

    .line 267
    :cond_84
    instance-of v1, p1, Ljava/lang/Enum;

    if-eqz v1, :cond_8f

    .line 268
    check-cast p1, Ljava/lang/Enum;

    invoke-virtual {p0, p1}, Lics/com/serialization/someip/SomeIPObjectOutput;->writeEnum(Ljava/lang/Enum;)V

    goto/16 :goto_124

    .line 269
    :cond_8f
    instance-of v1, p1, Lics/com/runtime/ErrorCode;

    if-eqz v1, :cond_9a

    .line 270
    check-cast p1, Lics/com/runtime/ErrorCode;

    invoke-virtual {p0, p1}, Lics/com/serialization/someip/SomeIPObjectOutput;->writeErrorCode(Lics/com/runtime/ErrorCode;)V

    goto/16 :goto_124

    .line 271
    :cond_9a
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_a5

    .line 272
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lics/com/serialization/someip/SomeIPObjectOutput;->writeString(Ljava/lang/String;Z)V

    goto/16 :goto_124

    .line 273
    :cond_a5
    instance-of v1, p1, Ljava/util/ArrayList;

    if-eqz v1, :cond_b0

    .line 274
    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p0, p1, p2}, Lics/com/serialization/someip/SomeIPObjectOutput;->writeArrayList(Ljava/util/ArrayList;Z)V

    goto/16 :goto_124

    .line 275
    :cond_b0
    instance-of v1, p1, Ljava/util/Vector;

    if-eqz v1, :cond_ba

    .line 276
    check-cast p1, Ljava/util/Vector;

    invoke-virtual {p0, p1, p2}, Lics/com/serialization/someip/SomeIPObjectOutput;->writeVector(Ljava/util/Vector;Z)V

    goto :goto_124

    .line 277
    :cond_ba
    instance-of v1, p1, Ljava/util/HashMap;

    if-eqz v1, :cond_c4

    .line 278
    check-cast p1, Ljava/util/HashMap;

    invoke-virtual {p0, p1, p2}, Lics/com/serialization/someip/SomeIPObjectOutput;->writeHashMap(Ljava/util/HashMap;Z)V

    goto :goto_124

    .line 279
    :cond_c4
    instance-of v1, p1, Lics/com/serialization/common/Structure;

    if-eqz v1, :cond_ce

    .line 280
    check-cast p1, Lics/com/serialization/common/Structure;

    invoke-virtual {p0, p1, p2}, Lics/com/serialization/someip/SomeIPObjectOutput;->writeStruct(Lics/com/serialization/common/Structure;Z)V

    goto :goto_124

    .line 281
    :cond_ce
    instance-of v1, p1, Lics/com/serialization/common/Union;

    if-eqz v1, :cond_d8

    .line 282
    check-cast p1, Lics/com/serialization/common/Union;

    invoke-virtual {p0, p1}, Lics/com/serialization/someip/SomeIPObjectOutput;->writeUnion(Lics/com/serialization/common/Union;)V

    goto :goto_124

    .line 283
    :cond_d8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->isArray()Z

    move-result v1

    if-eqz v1, :cond_e6

    .line 284
    invoke-virtual {p0, p1}, Lics/com/serialization/someip/SomeIPObjectOutput;->writeArray(Ljava/lang/Object;)V

    goto :goto_124

    .line 285
    :cond_e6
    const-class v1, Lics/com/serialization/common/FixedArray;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_f8

    .line 286
    check-cast p1, Lics/com/serialization/common/FixedArray;

    invoke-virtual {p0, p1}, Lics/com/serialization/someip/SomeIPObjectOutput;->writeFixedArray(Lics/com/serialization/common/FixedArray;)V

    goto :goto_124

    .line 287
    :cond_f8
    const-class v1, Lics/com/serialization/common/Wrapper;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_108

    .line 288
    invoke-direct {p0, p1, p2}, Lics/com/serialization/someip/SomeIPObjectOutput;->writeWrapper(Ljava/lang/Object;Z)V

    goto :goto_124

    .line 290
    :cond_108
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid Type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 291
    iput v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->lastStatus:I

    :goto_124
    return-void
.end method

.method protected writeArray(Ljava/lang/Object;)V
    .registers 6

    .line 191
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-ge v2, v0, :cond_15

    .line 193
    invoke-static {p1, v2}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_f

    goto :goto_12

    .line 197
    :cond_f
    invoke-virtual {p0, v3, v1}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    :goto_12
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_15
    return-void
.end method

.method protected writeArrayList(Ljava/util/ArrayList;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "*>;Z)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 115
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeArrayListBegin()V

    .line 116
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 117
    invoke-virtual {p0, v0, v1}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    .line 118
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->getLastStatus()I

    move-result v0

    if-eqz v0, :cond_9

    .line 122
    :cond_1f
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {p1, p2}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeArrayListEnd(Z)V

    return-void
.end method

.method protected writeEnum(Ljava/lang/Enum;)V
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 66
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "value"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2
    :try_end_c
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_c} :catch_60
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_c} :catch_5e

    if-eqz v2, :cond_7d

    .line 72
    :try_start_e
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 73
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    .line 75
    sget-object v4, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne v3, v4, :cond_23

    .line 76
    iget-object v3, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->getByte(Ljava/lang/Object;)B

    move-result p1

    invoke-virtual {v3, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeByte(B)V

    goto :goto_7d

    .line 77
    :cond_23
    sget-object v4, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne v3, v4, :cond_31

    .line 78
    iget-object v3, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->getShort(Ljava/lang/Object;)S

    move-result p1

    invoke-virtual {v3, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeShort(S)V

    goto :goto_7d

    .line 79
    :cond_31
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v3, v4, :cond_3f

    .line 80
    iget-object v3, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v3, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeInt(I)V

    goto :goto_7d

    .line 81
    :cond_3f
    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v3, v4, :cond_4d

    .line 82
    iget-object v3, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeLong(J)V

    goto :goto_7d

    .line 84
    :cond_4d
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "writeEnum failed, reason: Unknown data type"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 p1, -0x1

    .line 85
    iput p1, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->lastStatus:I

    return-void

    :catch_5e
    move-exception p1

    goto :goto_6a

    .line 68
    :catch_60
    iget-object v2, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    invoke-virtual {v2, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeInt(I)V
    :try_end_69
    .catch Ljava/lang/IllegalAccessException; {:try_start_e .. :try_end_69} :catch_5e

    return-void

    .line 90
    :goto_6a
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/IllegalAccessException;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    const-string p1, "writeEnum failed, reason: %s"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_7d
    :goto_7d
    return-void
.end method

.method protected writeErrorCode(Lics/com/runtime/ErrorCode;)V
    .registers 6

    const-wide/16 v0, 0xe

    long-to-int v0, v0

    .line 99
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    const/4 v0, 0x1

    .line 100
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    const/16 v0, 0xc

    int-to-short v0, v0

    .line 101
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    .line 102
    iget-object v0, p1, Lics/com/runtime/ErrorCode;->id:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    .line 103
    iget-object v0, p1, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    .line 104
    iget-object p1, p1, Lics/com/runtime/ErrorCode;->supportData:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    return-void
.end method

.method protected writeFixedArray(Lics/com/serialization/common/FixedArray;)V
    .registers 3

    .line 204
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeFixedArrayBegin()V

    .line 219
    invoke-interface {p1, p0}, Lics/com/serialization/common/FixedArray;->serialize(Lics/com/serialization/api/ObjectOutput;)V

    .line 220
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeFixedArrayEnd()V

    return-void
.end method

.method protected writeHashMap(Ljava/util/HashMap;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "**>;Z)V"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeMapBegin()V

    .line 140
    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 141
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    .line 142
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    .line 143
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->getLastStatus()I

    move-result v0

    if-eqz v0, :cond_d

    .line 147
    :cond_30
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {p1, p2}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeMapEnd(Z)V

    return-void
.end method

.method protected writeString(Ljava/lang/String;Z)V
    .registers 4

    .line 109
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v0, p1, p2}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeString(Ljava/lang/String;Z)V

    return-void
.end method

.method protected writeStruct(Lics/com/serialization/common/Structure;Z)V
    .registers 3

    .line 177
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {p2}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeStructBegin()V

    .line 178
    invoke-interface {p1, p0}, Lics/com/serialization/common/Structure;->serialize(Lics/com/serialization/api/ObjectOutput;)V

    .line 179
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeStructEnd(Z)V

    return-void
.end method

.method protected writeUnion(Lics/com/serialization/common/Union;)V
    .registers 4

    .line 184
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {p1}, Lics/com/serialization/common/Union;->getIndex()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeUnionBegin(I)V

    .line 185
    invoke-virtual {p1}, Lics/com/serialization/common/Union;->getValue()Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    .line 186
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeUnionEnd()V

    return-void
.end method

.method protected writeVector(Ljava/util/Vector;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector<",
            "*>;Z)V"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeVectorBegin()V

    .line 128
    invoke-virtual {p1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 129
    invoke-virtual {p0, v0, v1}, Lics/com/serialization/someip/SomeIPObjectOutput;->write(Ljava/lang/Object;Z)V

    .line 130
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->getLastStatus()I

    move-result v0

    if-eqz v0, :cond_9

    .line 134
    :cond_1f
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectOutput;->writer:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {p1, p2}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeVectorEnd(Z)V

    return-void
.end method
