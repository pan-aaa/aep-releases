.class public Lcom/hozonauto/commonbase/log/FileFormatStrategy;
.super Ljava/lang/Object;
.source "FileFormatStrategy.java"

# interfaces
.implements Lcom/orhanobut/logger/FormatStrategy;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;
    }
.end annotation


# static fields
.field private static final NEW_LINE:Ljava/lang/String;


# instance fields
.field private final date:Ljava/util/Date;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final dateFormat:Ljava/text/SimpleDateFormat;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final logStrategy:Lcom/orhanobut/logger/LogStrategy;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "line.separator"

    .line 34
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/commonbase/log/FileFormatStrategy;->NEW_LINE:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;)V
    .registers 3
    .param p1    # Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iget-object v0, p1, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->date:Ljava/util/Date;

    iput-object v0, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy;->date:Ljava/util/Date;

    .line 48
    iget-object v0, p1, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->dateFormat:Ljava/text/SimpleDateFormat;

    iput-object v0, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy;->dateFormat:Ljava/text/SimpleDateFormat;

    .line 49
    iget-object v0, p1, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->logStrategy:Lcom/orhanobut/logger/LogStrategy;

    iput-object v0, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy;->logStrategy:Lcom/orhanobut/logger/LogStrategy;

    .line 50
    iget-object p1, p1, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->tag:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;Lcom/hozonauto/commonbase/log/FileFormatStrategy$1;)V
    .registers 3

    .line 32
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/log/FileFormatStrategy;-><init>(Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;)V

    return-void
.end method

.method public static newBuilder()Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 55
    new-instance v0, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;-><init>(Lcom/hozonauto/commonbase/log/FileFormatStrategy$1;)V

    return-object v0
.end method


# virtual methods
.method public log(ILjava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 63
    iget-object v0, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy;->date:Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Date;->setTime(J)V

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 66
    iget-object v1, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-object v2, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy;->date:Ljava/util/Date;

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "-"

    .line 70
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    .line 72
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/log/FileFormatStrategy;->logLevel(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    .line 81
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    sget-object p3, Lcom/hozonauto/commonbase/log/FileFormatStrategy;->NEW_LINE:Ljava/lang/String;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    iget-object p3, p0, Lcom/hozonauto/commonbase/log/FileFormatStrategy;->logStrategy:Lcom/orhanobut/logger/LogStrategy;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, p1, p2, v0}, Lcom/orhanobut/logger/LogStrategy;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method logLevel(I)Ljava/lang/String;
    .registers 2

    packed-switch p1, :pswitch_data_18

    const-string p1, "UNKNOWN"

    return-object p1

    :pswitch_6
    const-string p1, "ASSERT"

    return-object p1

    :pswitch_9
    const-string p1, "E"

    return-object p1

    :pswitch_c
    const-string p1, "W"

    return-object p1

    :pswitch_f
    const-string p1, "I"

    return-object p1

    :pswitch_12
    const-string p1, "D"

    return-object p1

    :pswitch_15
    const-string p1, "V"

    return-object p1

    :pswitch_data_18
    .packed-switch 0x2
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method
