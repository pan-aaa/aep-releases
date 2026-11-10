.class public Lics/com/serialization/someip/SomeIPObjectInput;
.super Lics/com/serialization/api/ObjectInput;
.source "SomeIPObjectInput.java"


# instance fields
.field private lastStatus:I

.field private reader:Lics/com/serialization/someip/SomeIPStreamReader;


# direct methods
.method public constructor <init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V
    .registers 3

    .line 47
    invoke-direct {p0}, Lics/com/serialization/api/ObjectInput;-><init>()V

    .line 48
    new-instance v0, Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-direct {v0, p1}, Lics/com/serialization/someip/SomeIPStreamReader;-><init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    return-void
.end method


# virtual methods
.method public deserialize([BLjava/lang/reflect/Type;)Ljava/lang/Object;
    .registers 5

    if-eqz p1, :cond_3a

    .line 56
    array-length v0, p1

    if-eqz v0, :cond_32

    if-eqz p2, :cond_2a

    const-string v0, "ics_com_deserialize"

    .line 62
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 63
    iput v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->lastStatus:I

    .line 64
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v1, p1}, Lics/com/serialization/someip/SomeIPStreamReader;->fromBuffer([B)V

    .line 65
    invoke-virtual {p0, p2, v0}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object p1

    .line 66
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 67
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p2}, Lics/com/serialization/someip/SomeIPStreamReader;->getLastStatus()I

    move-result p2

    if-nez p2, :cond_28

    iget p2, p0, Lics/com/serialization/someip/SomeIPObjectInput;->lastStatus:I

    if-nez p2, :cond_28

    return-object p1

    :cond_28
    const/4 p1, 0x0

    return-object p1

    .line 60
    :cond_2a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No dataType specified, dataType == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 57
    :cond_32
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid buffer data, buffer.length == 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 54
    :cond_3a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No buffer specified, buffer == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;
    .registers 6

    .line 440
    instance-of v0, p1, Ljava/lang/reflect/ParameterizedType;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 441
    check-cast p1, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {p1}, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    .line 442
    invoke-interface {p1}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object p1

    goto :goto_1a

    .line 443
    :cond_12
    instance-of v0, p1, Ljava/lang/Class;

    if-eqz v0, :cond_17c

    .line 444
    move-object v0, p1

    check-cast v0, Ljava/lang/Class;

    move-object p1, v1

    .line 450
    :goto_1a
    const-class v2, Lics/com/serialization/common/Structure;

    invoke-virtual {v2, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_27

    .line 451
    invoke-virtual {p0, v0, p2}, Lics/com/serialization/someip/SomeIPObjectInput;->readStruct(Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 454
    :cond_27
    const-class v2, Lics/com/serialization/common/FixedArray;

    invoke-virtual {v2, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 455
    invoke-virtual {p0, v0}, Lics/com/serialization/someip/SomeIPObjectInput;->readFixedArray(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 458
    :cond_34
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_171

    const-class v2, Ljava/lang/Boolean;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    goto/16 :goto_171

    .line 462
    :cond_46
    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_166

    const-class v2, Ljava/lang/Byte;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_58

    goto/16 :goto_166

    .line 466
    :cond_58
    sget-object v2, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15b

    const-class v2, Ljava/lang/Short;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6a

    goto/16 :goto_15b

    .line 470
    :cond_6a
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_150

    const-class v2, Ljava/lang/Integer;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7c

    goto/16 :goto_150

    .line 474
    :cond_7c
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_145

    const-class v2, Ljava/lang/Long;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8e

    goto/16 :goto_145

    .line 478
    :cond_8e
    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13a

    const-class v2, Ljava/lang/Float;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a0

    goto/16 :goto_13a

    .line 482
    :cond_a0
    sget-object v2, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12f

    const-class v2, Ljava/lang/Double;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b2

    goto/16 :goto_12f

    .line 486
    :cond_b2
    invoke-virtual {v0}, Ljava/lang/Class;->isEnum()Z

    move-result v2

    if-eqz v2, :cond_bd

    .line 487
    invoke-virtual {p0, v0}, Lics/com/serialization/someip/SomeIPObjectInput;->readEnum(Ljava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1

    .line 490
    :cond_bd
    const-class v2, Lics/com/runtime/ErrorCode;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ca

    .line 491
    invoke-virtual {p0}, Lics/com/serialization/someip/SomeIPObjectInput;->readErrorCode()Lics/com/runtime/ErrorCode;

    move-result-object p1

    return-object p1

    .line 494
    :cond_ca
    const-class v2, Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d7

    .line 495
    invoke-virtual {p0, p2}, Lics/com/serialization/someip/SomeIPObjectInput;->readString(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 498
    :cond_d7
    const-class v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e8

    if-eqz p1, :cond_e7

    const/4 v0, 0x0

    .line 500
    invoke-virtual {p0, p1, p2, v0}, Lics/com/serialization/someip/SomeIPObjectInput;->readArrayList([Ljava/lang/reflect/Type;ZI)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_e7
    return-object v1

    .line 506
    :cond_e8
    const-class v2, Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f8

    if-eqz p1, :cond_f7

    .line 508
    invoke-virtual {p0, p1, p2}, Lics/com/serialization/someip/SomeIPObjectInput;->readVector([Ljava/lang/reflect/Type;Z)Ljava/util/Vector;

    move-result-object p1

    return-object p1

    :cond_f7
    return-object v1

    .line 514
    :cond_f8
    const-class v2, Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_108

    if-eqz p1, :cond_107

    .line 516
    invoke-virtual {p0, p1, p2}, Lics/com/serialization/someip/SomeIPObjectInput;->readHashMap([Ljava/lang/reflect/Type;Z)Ljava/util/HashMap;

    move-result-object p1

    return-object p1

    :cond_107
    return-object v1

    .line 530
    :cond_108
    const-class p1, Lics/com/serialization/common/Wrapper;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_115

    .line 531
    invoke-virtual {p0, v0, p2}, Lics/com/serialization/someip/SomeIPObjectInput;->readWrapper(Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 534
    :cond_115
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid Type="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 p1, -0x1

    .line 535
    iput p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->lastStatus:I

    return-object v1

    .line 483
    :cond_12f
    :goto_12f
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamReader;->readDouble()D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1

    .line 479
    :cond_13a
    :goto_13a
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamReader;->readFloat()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1

    .line 475
    :cond_145
    :goto_145
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamReader;->readLong()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    .line 471
    :cond_150
    :goto_150
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamReader;->readInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 467
    :cond_15b
    :goto_15b
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamReader;->readShort()S

    move-result p1

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    return-object p1

    .line 463
    :cond_166
    :goto_166
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamReader;->readByte()B

    move-result p1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1

    .line 459
    :cond_171
    :goto_171
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamReader;->readBool()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_17c
    return-object v1
.end method

.method protected readArrayList([Ljava/lang/reflect/Type;ZI)Ljava/util/ArrayList;
    .registers 7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 216
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamReader;->readArrayListBegin()I

    move-result v0

    .line 218
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    if-nez v0, :cond_1e

    :goto_e
    if-lez p3, :cond_39

    add-int/lit8 p3, p3, -0x1

    .line 223
    aget-object v0, p1, v2

    invoke-virtual {p0, v0, v2}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 225
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 231
    :cond_1e
    iget-object p3, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p3}, Lics/com/serialization/someip/SomeIPStreamReader;->getIndex()I

    move-result p3

    add-int/2addr p3, v0

    .line 232
    :goto_25
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamReader;->getIndex()I

    move-result v0

    if-ge v0, p3, :cond_39

    .line 233
    aget-object v0, p1, v2

    invoke-virtual {p0, v0, v2}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 235
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_25

    .line 242
    :cond_39
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1, p2}, Lics/com/serialization/someip/SomeIPStreamReader;->readArrayListEnd(Z)V

    return-object v1
.end method

.method protected readEnum(Ljava/lang/Class;)Ljava/lang/Enum;
    .registers 13

    .line 97
    invoke-virtual {p1}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-nez v0, :cond_b

    .line 99
    iput v1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->lastStatus:I

    return-object v2

    :cond_b
    const/4 v3, 0x0

    const/4 v4, 0x1

    :try_start_d
    const-string v5, "value"

    .line 105
    invoke-virtual {p1, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1
    :try_end_13
    .catch Ljava/lang/NoSuchFieldException; {:try_start_d .. :try_end_13} :catch_a0
    .catch Ljava/lang/IllegalAccessException; {:try_start_d .. :try_end_13} :catch_9e

    if-eqz p1, :cond_c2

    .line 115
    :try_start_15
    invoke-virtual {p1, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 116
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    .line 117
    sget-object v6, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne v5, v6, :cond_38

    .line 118
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPStreamReader;->readByte()B

    move-result v1

    .line 119
    array-length v5, v0

    move v6, v3

    :goto_28
    if-ge v6, v5, :cond_c2

    aget-object v7, v0, v6

    .line 120
    invoke-virtual {p1, v7}, Ljava/lang/reflect/Field;->getByte(Ljava/lang/Object;)B

    move-result v8

    if-ne v1, v8, :cond_35

    .line 121
    check-cast v7, Ljava/lang/Enum;

    return-object v7

    :cond_35
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    .line 124
    :cond_38
    sget-object v6, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne v5, v6, :cond_54

    .line 125
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPStreamReader;->readShort()S

    move-result v1

    .line 126
    array-length v5, v0

    move v6, v3

    :goto_44
    if-ge v6, v5, :cond_c2

    aget-object v7, v0, v6

    .line 127
    invoke-virtual {p1, v7}, Ljava/lang/reflect/Field;->getShort(Ljava/lang/Object;)S

    move-result v8

    if-ne v1, v8, :cond_51

    .line 128
    check-cast v7, Ljava/lang/Enum;

    return-object v7

    :cond_51
    add-int/lit8 v6, v6, 0x1

    goto :goto_44

    .line 131
    :cond_54
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v5, v6, :cond_70

    .line 132
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPStreamReader;->readInt()I

    move-result v1

    .line 133
    array-length v5, v0

    move v6, v3

    :goto_60
    if-ge v6, v5, :cond_c2

    aget-object v7, v0, v6

    .line 134
    invoke-virtual {p1, v7}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v8

    if-ne v1, v8, :cond_6d

    .line 135
    check-cast v7, Ljava/lang/Enum;

    return-object v7

    :cond_6d
    add-int/lit8 v6, v6, 0x1

    goto :goto_60

    .line 138
    :cond_70
    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v5, v6, :cond_8e

    .line 139
    iget-object v1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPStreamReader;->readLong()J

    move-result-wide v5

    .line 140
    array-length v1, v0

    move v7, v3

    :goto_7c
    if-ge v7, v1, :cond_c2

    aget-object v8, v0, v7

    .line 141
    invoke-virtual {p1, v8}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v9

    cmp-long v9, v5, v9

    if-nez v9, :cond_8b

    .line 142
    check-cast v8, Ljava/lang/Enum;

    return-object v8

    :cond_8b
    add-int/lit8 v7, v7, 0x1

    goto :goto_7c

    .line 146
    :cond_8e
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "readEnum failed, reason: Unknown data type"

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v0, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 147
    iput v1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->lastStatus:I

    return-object v2

    :catch_9e
    move-exception p1

    goto :goto_af

    .line 107
    :catch_a0
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamReader;->readInt()I

    move-result p1

    .line 108
    array-length v1, v0

    if-ge p1, v1, :cond_ae

    .line 109
    aget-object p1, v0, p1

    check-cast p1, Ljava/lang/Enum;
    :try_end_ad
    .catch Ljava/lang/IllegalAccessException; {:try_start_15 .. :try_end_ad} :catch_9e

    return-object p1

    :cond_ae
    return-object v2

    .line 152
    :goto_af
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-array v1, v4, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/IllegalAccessException;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v3

    const-string p1, "readEnum failed, reason: %s"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_c2
    return-object v2
.end method

.method protected readErrorCode()Lics/com/runtime/ErrorCode;
    .registers 9

    .line 168
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 169
    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-virtual {p0, v2, v1}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    .line 170
    sget-object v3, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-virtual {p0, v3, v1}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Short;

    invoke-virtual {v3}, Ljava/lang/Short;->shortValue()S

    move-result v3

    .line 171
    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-virtual {p0, v4, v1}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 172
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {p0, v6, v1}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 173
    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {p0, v7, v1}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    const/4 v7, 0x1

    if-ne v2, v7, :cond_54

    const/16 v2, 0xe

    if-ne v0, v2, :cond_54

    const/16 v0, 0xc

    if-ne v3, v0, :cond_54

    move v1, v7

    :cond_54
    const/4 v0, 0x0

    if-nez v1, :cond_5f

    .line 179
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "Deserialization of ara::core::ErrorCode failed, inconsistent data"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-object v0

    .line 182
    :cond_5f
    sget-object v1, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    cmp-long v1, v1, v4

    if-nez v1, :cond_82

    .line 183
    invoke-static {v6}, Lics/com/runtime/ComError;->getErrorCode(I)Lics/com/runtime/ErrorCode;

    move-result-object v1

    .line 184
    invoke-virtual {v1}, Lics/com/runtime/ErrorCode;->getCode()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_7a

    return-object v1

    .line 187
    :cond_7a
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "Deserialization of ara::core::ErrorCode failed, ComError is unKnown"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-object v0

    .line 191
    :cond_82
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1}, Lics/com/runtime/ComErrorDomainsRegistry;->getDomain(Ljava/lang/Long;)Lics/com/runtime/ErrorDomain;

    move-result-object v1

    if-eqz v1, :cond_9f

    .line 193
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lics/com/runtime/ErrorDomain;->getErrorCode(Ljava/lang/Integer;)Lics/com/runtime/ErrorCode;

    move-result-object v1

    if-eqz v1, :cond_97

    return-object v1

    .line 197
    :cond_97
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "Deserialization of ara::core::ErrorCode failed, errorCode is null"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-object v0

    .line 201
    :cond_9f
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Deserialization of ara::core::ErrorCode failed, errorDomain is null, domain_value: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-object v0
.end method

.method protected readFixedArray(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 7

    .line 383
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamReader;->readFixedArrayBegin()I

    const/4 v0, 0x0

    .line 385
    :try_start_6
    invoke-static {p1}, Lics/com/runtime/utils/ObjectUtil;->instantiateNoParaConstructors(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lics/com/serialization/common/FixedArray;
    :try_end_c
    .catch Ljava/lang/IllegalAccessException; {:try_start_6 .. :try_end_c} :catch_1c
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_c} :catch_14

    .line 386
    :try_start_c
    invoke-interface {p1, p0}, Lics/com/serialization/common/FixedArray;->deserialize(Lics/com/serialization/api/ObjectInput;)V
    :try_end_f
    .catch Ljava/lang/IllegalAccessException; {:try_start_c .. :try_end_f} :catch_12
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_f} :catch_10

    goto :goto_3a

    :catch_10
    move-exception v0

    goto :goto_18

    :catch_12
    move-exception v0

    goto :goto_20

    :catch_14
    move-exception p1

    move-object v4, v0

    move-object v0, p1

    move-object p1, v4

    .line 397
    :goto_18
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_3a

    :catch_1c
    move-exception p1

    move-object v4, v0

    move-object v0, p1

    move-object p1, v4

    .line 395
    :goto_20
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FixedArray IllegalAccessException, cause: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 399
    :goto_3a
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamReader;->readFixedArrayEnd()V

    return-object p1
.end method

.method protected readHashMap([Ljava/lang/reflect/Type;Z)Ljava/util/HashMap;
    .registers 8

    .line 271
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamReader;->readMapBegin()I

    move-result v0

    .line 273
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    if-nez v0, :cond_f

    const/4 p1, 0x0

    return-object p1

    .line 277
    :cond_f
    iget-object v2, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v2}, Lics/com/serialization/someip/SomeIPStreamReader;->getIndex()I

    move-result v2

    add-int/2addr v2, v0

    .line 278
    :goto_16
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamReader;->getIndex()I

    move-result v0

    if-ge v0, v2, :cond_34

    const/4 v0, 0x0

    .line 279
    aget-object v3, p1, v0

    invoke-virtual {p0, v3, v0}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x1

    .line 280
    aget-object v4, p1, v4

    invoke-virtual {p0, v4, v0}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v0

    if-eqz v3, :cond_34

    if-eqz v0, :cond_34

    .line 282
    invoke-virtual {v1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    .line 288
    :cond_34
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1, p2}, Lics/com/serialization/someip/SomeIPStreamReader;->readMapEnd(Z)V

    return-object v1
.end method

.method protected readString(Z)Ljava/lang/String;
    .registers 3

    .line 210
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v0, p1}, Lics/com/serialization/someip/SomeIPStreamReader;->readString(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected readStruct(Ljava/lang/Class;Z)Ljava/lang/Object;
    .registers 4

    .line 296
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p2}, Lics/com/serialization/someip/SomeIPStreamReader;->readStructBegin()Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_a

    return-object v0

    .line 301
    :cond_a
    :try_start_a
    invoke-static {p1}, Lics/com/runtime/utils/ObjectUtil;->instantiateNoParaConstructors(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lics/com/serialization/common/Structure;
    :try_end_10
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_10} :catch_37
    .catch Ljava/lang/IllegalAccessException; {:try_start_a .. :try_end_10} :catch_32
    .catch Ljava/lang/InstantiationException; {:try_start_a .. :try_end_10} :catch_2d
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_a .. :try_end_10} :catch_28
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_10} :catch_23

    .line 302
    :try_start_10
    invoke-interface {p1, p0}, Lics/com/serialization/common/Structure;->deserialize(Lics/com/serialization/api/ObjectInput;)V
    :try_end_13
    .catch Ljava/lang/NoSuchFieldException; {:try_start_10 .. :try_end_13} :catch_20
    .catch Ljava/lang/IllegalAccessException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Ljava/lang/InstantiationException; {:try_start_10 .. :try_end_13} :catch_1a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_10 .. :try_end_13} :catch_17
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_13} :catch_14

    goto :goto_3c

    :catch_14
    move-exception p2

    move-object v0, p1

    goto :goto_24

    :catch_17
    move-exception p2

    move-object v0, p1

    goto :goto_29

    :catch_1a
    move-exception p2

    move-object v0, p1

    goto :goto_2e

    :catch_1d
    move-exception p2

    move-object v0, p1

    goto :goto_33

    :catch_20
    move-exception p2

    move-object v0, p1

    goto :goto_38

    :catch_23
    move-exception p2

    .line 330
    :goto_24
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_3b

    :catch_28
    move-exception p2

    .line 328
    :goto_29
    invoke-virtual {p2}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_3b

    :catch_2d
    move-exception p2

    .line 326
    :goto_2e
    invoke-virtual {p2}, Ljava/lang/InstantiationException;->printStackTrace()V

    goto :goto_3b

    :catch_32
    move-exception p2

    .line 324
    :goto_33
    invoke-virtual {p2}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_3b

    :catch_37
    move-exception p2

    .line 322
    :goto_38
    invoke-virtual {p2}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    :goto_3b
    move-object p1, v0

    .line 332
    :goto_3c
    iget-object p2, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lics/com/serialization/someip/SomeIPStreamReader;->readStructEnd(Z)V

    return-object p1
.end method

.method protected readVector([Ljava/lang/reflect/Type;Z)Ljava/util/Vector;
    .registers 7

    .line 248
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamReader;->readVectorBegin()I

    move-result v0

    .line 250
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    if-nez v0, :cond_e

    goto :goto_2a

    .line 254
    :cond_e
    iget-object v2, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v2}, Lics/com/serialization/someip/SomeIPStreamReader;->getIndex()I

    move-result v2

    add-int/2addr v2, v0

    .line 255
    :goto_15
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamReader;->getIndex()I

    move-result v0

    if-ge v0, v2, :cond_2a

    const/4 v0, 0x0

    .line 256
    aget-object v3, p1, v0

    invoke-virtual {p0, v3, v0}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 258
    invoke-virtual {v1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 265
    :cond_2a
    :goto_2a
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1, p2}, Lics/com/serialization/someip/SomeIPStreamReader;->readVectorEnd(Z)V

    return-object v1
.end method

.method protected readWrapper(Ljava/lang/Class;Z)Ljava/lang/Object;
    .registers 8

    .line 406
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamReader;->readWrapperBegin()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 411
    :cond_a
    :try_start_a
    invoke-static {p1}, Lics/com/runtime/utils/ObjectUtil;->instantiate(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    .line 412
    invoke-virtual {p1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object p1

    .line 414
    invoke-static {p1}, Lics/com/runtime/utils/FieldUtil;->getOrderedField([Ljava/lang/reflect/Field;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    move v2, v0

    .line 416
    :goto_18
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_5a

    .line 417
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Field;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 418
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Field;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/reflect/Field;

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object v4

    invoke-virtual {p0, v4, v0}, Lics/com/serialization/someip/SomeIPObjectInput;->read(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3f
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_3f} :catch_56
    .catch Ljava/lang/IllegalAccessException; {:try_start_a .. :try_end_3f} :catch_51
    .catch Ljava/lang/InstantiationException; {:try_start_a .. :try_end_3f} :catch_4c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_a .. :try_end_3f} :catch_47
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_3f} :catch_42

    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :catch_42
    move-exception p1

    .line 429
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_5a

    :catch_47
    move-exception p1

    .line 427
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_5a

    :catch_4c
    move-exception p1

    .line 425
    invoke-virtual {p1}, Ljava/lang/InstantiationException;->printStackTrace()V

    goto :goto_5a

    :catch_51
    move-exception p1

    .line 423
    invoke-virtual {p1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_5a

    :catch_56
    move-exception p1

    .line 421
    invoke-virtual {p1}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .line 431
    :cond_5a
    :goto_5a
    iget-object p1, p0, Lics/com/serialization/someip/SomeIPObjectInput;->reader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {p1, p2}, Lics/com/serialization/someip/SomeIPStreamReader;->readWrapperEnd(Z)V

    return-object v1
.end method
