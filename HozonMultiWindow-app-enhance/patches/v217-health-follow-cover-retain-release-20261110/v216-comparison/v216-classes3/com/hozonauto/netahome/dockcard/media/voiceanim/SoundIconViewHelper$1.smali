.class Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$1;
.super Landroid/view/ViewOutlineProvider;
.source "SoundIconViewHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundIconView()V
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

    .line 147
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 9

    .line 150
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->access$100(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_10:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
