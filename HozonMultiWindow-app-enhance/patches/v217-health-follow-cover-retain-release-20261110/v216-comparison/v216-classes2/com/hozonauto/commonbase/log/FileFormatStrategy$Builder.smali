.class public final Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;
.super Ljava/lang/Object;
.source "FileFormatStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/log/FileFormatStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field date:Ljava/util/Date;

.field dateFormat:Ljava/text/SimpleDateFormat;

.field logStrategy:Lcom/orhanobut/logger/LogStrategy;

.field tag:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "PRETTY_LOGGER"

    .line 127
    iput-object v0, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->tag:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/commonbase/log/FileFormatStrategy$1;)V
    .registers 2

    .line 120
    invoke-direct {p0}, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/hozonauto/commonbase/log/FileFormatStrategy;
    .registers 9
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->date:Ljava/util/Date;

    if-nez v0, :cond_b

    .line 159
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->date:Ljava/util/Date;

    .line 161
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->dateFormat:Ljava/text/SimpleDateFormat;

    if-nez v0, :cond_1c

    .line 162
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "yyyy.MM.dd HH:mm:ss.SSS"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->dateFormat:Ljava/text/SimpleDateFormat;

    .line 164
    :cond_1c
    iget-object v0, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->logStrategy:Lcom/orhanobut/logger/LogStrategy;

    if-nez v0, :cond_34

    .line 165
    new-instance v0, Lcom/hozonauto/commonbase/log/FileLogStrategy;

    new-instance v7, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;

    sget-object v2, Lcom/hozonauto/commonbase/log/LogUtils;->mLogPath:Ljava/lang/String;

    const-wide/32 v3, 0x1400000

    const-wide/16 v5, 0x14

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;-><init>(Ljava/lang/String;JJ)V

    invoke-direct {v0, v7}, Lcom/hozonauto/commonbase/log/FileLogStrategy;-><init>(Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->logStrategy:Lcom/orhanobut/logger/LogStrategy;

    .line 167
    :cond_34
    new-instance v0, Lcom/hozonauto/commonbase/log/FileFormatStrategy;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/commonbase/log/FileFormatStrategy;-><init>(Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;Lcom/hozonauto/commonbase/log/FileFormatStrategy$1;)V

    return-object v0
.end method
