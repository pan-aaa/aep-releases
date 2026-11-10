.class Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;
.super Ljava/lang/Object;
.source "FileLogStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/log/FileLogStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "LogFileHelper"
.end annotation


# instance fields
.field private final mFolder:Ljava/lang/String;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final mMaxFileSize:J

.field private final mMaxFiles:J


# direct methods
.method constructor <init>(Ljava/lang/String;JJ)V
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p1, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->mFolder:Ljava/lang/String;

    .line 113
    iput-wide p2, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->mMaxFileSize:J

    .line 114
    iput-wide p4, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->mMaxFiles:J

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;ZLjava/lang/String;)Z
    .registers 3

    .line 104
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->writeLog(ZLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private getFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 8

    if-eqz p1, :cond_48

    .line 189
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_48

    .line 192
    :cond_9
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 193
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    int-to-long v1, v1

    iget-wide v3, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->mMaxFiles:J

    cmp-long v1, v1, v3

    const/4 v2, 0x0

    if-ltz v1, :cond_2e

    .line 194
    new-instance v1, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper$1;-><init>(Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 204
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 206
    :cond_2e
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v0

    const-string v1, "logFileName"

    invoke-virtual {v0, v1, p2}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p2, v0, v2

    const-string p2, "%s.log"

    .line 207
    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 208
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0

    :cond_48
    :goto_48
    const/4 p1, 0x0

    return-object p1
.end method

.method private getLogFile(ZLjava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 13
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 156
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 157
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_29

    .line 158
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_29

    .line 159
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " getLogFile mkdirs error, folderName="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "FileLogStrategy"

    invoke-static {p2, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_29
    const/4 p2, 0x0

    const/4 v1, 0x1

    const-string v2, "%s.log"

    if-eqz p1, :cond_4e

    .line 165
    new-instance p1, Ljava/io/File;

    new-array v1, v1, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "NetaSr_immediate_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    aput-object p3, v1, p2

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_b6

    .line 167
    :cond_4e
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object p1

    const-string v3, ""

    const-string v4, "logFileName"

    invoke-virtual {p1, v4, v3}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 168
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_65

    .line 169
    invoke-direct {p0, v0, p3}, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->getFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    goto :goto_b6

    :cond_65
    const-string v4, "NetaSr_"

    .line 171
    invoke-virtual {p1, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 172
    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->stringToDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    if-eqz v3, :cond_b2

    .line 173
    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->isSameDay(JJ)Z

    move-result v3

    if-eqz v3, :cond_b2

    .line 174
    new-instance v3, Ljava/io/File;

    new-array v1, v1, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, p2

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 175
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_ad

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide p1

    iget-wide v1, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->mMaxFileSize:J

    cmp-long p1, p1, v1

    if-gez p1, :cond_ad

    move-object p1, v3

    goto :goto_b6

    .line 178
    :cond_ad
    invoke-direct {p0, v0, p3}, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->getFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    goto :goto_b6

    .line 181
    :cond_b2
    invoke-direct {p0, v0, p3}, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->getFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    :goto_b6
    return-object p1
.end method

.method private writeLog(Ljava/io/FileWriter;Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/io/FileWriter;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    invoke-virtual {p1, p2}, Ljava/io/FileWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    return-void
.end method

.method private writeLog(ZLjava/lang/String;)Z
    .registers 7
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NetaSr_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->getCurrentDateBySimple()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 120
    iget-object v1, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->mFolder:Ljava/lang/String;

    invoke-direct {p0, p1, v1, v0}, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->getLogFile(ZLjava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_1f

    return v0

    :cond_1f
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 126
    :try_start_21
    new-instance v3, Ljava/io/FileWriter;

    invoke-direct {v3, p1, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_26} :catch_32

    .line 128
    :try_start_26
    invoke-direct {p0, v3, p2}, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->writeLog(Ljava/io/FileWriter;Ljava/lang/String;)V

    .line 130
    invoke-virtual {v3}, Ljava/io/FileWriter;->flush()V

    .line 131
    invoke-virtual {v3}, Ljava/io/FileWriter;->close()V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_2f} :catch_31

    move v0, v1

    goto :goto_3a

    :catch_31
    move-object v2, v3

    :catch_32
    if-eqz v2, :cond_3a

    .line 136
    :try_start_34
    invoke-virtual {v2}, Ljava/io/FileWriter;->flush()V

    .line 137
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_3a} :catch_3a

    :catch_3a
    :cond_3a
    :goto_3a
    return v0
.end method
