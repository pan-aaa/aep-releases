.class Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;
.super Ljava/lang/Object;
.source "CardShowManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navi/manager/CardShowManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SRCardExpandRunnable"
.end annotation


# instance fields
.field private isExpand:Z

.field private isSrCardShow:Z

.field final synthetic this$0:Lcom/hozonauto/maplibs/navi/manager/CardShowManager;


# direct methods
.method private constructor <init>(Lcom/hozonauto/maplibs/navi/manager/CardShowManager;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;->this$0:Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/maplibs/navi/manager/CardShowManager;Lcom/hozonauto/maplibs/navi/manager/CardShowManager$1;)V
    .locals 0

    .line 166
    invoke-direct {p0, p1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;-><init>(Lcom/hozonauto/maplibs/navi/manager/CardShowManager;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 180
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;->this$0:Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->access$200(Lcom/hozonauto/maplibs/navi/manager/CardShowManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;

    .line 181
    iget-boolean v2, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;->isExpand:Z

    iget-boolean v3, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;->isSrCardShow:Z

    invoke-interface {v1, v2, v3}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;->onSRCardExpandStatusChanged(ZZ)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setExpandStatus(Z)V
    .locals 0

    .line 171
    iput-boolean p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;->isExpand:Z

    return-void
.end method

.method public setSrCardStatus(Z)V
    .locals 0

    .line 175
    iput-boolean p1, p0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$SRCardExpandRunnable;->isSrCardShow:Z

    return-void
.end method
