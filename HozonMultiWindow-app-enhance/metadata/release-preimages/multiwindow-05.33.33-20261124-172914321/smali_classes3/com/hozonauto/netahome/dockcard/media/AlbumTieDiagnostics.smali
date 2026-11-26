.class final Lcom/hozonauto/netahome/dockcard/media/AlbumTieDiagnostics;
.super Ljava/lang/Object;
.source "AlbumTieDiagnostics.java"


# static fields
.field private static final FIELDS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 5
    const-string v0, "exact_album_ids"

    const-string v1, "decision"

    const-string v2, "tie_ids"

    const-string v3, "source_album"

    const-string v4, "tie_albums_complete"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/AlbumTieDiagnostics;->FIELDS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fields([I)Ljava/lang/String;
    .registers 5

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 22
    const/4 v1, 0x0

    :goto_6
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/AlbumTieDiagnostics;->FIELDS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_27

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/AlbumTieDiagnostics;->FIELDS:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    aget v3, p0, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 23
    :cond_27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static valid([I)Z
    .registers 7

    .line 10
    const/4 v0, 0x0

    if-eqz p0, :cond_8c

    array-length v1, p0

    const/4 v2, 0x5

    if-ne v1, v2, :cond_8c

    aget v1, p0, v0

    if-ltz v1, :cond_8c

    aget v1, p0, v0

    const/4 v2, 0x3

    if-gt v1, v2, :cond_8c

    const/4 v1, 0x1

    aget v3, p0, v1

    if-ltz v3, :cond_8c

    aget v3, p0, v1

    if-gt v3, v1, :cond_8c

    const/4 v3, 0x2

    aget v4, p0, v3

    if-ltz v4, :cond_8c

    aget v4, p0, v3

    if-gt v4, v1, :cond_8c

    aget v4, p0, v2

    if-ltz v4, :cond_8c

    aget v4, p0, v2

    aget v5, p0, v0

    if-gt v4, v5, :cond_8c

    const/4 v4, 0x4

    aget v5, p0, v4

    if-ltz v5, :cond_8c

    aget v5, p0, v4

    if-le v5, v2, :cond_36

    goto :goto_8c

    .line 12
    :cond_36
    aget v5, p0, v1

    if-eqz v5, :cond_3e

    aget v5, p0, v3

    if-nez v5, :cond_43

    :cond_3e
    aget v5, p0, v2

    if-eqz v5, :cond_43

    return v0

    .line 13
    :cond_43
    aget v5, p0, v4

    if-nez v5, :cond_55

    aget v4, p0, v0

    if-nez v4, :cond_54

    aget v3, p0, v3

    if-nez v3, :cond_54

    aget p0, p0, v2

    if-nez p0, :cond_54

    move v0, v1

    :cond_54
    return v0

    .line 14
    :cond_55
    aget v5, p0, v4

    if-ne v5, v1, :cond_67

    aget v4, p0, v0

    if-ne v4, v1, :cond_66

    aget v3, p0, v3

    if-nez v3, :cond_66

    aget p0, p0, v2

    if-nez p0, :cond_66

    move v0, v1

    :cond_66
    return v0

    .line 15
    :cond_67
    aget v5, p0, v0

    if-ge v5, v3, :cond_6c

    return v0

    .line 16
    :cond_6c
    aget v4, p0, v4

    if-ne v4, v3, :cond_7e

    aget v4, p0, v1

    if-ne v4, v1, :cond_7d

    aget v3, p0, v3

    if-ne v3, v1, :cond_7d

    aget p0, p0, v2

    if-ne p0, v1, :cond_7d

    move v0, v1

    :cond_7d
    return v0

    .line 17
    :cond_7e
    aget v4, p0, v1

    if-ne v4, v1, :cond_8a

    aget v3, p0, v3

    if-ne v3, v1, :cond_8a

    aget p0, p0, v2

    if-eq p0, v1, :cond_8b

    :cond_8a
    move v0, v1

    :cond_8b
    return v0

    .line 11
    :cond_8c
    :goto_8c
    return v0
.end method
