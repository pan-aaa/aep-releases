.class public Lcom/hozonauto/maplibs/utils/NaviUiUtil;
.super Ljava/lang/Object;
.source "NaviUiUtil.java"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static formatArrTime(I)Ljava/lang/String;
    .registers 5

    .line 73
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    mul-int/lit16 p0, p0, 0x3e8

    int-to-long v2, p0

    add-long/2addr v0, v2

    .line 74
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v2, "HH:mm"

    invoke-direct {p0, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 75
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 76
    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getCalendarForDate(Ljava/util/Date;)Ljava/util/Calendar;
    .registers 2

    .line 93
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 94
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    return-object v0
.end method

.method public static getDayNum(I)I
    .registers 7

    .line 81
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 82
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 83
    new-instance v3, Ljava/util/Date;

    mul-int/lit16 p0, p0, 0x3e8

    int-to-long v4, p0

    add-long/2addr v0, v4

    invoke-direct {v3, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 84
    invoke-static {v2}, Lcom/hozonauto/maplibs/utils/NaviUiUtil;->getCalendarForDate(Ljava/util/Date;)Ljava/util/Calendar;

    move-result-object p0

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    .line 85
    invoke-static {v3}, Lcom/hozonauto/maplibs/utils/NaviUiUtil;->getCalendarForDate(Ljava/util/Date;)Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    sub-int/2addr v0, p0

    return v0
.end method

.method public static getDistance(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_29

    const-string v0, "\u7c73"

    .line 146
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 147
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_16
    const-string v0, "\u516c\u91cc"

    .line 148
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 149
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_29
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getDistanceUnit(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_14

    const-string v0, "\u7c73"

    .line 157
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    return-object v0

    :cond_b
    const-string v0, "\u516c\u91cc"

    .line 159
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    return-object v0

    :cond_14
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getDrawableID(Ljava/lang/String;)I
    .registers 3

    .line 132
    const-class v0, Lcom/hozonauto/maplibs/R$drawable;

    .line 133
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 135
    :try_start_8
    invoke-virtual {v0, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 136
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_10} :catch_11

    goto :goto_16

    :catch_11
    move-exception p0

    .line 138
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_15
    const/4 p0, 0x0

    :goto_16
    return p0
.end method

.method public static getRoadArriveTime(I)Ljava/lang/String;
    .registers 6

    .line 48
    invoke-static {p0}, Lcom/hozonauto/maplibs/utils/NaviUiUtil;->getDayNum(I)I

    move-result v0

    .line 49
    invoke-static {p0}, Lcom/hozonauto/maplibs/utils/NaviUiUtil;->formatArrTime(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, ""

    const/4 v2, 0x1

    if-ne v0, v2, :cond_10

    const-string v1, "\u6b21\u65e5"

    goto :goto_3b

    :cond_10
    const/4 v3, 0x2

    if-ne v0, v3, :cond_16

    const-string v1, "\u540e\u5929"

    goto :goto_3b

    :cond_16
    if-le v0, v3, :cond_3b

    .line 57
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    const/4 v4, 0x5

    .line 58
    invoke-virtual {v3, v4, v0}, Ljava/util/Calendar;->add(II)V

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\u5468"

    .line 60
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x7

    .line 61
    invoke-virtual {v3, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    sub-int/2addr v1, v2

    invoke-static {v1}, Lcom/hozonauto/maplibs/utils/StringUtils;->singleNumberForWeek(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 68
    :cond_3b
    :goto_3b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u5230"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
