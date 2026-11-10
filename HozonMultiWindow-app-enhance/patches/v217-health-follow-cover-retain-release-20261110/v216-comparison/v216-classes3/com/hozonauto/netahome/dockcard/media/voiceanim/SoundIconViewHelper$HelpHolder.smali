.class Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$HelpHolder;
.super Ljava/lang/Object;
.source "SoundIconViewHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HelpHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 62
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$HelpHolder;->sInstance:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
    .registers 1

    .line 61
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$HelpHolder;->sInstance:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    return-object v0
.end method
