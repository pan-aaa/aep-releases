.class Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;
.super Ljava/lang/Object;
.source "SoundIconViewHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DelayRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)V
    .registers 2

    .line 347
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 350
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$300(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;ZZZ)V

    return-void
.end method
