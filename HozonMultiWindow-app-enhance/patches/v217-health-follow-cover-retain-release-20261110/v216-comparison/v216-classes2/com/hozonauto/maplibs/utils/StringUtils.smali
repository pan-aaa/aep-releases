.class public Lcom/hozonauto/maplibs/utils/StringUtils;
.super Ljava/lang/Object;
.source "StringUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;
    }
.end annotation


# static fields
.field public static final unitDistArray:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-string v0, "m"

    const-string v1, "km"

    const-string v2, "\u7c73"

    const-string v3, "\u516c\u91cc"

    .line 16
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/maplibs/utils/StringUtils;->unitDistArray:[Ljava/lang/String;

    return-void
.end method

.method public static formatDistance(ILcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;Ljava/lang/StringBuilder;)V
    .registers 10

    .line 51
    invoke-virtual {p1}, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;->getnUnit()I

    move-result p1

    if-eqz p1, :cond_8

    add-int/lit8 p1, p1, 0x1

    :cond_8
    const/4 v0, 0x2

    const-string v1, "%d%s"

    const/16 v2, 0x3e8

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lt p0, v2, :cond_54

    if-eqz p2, :cond_6c

    .line 62
    div-int/lit16 v5, p0, 0x3e8

    const/16 v6, 0x64

    if-lt v5, v6, :cond_30

    new-array p0, v0, [Ljava/lang/Object;

    .line 66
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p0, v3

    sget-object v0, Lcom/hozonauto/maplibs/utils/StringUtils;->unitDistArray:[Ljava/lang/String;

    add-int/2addr p1, v4

    aget-object p1, v0, p1

    aput-object p1, p0, v4

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6c

    :cond_30
    int-to-double v0, p0

    const-wide v5, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v5

    .line 68
    invoke-static {v0, v1}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object v0

    rem-int/2addr p0, v2

    if-nez p0, :cond_3f

    goto :goto_40

    :cond_3f
    move v3, v4

    :goto_40
    invoke-virtual {v0, v3, v4}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/hozonauto/maplibs/utils/StringUtils;->unitDistArray:[Ljava/lang/String;

    add-int/2addr p1, v4

    aget-object p0, p0, p1

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6c

    :cond_54
    if-eqz p2, :cond_6c

    new-array v0, v0, [Ljava/lang/Object;

    .line 74
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v0, v3

    sget-object p0, Lcom/hozonauto/maplibs/utils/StringUtils;->unitDistArray:[Ljava/lang/String;

    add-int/2addr p1, v3

    aget-object p0, p0, p1

    aput-object p0, v0, v4

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6c
    :goto_6c
    return-void
.end method

.method public static isNotEmpty(Ljava/lang/String;)Z
    .registers 1

    if-eqz p0, :cond_b

    .line 80
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x1

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x0

    return p0
.end method

.method public static singleNumberForWeek(I)Ljava/lang/String;
    .registers 3

    .line 94
    rem-int/lit8 p0, p0, 0xa

    packed-switch p0, :pswitch_data_34

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " singleNumberForWeek number:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "StringUtils"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, ""

    goto :goto_32

    :pswitch_1e
    const-string p0, "\u516d"

    goto :goto_32

    :pswitch_21
    const-string p0, "\u4e94"

    goto :goto_32

    :pswitch_24
    const-string p0, "\u56db"

    goto :goto_32

    :pswitch_27
    const-string p0, "\u4e09"

    goto :goto_32

    :pswitch_2a
    const-string p0, "\u4e8c"

    goto :goto_32

    :pswitch_2d
    const-string p0, "\u4e00"

    goto :goto_32

    :pswitch_30
    const-string p0, "\u65e5"

    :goto_32
    return-object p0

    nop

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
    .end packed-switch
.end method
