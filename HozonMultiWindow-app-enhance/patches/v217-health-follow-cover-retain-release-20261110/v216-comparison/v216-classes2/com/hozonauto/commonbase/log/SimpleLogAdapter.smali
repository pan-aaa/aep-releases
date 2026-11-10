.class public Lcom/hozonauto/commonbase/log/SimpleLogAdapter;
.super Ljava/lang/Object;
.source "SimpleLogAdapter.java"

# interfaces
.implements Lcom/orhanobut/logger/LogAdapter;


# instance fields
.field mStrategy:Lcom/orhanobut/logger/LogStrategy;


# direct methods
.method public constructor <init>(Lcom/orhanobut/logger/LogStrategy;)V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/hozonauto/commonbase/log/SimpleLogAdapter;->mStrategy:Lcom/orhanobut/logger/LogStrategy;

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

    .line 30
    iget-object v0, p0, Lcom/hozonauto/commonbase/log/SimpleLogAdapter;->mStrategy:Lcom/orhanobut/logger/LogStrategy;

    invoke-interface {v0, p1, p2, p3}, Lcom/orhanobut/logger/LogStrategy;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
