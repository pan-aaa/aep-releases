.class Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$3;
.super Ljava/lang/Object;
.source "SoundIconViewHelper.java"

# interfaces
.implements Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter$SoundIconCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundIconRecyclerView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)V
    .registers 2

    .line 255
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSoundTypeSelect(I)V
    .registers 6

    .line 258
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u97f3\u6e90\u5207\u6362_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getNextSourceName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 259
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$600(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;I)V

    return-void
.end method
