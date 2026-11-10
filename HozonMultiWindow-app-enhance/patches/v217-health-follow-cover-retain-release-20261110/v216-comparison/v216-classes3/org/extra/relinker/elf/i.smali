.class public Lorg/extra/relinker/elf/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private final b:Ljava/nio/channels/FileChannel;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_17

    .line 6
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 10
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 11
    invoke-virtual {v0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    iput-object p1, p0, Lorg/extra/relinker/elf/i;->b:Ljava/nio/channels/FileChannel;

    return-void

    .line 12
    :cond_17
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "File is null or does not exist"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(Lorg/extra/relinker/elf/d;JJ)J
    .registers 15

    const-wide/16 v0, 0x0

    :goto_2
    cmp-long v2, v0, p2

    if-gez v2, :cond_26

    .line 20
    invoke-virtual {p1, v0, v1}, Lorg/extra/relinker/elf/d;->a(J)Lorg/extra/relinker/elf/e;

    move-result-object v2

    .line 21
    iget-wide v3, v2, Lorg/extra/relinker/elf/e;->a:J

    const-wide/16 v5, 0x1

    cmp-long v3, v3, v5

    if-nez v3, :cond_24

    .line 23
    iget-wide v3, v2, Lorg/extra/relinker/elf/e;->c:J

    cmp-long v7, v3, p4

    if-gtz v7, :cond_24

    iget-wide v7, v2, Lorg/extra/relinker/elf/e;->d:J

    add-long/2addr v7, v3

    cmp-long v7, p4, v7

    if-gtz v7, :cond_24

    sub-long/2addr p4, v3

    .line 25
    iget-wide p1, v2, Lorg/extra/relinker/elf/e;->b:J

    add-long/2addr p4, p1

    return-wide p4

    :cond_24
    add-long/2addr v0, v5

    goto :goto_2

    .line 30
    :cond_26
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Could not map vma to file offset!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public a()Lorg/extra/relinker/elf/d;
    .registers 6

    .line 1
    iget-object v0, p0, Lorg/extra/relinker/elf/i;->b:Ljava/nio/channels/FileChannel;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    const/16 v0, 0x8

    .line 4
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 5
    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 6
    invoke-virtual {p0, v0, v1, v2}, Lorg/extra/relinker/elf/i;->e(Ljava/nio/ByteBuffer;J)J

    move-result-wide v1

    const-wide/32 v3, 0x464c457f

    cmp-long v1, v1, v3

    if-nez v1, :cond_48

    const-wide/16 v1, 0x4

    .line 10
    invoke-virtual {p0, v0, v1, v2}, Lorg/extra/relinker/elf/i;->a(Ljava/nio/ByteBuffer;J)S

    move-result v1

    const-wide/16 v2, 0x5

    .line 11
    invoke-virtual {p0, v0, v2, v3}, Lorg/extra/relinker/elf/i;->a(Ljava/nio/ByteBuffer;J)S

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2f

    move v0, v2

    goto :goto_30

    :cond_2f
    const/4 v0, 0x0

    :goto_30
    if-ne v1, v2, :cond_38

    .line 13
    new-instance v1, Lorg/extra/relinker/elf/g;

    invoke-direct {v1, v0, p0}, Lorg/extra/relinker/elf/g;-><init>(ZLorg/extra/relinker/elf/i;)V

    return-object v1

    :cond_38
    if-ne v1, v3, :cond_40

    .line 15
    new-instance v1, Lorg/extra/relinker/elf/h;

    invoke-direct {v1, v0, p0}, Lorg/extra/relinker/elf/h;-><init>(ZLorg/extra/relinker/elf/i;)V

    return-object v1

    .line 18
    :cond_40
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid class type!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 19
    :cond_48
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid ELF Magic!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected a(Ljava/nio/ByteBuffer;J)S
    .registers 5

    const/4 v0, 0x1

    .line 31
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/extra/relinker/elf/i;->a(Ljava/nio/ByteBuffer;JI)V

    .line 32
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    int-to-short p1, p1

    return p1
.end method

.method protected a(Ljava/nio/ByteBuffer;JI)V
    .registers 11

    const/4 v0, 0x0

    .line 33
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 34
    invoke-virtual {p1, p4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    const-wide/16 v1, 0x0

    :goto_9
    int-to-long v3, p4

    cmp-long v3, v1, v3

    if-gez v3, :cond_22

    .line 37
    iget-object v3, p0, Lorg/extra/relinker/elf/i;->b:Ljava/nio/channels/FileChannel;

    add-long v4, p2, v1

    invoke-virtual {v3, p1, v4, v5}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1c

    int-to-long v3, v3

    add-long/2addr v1, v3

    goto :goto_9

    .line 39
    :cond_1c
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    .line 44
    :cond_22
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method

.method protected b(Ljava/nio/ByteBuffer;J)I
    .registers 5

    const/4 v0, 0x2

    .line 59
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/extra/relinker/elf/i;->a(Ljava/nio/ByteBuffer;JI)V

    .line 60
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    const p2, 0xffff

    and-int/2addr p1, p2

    return p1
.end method

.method public b()Ljava/util/List;
    .registers 22

    move-object/from16 v6, p0

    .line 1
    iget-object v0, v6, Lorg/extra/relinker/elf/i;->b:Ljava/nio/channels/FileChannel;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 2
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 3
    invoke-virtual/range {p0 .. p0}, Lorg/extra/relinker/elf/i;->a()Lorg/extra/relinker/elf/d;

    move-result-object v3

    const/16 v0, 0x8

    .line 4
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 5
    iget-boolean v0, v3, Lorg/extra/relinker/elf/d;->a:Z

    if-eqz v0, :cond_1f

    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    goto :goto_21

    :cond_1f
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    :goto_21
    invoke-virtual {v8, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 7
    iget v0, v3, Lorg/extra/relinker/elf/d;->f:I

    int-to-long v4, v0

    const-wide/32 v9, 0xffff

    cmp-long v0, v4, v9

    const/4 v9, 0x0

    if-nez v0, :cond_35

    .line 18
    invoke-virtual {v3, v9}, Lorg/extra/relinker/elf/d;->a(I)Lorg/extra/relinker/elf/f;

    move-result-object v0

    .line 19
    iget-wide v4, v0, Lorg/extra/relinker/elf/f;->a:J

    :cond_35
    move-wide v10, v1

    :goto_36
    cmp-long v0, v10, v4

    const-wide/16 v12, 0x1

    if-gez v0, :cond_4d

    .line 24
    invoke-virtual {v3, v10, v11}, Lorg/extra/relinker/elf/d;->a(J)Lorg/extra/relinker/elf/e;

    move-result-object v0

    .line 25
    iget-wide v14, v0, Lorg/extra/relinker/elf/e;->a:J

    const-wide/16 v16, 0x2

    cmp-long v14, v14, v16

    if-nez v14, :cond_4b

    .line 26
    iget-wide v10, v0, Lorg/extra/relinker/elf/e;->b:J

    goto :goto_4e

    :cond_4b
    add-long/2addr v10, v12

    goto :goto_36

    :cond_4d
    move-wide v10, v1

    :goto_4e
    cmp-long v0, v10, v1

    if-nez v0, :cond_57

    .line 33
    invoke-static {v7}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 37
    :cond_57
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    move-wide v15, v1

    .line 41
    :goto_5d
    invoke-virtual {v3, v10, v11, v9}, Lorg/extra/relinker/elf/d;->a(JI)Lorg/extra/relinker/elf/c;

    move-result-object v0

    .line 42
    iget-wide v1, v0, Lorg/extra/relinker/elf/c;->a:J

    cmp-long v19, v1, v12

    if-nez v19, :cond_71

    .line 43
    iget-wide v1, v0, Lorg/extra/relinker/elf/c;->b:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v14, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7a

    :cond_71
    const-wide/16 v19, 0x5

    cmp-long v1, v1, v19

    if-nez v1, :cond_7a

    .line 45
    iget-wide v1, v0, Lorg/extra/relinker/elf/c;->b:J

    move-wide v15, v1

    :cond_7a
    :goto_7a
    add-int/lit8 v9, v9, 0x1

    .line 48
    iget-wide v0, v0, Lorg/extra/relinker/elf/c;->a:J

    const-wide/16 v17, 0x0

    cmp-long v0, v0, v17

    if-nez v0, :cond_b7

    cmp-long v0, v15, v17

    if-eqz v0, :cond_af

    move-object/from16 v0, p0

    move-object v1, v3

    move-wide v2, v4

    move-wide v4, v15

    .line 55
    invoke-direct/range {v0 .. v5}, Lorg/extra/relinker/elf/i;->a(Lorg/extra/relinker/elf/d;JJ)J

    move-result-wide v0

    .line 56
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_95
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ae

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 57
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    add-long/2addr v3, v0

    invoke-virtual {v6, v8, v3, v4}, Lorg/extra/relinker/elf/i;->d(Ljava/nio/ByteBuffer;J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_95

    :cond_ae
    return-object v7

    .line 58
    :cond_af
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "String table offset not found!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b7
    move-wide/from16 v1, v17

    goto :goto_5d
.end method

.method protected c(Ljava/nio/ByteBuffer;J)J
    .registers 5

    const/16 v0, 0x8

    .line 1
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/extra/relinker/elf/i;->a(Ljava/nio/ByteBuffer;JI)V

    .line 2
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide p1

    return-wide p1
.end method

.method public close()V
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/extra/relinker/elf/i;->b:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V

    return-void
.end method

.method protected d(Ljava/nio/ByteBuffer;J)Ljava/lang/String;
    .registers 7

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_5
    const-wide/16 v1, 0x1

    add-long/2addr v1, p2

    .line 3
    invoke-virtual {p0, p1, p2, p3}, Lorg/extra/relinker/elf/i;->a(Ljava/nio/ByteBuffer;J)S

    move-result p2

    if-eqz p2, :cond_14

    int-to-char p2, p2

    .line 4
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-wide p2, v1

    goto :goto_5

    .line 7
    :cond_14
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected e(Ljava/nio/ByteBuffer;J)J
    .registers 6

    const/4 v0, 0x4

    .line 1
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/extra/relinker/elf/i;->a(Ljava/nio/ByteBuffer;JI)V

    .line 2
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    int-to-long p1, p1

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    return-wide p1
.end method
