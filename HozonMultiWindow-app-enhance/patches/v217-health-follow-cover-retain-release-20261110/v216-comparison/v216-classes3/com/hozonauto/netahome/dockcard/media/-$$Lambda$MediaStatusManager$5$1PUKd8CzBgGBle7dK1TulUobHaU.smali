.class public final synthetic Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$1PUKd8CzBgGBle7dK1TulUobHaU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:I

.field private final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(ILjava/util/List;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$1PUKd8CzBgGBle7dK1TulUobHaU;->f$0:I

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$1PUKd8CzBgGBle7dK1TulUobHaU;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$1PUKd8CzBgGBle7dK1TulUobHaU;->f$0:I

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$1PUKd8CzBgGBle7dK1TulUobHaU;->f$1:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->lambda$onLyricChanged$1(ILjava/util/List;)V

    return-void
.end method
