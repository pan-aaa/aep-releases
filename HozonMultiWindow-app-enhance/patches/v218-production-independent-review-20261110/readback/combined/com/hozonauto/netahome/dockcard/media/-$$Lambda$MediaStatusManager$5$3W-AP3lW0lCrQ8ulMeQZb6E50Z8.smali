.class public final synthetic Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$3W-AP3lW0lCrQ8ulMeQZb6E50Z8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:I

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$3W-AP3lW0lCrQ8ulMeQZb6E50Z8;->f$0:I

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$3W-AP3lW0lCrQ8ulMeQZb6E50Z8;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$3W-AP3lW0lCrQ8ulMeQZb6E50Z8;->f$0:I

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$3W-AP3lW0lCrQ8ulMeQZb6E50Z8;->f$1:I

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->lambda$onRepeatModeChanged$3(II)V

    return-void
.end method
