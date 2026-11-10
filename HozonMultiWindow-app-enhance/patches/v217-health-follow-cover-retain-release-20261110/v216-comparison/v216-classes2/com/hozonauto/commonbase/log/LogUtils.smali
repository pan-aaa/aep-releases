.class public Lcom/hozonauto/commonbase/log/LogUtils;
.super Ljava/lang/Object;
.source "LogUtils.java"


# static fields
.field private static isLog:Z = true

.field public static mLogPath:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static d(Ljava/lang/String;)V
    .registers 2

    const-string v0, "NetaMulti"

    .line 93
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 84
    sget-boolean v0, Lcom/hozonauto/commonbase/log/LogUtils;->isLog:Z

    if-eqz v0, :cond_11

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_11

    .line 87
    :cond_b
    invoke-static {p1}, Lcom/hozonauto/commonbase/log/LogUtils;->formatMsg(Ljava/lang/String;)Ljava/lang/String;

    .line 89
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    :goto_11
    return-void
.end method

.method public static varargs d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 169
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/log/LogUtils;->getLogMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 170
    sget-boolean p2, Lcom/hozonauto/commonbase/log/LogUtils;->isLog:Z

    if-eqz p2, :cond_15

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_f

    goto :goto_15

    .line 173
    :cond_f
    invoke-static {p1}, Lcom/hozonauto/commonbase/log/LogUtils;->formatMsg(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_15
    :goto_15
    return-void
.end method

.method public static e(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 147
    invoke-static {p0}, Lcom/hozonauto/commonbase/log/LogUtils;->formatMsg(Ljava/lang/String;)Ljava/lang/String;

    const-string v0, "NetaMulti"

    invoke-static {v0, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 140
    sget-boolean v0, Lcom/hozonauto/commonbase/log/LogUtils;->isLog:Z

    if-eqz v0, :cond_22

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_22

    .line 143
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NetaMultiError_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/hozonauto/commonbase/log/LogUtils;->formatMsg(Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_22
    :goto_22
    return-void
.end method

.method private static formatMsg(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    return-object p0
.end method

.method private static varargs getLogMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_1a

    .line 193
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1a

    .line 196
    :cond_9
    invoke-static {p1}, Lcom/hozonauto/commonbase/log/LogUtils;->toParamsString([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    .line 197
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 198
    invoke-static {v0, p0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->msgFromParams(Ljava/lang/StringBuffer;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 199
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1a
    :goto_1a
    const-string p0, ""

    return-object p0
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 97
    sget-boolean v0, Lcom/hozonauto/commonbase/log/LogUtils;->isLog:Z

    if-eqz v0, :cond_11

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_11

    .line 100
    :cond_b
    invoke-static {p1}, Lcom/hozonauto/commonbase/log/LogUtils;->formatMsg(Ljava/lang/String;)Ljava/lang/String;

    .line 101
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    :goto_11
    return-void
.end method

.method public static varargs i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 177
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/log/LogUtils;->getLogMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 178
    sget-boolean p2, Lcom/hozonauto/commonbase/log/LogUtils;->isLog:Z

    if-eqz p2, :cond_15

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_f

    goto :goto_15

    .line 181
    :cond_f
    invoke-static {p1}, Lcom/hozonauto/commonbase/log/LogUtils;->formatMsg(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_15
    :goto_15
    return-void
.end method

.method public static init(ZLjava/lang/String;)V
    .registers 2

    .line 47
    sput-object p1, Lcom/hozonauto/commonbase/log/LogUtils;->mLogPath:Ljava/lang/String;

    .line 48
    new-instance p1, Lcom/hozonauto/commonbase/log/MapLoggerPrinter;

    invoke-direct {p1}, Lcom/hozonauto/commonbase/log/MapLoggerPrinter;-><init>()V

    invoke-static {p1}, Lcom/orhanobut/logger/Logger;->printer(Lcom/orhanobut/logger/Printer;)V

    .line 49
    invoke-static {p0}, Lcom/hozonauto/commonbase/log/LogUtils;->setLogType(Z)V

    .line 50
    new-instance p0, Lcom/hozonauto/commonbase/log/LogUtils$1;

    invoke-direct {p0}, Lcom/hozonauto/commonbase/log/LogUtils$1;-><init>()V

    invoke-static {p0}, Ltimber/log/Timber;->plant(Ltimber/log/Timber$Tree;)V

    return-void
.end method

.method private static varargs msgFromParams(Ljava/lang/StringBuffer;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    :cond_3
    if-nez p2, :cond_9

    .line 227
    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void

    :cond_9
    const-string v0, "\\{\\?\\}"

    .line 230
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 231
    array-length v0, p1

    array-length v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    :goto_16
    if-ge v1, v0, :cond_25

    .line 233
    aget-object v2, p2, v1

    .line 234
    aget-object v3, p1, v1

    invoke-virtual {p0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 236
    :cond_25
    :goto_25
    array-length p2, p1

    if-ge v0, p2, :cond_30

    .line 237
    aget-object p2, p1, v0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_25

    :cond_30
    return-void
.end method

.method public static setLogType(Z)V
    .registers 2

    .line 66
    invoke-static {}, Lcom/orhanobut/logger/Logger;->clearLogAdapters()V

    if-eqz p0, :cond_d

    .line 68
    new-instance p0, Lcom/hozonauto/commonbase/log/FileLogAdapter;

    invoke-direct {p0}, Lcom/hozonauto/commonbase/log/FileLogAdapter;-><init>()V

    invoke-static {p0}, Lcom/orhanobut/logger/Logger;->addLogAdapter(Lcom/orhanobut/logger/LogAdapter;)V

    .line 70
    :cond_d
    invoke-static {}, Lcom/hozonauto/commonbase/log/LogcatStrategy;->newBuilder()Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;

    move-result-object p0

    const-string v0, "3.10.25.1411.534eb14.P"

    invoke-virtual {p0, v0}, Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;->tag(Ljava/lang/String;)Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;

    invoke-virtual {p0}, Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;->build()Lcom/hozonauto/commonbase/log/LogcatStrategy;

    move-result-object p0

    .line 71
    new-instance v0, Lcom/hozonauto/commonbase/log/SimpleLogAdapter;

    invoke-direct {v0, p0}, Lcom/hozonauto/commonbase/log/SimpleLogAdapter;-><init>(Lcom/orhanobut/logger/LogStrategy;)V

    invoke-static {v0}, Lcom/orhanobut/logger/Logger;->addLogAdapter(Lcom/orhanobut/logger/LogAdapter;)V

    return-void
.end method

.method public static t(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3
    .param p1    # Ljava/lang/Throwable;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 152
    sget-boolean v0, Lcom/hozonauto/commonbase/log/LogUtils;->isLog:Z

    if-nez v0, :cond_5

    return-void

    .line 155
    :cond_5
    invoke-static {p0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object p0

    invoke-virtual {p0, p1}, Ltimber/log/Timber$Tree;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static varargs toParamsString([Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 7

    if-eqz p0, :cond_1b

    .line 204
    array-length v0, p0

    if-lez v0, :cond_1b

    .line 205
    array-length v0, p0

    new-array v0, v0, [Ljava/lang/Object;

    .line 207
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_b
    if-ge v2, v1, :cond_1c

    aget-object v4, p0, v2

    add-int/lit8 v5, v3, 0x1

    .line 208
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v3

    add-int/lit8 v2, v2, 0x1

    move v3, v5

    goto :goto_b

    :cond_1b
    const/4 v0, 0x0

    :cond_1c
    return-object v0
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 119
    sget-boolean v0, Lcom/hozonauto/commonbase/log/LogUtils;->isLog:Z

    if-eqz v0, :cond_11

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_11

    .line 122
    :cond_b
    invoke-static {p1}, Lcom/hozonauto/commonbase/log/LogUtils;->formatMsg(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    :goto_11
    return-void
.end method
