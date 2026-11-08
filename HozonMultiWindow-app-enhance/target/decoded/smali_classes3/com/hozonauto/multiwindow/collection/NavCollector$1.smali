.class Lcom/hozonauto/multiwindow/collection/NavCollector$1;
.super Ljava/lang/Object;
.source "NavCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/collection/NavCollector;->ensureWriter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 75
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$000()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 76
    goto :goto_a

    :catchall_4
    move-exception v0

    const-string v0, "\u91c7\u96c6\u7ebf\u7a0b\u505c\u6b62"

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$100(Ljava/lang/String;)V

    .line 77
    :goto_a
    return-void
.end method
