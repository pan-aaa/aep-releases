.class public Lcom/hozonauto/commonbase/log/FileLogAdapter;
.super Ljava/lang/Object;
.source "FileLogAdapter.java"

# interfaces
.implements Lcom/orhanobut/logger/LogAdapter;


# instance fields
.field private final formatStrategy:Lcom/orhanobut/logger/FormatStrategy;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-static {}, Lcom/hozonauto/commonbase/log/FileFormatStrategy;->newBuilder()Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/log/FileFormatStrategy$Builder;->build()Lcom/hozonauto/commonbase/log/FileFormatStrategy;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/log/FileLogAdapter;->formatStrategy:Lcom/orhanobut/logger/FormatStrategy;

    return-void
.end method


# virtual methods
.method public isLoggable(ILjava/lang/String;)Z
    .registers 3
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 p1, 0x1

    return p1
.end method

.method public log(ILjava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 38
    iget-object v0, p0, Lcom/hozonauto/commonbase/log/FileLogAdapter;->formatStrategy:Lcom/orhanobut/logger/FormatStrategy;

    invoke-interface {v0, p1, p2, p3}, Lcom/orhanobut/logger/FormatStrategy;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
