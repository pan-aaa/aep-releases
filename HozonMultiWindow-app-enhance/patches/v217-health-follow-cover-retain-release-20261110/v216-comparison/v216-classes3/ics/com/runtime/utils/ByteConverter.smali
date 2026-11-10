.class public Lics/com/runtime/utils/ByteConverter;
.super Ljava/lang/Object;
.source "ByteConverter.java"


# direct methods
.method public static arraycopy([BI[BII)V
    .registers 8

    if-eqz p0, :cond_79

    if-eqz p2, :cond_71

    if-ltz p1, :cond_38

    if-ltz p3, :cond_38

    if-ltz p4, :cond_38

    .line 118
    array-length v0, p0

    sub-int/2addr v0, p4

    if-gt p1, v0, :cond_38

    array-length v0, p2

    sub-int/2addr v0, p4

    if-gt p3, v0, :cond_38

    if-ne p0, p2, :cond_29

    if-ge p1, p3, :cond_29

    add-int v0, p1, p4

    if-ge p3, v0, :cond_29

    add-int/lit8 p4, p4, -0x1

    :goto_1c
    if-ltz p4, :cond_37

    add-int v0, p3, p4

    add-int v1, p1, p4

    .line 130
    aget-byte v1, p0, v1

    aput-byte v1, p2, v0

    add-int/lit8 p4, p4, -0x1

    goto :goto_1c

    :cond_29
    const/4 v0, 0x0

    :goto_2a
    if-ge v0, p4, :cond_37

    add-int v1, p3, v0

    add-int v2, p1, v0

    .line 135
    aget-byte v2, p0, v2

    aput-byte v2, p2, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    :cond_37
    return-void

    .line 120
    :cond_38
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "src.length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p0, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " srcPos="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " dst.length="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p0, p2

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " dstPos="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " length="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 116
    :cond_71
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "dst == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 113
    :cond_79
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "src == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
