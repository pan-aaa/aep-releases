.class public Lcom/hozonauto/commonbase/log/LogcatStrategy;
.super Ljava/lang/Object;
.source "LogcatStrategy.java"

# interfaces
.implements Lcom/orhanobut/logger/LogStrategy;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;
    }
.end annotation


# instance fields
.field private mMills:J

.field private final mTag:Ljava/lang/String;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;)V
    .registers 4

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 23
    iput-wide v0, p0, Lcom/hozonauto/commonbase/log/LogcatStrategy;->mMills:J

    .line 26
    invoke-static {p1}, Lcom/hozonauto/commonbase/log/LogcatStrategy;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    iget-object p1, p1, Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;->tag:Ljava/lang/String;

    iput-object p1, p0, Lcom/hozonauto/commonbase/log/LogcatStrategy;->mTag:Ljava/lang/String;

    return-void
.end method

.method static checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1
    .param p0    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)TT;"
        }
    .end annotation

    if-eqz p0, :cond_3

    return-object p0

    :cond_3
    const/4 p0, 0x0

    .line 81
    throw p0
.end method

.method private formatTag(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 47
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/hozonauto/commonbase/log/LogcatStrategy;->mTag:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/commonbase/log/LogcatStrategy;->mTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 50
    :cond_25
    iget-object p1, p0, Lcom/hozonauto/commonbase/log/LogcatStrategy;->mTag:Ljava/lang/String;

    return-object p1
.end method

.method public static newBuilder()Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 55
    new-instance v0, Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;-><init>(Lcom/hozonauto/commonbase/log/LogcatStrategy$1;)V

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

    .line 33
    invoke-static {p3}, Lcom/hozonauto/commonbase/log/LogcatStrategy;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/commonbase/log/LogcatStrategy;->mMills:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x927c0

    cmp-long v0, v0, v2

    if-lez v0, :cond_22

    .line 37
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/commonbase/log/LogcatStrategy;->mMills:J

    .line 38
    iget-object v0, p0, Lcom/hozonauto/commonbase/log/LogcatStrategy;->mTag:Ljava/lang/String;

    const-string v1, "MultiWindowVersion="

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/log/LogcatStrategy;->formatTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 42
    :cond_22
    invoke-static {p1, p2, p3}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    return-void
.end method
