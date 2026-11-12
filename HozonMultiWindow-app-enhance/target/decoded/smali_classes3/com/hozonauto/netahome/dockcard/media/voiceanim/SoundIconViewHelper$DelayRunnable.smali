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
.field private final selectedLease:Ljava/lang/Object;

.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)V
    .locals 1

    .line 347
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->capturePendingLease(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;->selectedLease:Ljava/lang/Object;
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 350
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;->selectedLease:Ljava/lang/Object;
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingLeaseCurrent(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :selected_callback_current
    return-void
    :selected_callback_current

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$300(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;ZZZ)V

    return-void
.end method
