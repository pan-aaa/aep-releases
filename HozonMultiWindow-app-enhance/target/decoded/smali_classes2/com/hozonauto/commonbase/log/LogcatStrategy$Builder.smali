.class public Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;
.super Ljava/lang/Object;
.source "LogcatStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/log/LogcatStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field tag:Ljava/lang/String;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "LOGCAT_LOGGER"

    .line 59
    iput-object v0, p0, Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;->tag:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/commonbase/log/LogcatStrategy$1;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/hozonauto/commonbase/log/LogcatStrategy;
    .locals 1
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 74
    new-instance v0, Lcom/hozonauto/commonbase/log/LogcatStrategy;

    invoke-direct {v0, p0}, Lcom/hozonauto/commonbase/log/LogcatStrategy;-><init>(Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;)V

    return-object v0
.end method

.method public tag(Ljava/lang/String;)Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 68
    iput-object p1, p0, Lcom/hozonauto/commonbase/log/LogcatStrategy$Builder;->tag:Ljava/lang/String;

    return-object p0
.end method
