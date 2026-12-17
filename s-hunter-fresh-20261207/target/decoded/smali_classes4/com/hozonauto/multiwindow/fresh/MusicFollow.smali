.class public final Lcom/hozonauto/multiwindow/fresh/MusicFollow;
.super Ljava/lang/Object;
.source "MusicFollow.java"

# interfaces
.implements Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;
.implements Ljava/lang/Runnable;


# static fields
.field private static active:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/multiwindow/fresh/MusicFollow;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private applied:Landroid/media/session/MediaSession$Token;

.field private final changes:Landroid/media/session/MediaController$Callback;

.field private lastSelectionAt:J

.field private lastSelectionToken:Landroid/media/session/MediaSession$Token;

.field private lastSkipAt:J

.field private final main:Landroid/os/Handler;

.field private manager:Landroid/media/session/MediaSessionManager;

.field private oemPending:Z

.field private oemPlaying:I

.field private operation:J

.field private final owner:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

.field private scheduled:Z

.field private selectionAttempts:I

.field private skipCode:I

.field private started:Z

.field private suppressed:Landroid/media/session/MediaSession$Token;

.field private waiting:Z

.field private final watching:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Landroid/media/session/MediaSession$Token;",
            "Landroid/media/session/MediaController;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 20
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->active:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->main:Landroid/os/Handler;

    .line 23
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->watching:Ljava/util/LinkedHashMap;

    .line 31
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicFollow;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->changes:Landroid/media/session/MediaController$Callback;

    .line 191
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->skipCode:I

    .line 36
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->owner:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/fresh/MusicFollow;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->schedule()V

    return-void
.end method

.method private eligible(Landroid/media/session/MediaController;)Z
    .locals 2

    .line 151
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->isPlaying(Landroid/media/session/MediaController;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 152
    :cond_0
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 153
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->factory(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->savedSource(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method static external(Ljava/lang/String;)Z
    .locals 1

    .line 39
    const-string v0, "of.mediaserver.hz"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "com.android.bluetooth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 40
    const-string v0, "com.android.car.radio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "com.android.server.telecom"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 39
    :goto_0
    return p0
.end method

.method private factory(Ljava/lang/String;)Z
    .locals 1

    .line 136
    const-string v0, "com.android.server.telecom"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->external(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isPlaying(Landroid/media/session/MediaController;)Z
    .locals 4

    .line 140
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 141
    :cond_0
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackInfo()Landroid/media/session/MediaController$PlaybackInfo;

    move-result-object v1

    .line 142
    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/media/session/MediaController$PlaybackInfo;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 143
    invoke-virtual {v1}, Landroid/media/session/MediaController$PlaybackInfo;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes;->getUsage()I

    move-result v1

    .line 144
    if-eq v1, v2, :cond_1

    if-eqz v1, :cond_1

    return v0

    .line 146
    :cond_1
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    .line 147
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getState()I

    move-result p1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_2

    move v0, v2

    :cond_2
    return v0
.end method

.method static manualOem()V
    .locals 1

    .line 98
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    .line 99
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manual()V

    .line 100
    :cond_0
    return-void
.end method

.method private mediaKeyPlaying(Ljava/util/List;)Landroid/media/session/MediaController;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)",
            "Landroid/media/session/MediaController;"
        }
    .end annotation

    .line 157
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    if-lt v0, v1, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    if-nez v0, :cond_0

    goto :goto_1

    .line 158
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0}, Landroid/media/session/MediaSessionManager;->getMediaKeyEventSession()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    .line 159
    if-nez v0, :cond_1

    return-object v2

    .line 160
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 161
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->eligible(Landroid/media/session/MediaController;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v1

    .line 162
    :cond_2
    goto :goto_0

    .line 163
    :cond_3
    return-object v2

    .line 157
    :cond_4
    :goto_1
    return-object v2
.end method

.method private observeSessions()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;"
        }
    .end annotation

    .line 242
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 243
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 244
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 245
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaController;

    .line 246
    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    .line 247
    invoke-virtual {v1, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->watching:Ljava/util/LinkedHashMap;

    invoke-virtual {v5, v4}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 249
    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->changes:Landroid/media/session/MediaController$Callback;

    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->main:Landroid/os/Handler;

    invoke-virtual {v3, v5, v6}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 250
    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->watching:Ljava/util/LinkedHashMap;

    invoke-virtual {v5, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    :cond_1
    goto :goto_0

    .line 253
    :cond_2
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->watching:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaSession$Token;

    .line 254
    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->watching:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaController;

    invoke-direct {p0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->unwatch(Landroid/media/session/MediaController;)V

    .line 255
    :cond_3
    goto :goto_1

    .line 256
    :cond_4
    return-object v0
.end method

.method public static oemState(IZ)V
    .locals 11

    .line 119
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    .line 120
    if-eqz v0, :cond_3

    if-gtz p0, :cond_0

    goto :goto_1

    .line 121
    :cond_0
    const-wide/16 v1, 0x1

    if-nez p1, :cond_1

    .line 122
    iget p1, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPlaying:I

    if-ne p1, p0, :cond_2

    .line 123
    const/4 p0, 0x0

    iput p0, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPlaying:I

    .line 124
    iput-boolean p0, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPending:Z

    .line 125
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_oem:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->unchanged:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide p0, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    add-long v9, p0, v1

    iput-wide v9, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto :goto_0

    .line 127
    :cond_1
    iget p1, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPlaying:I

    if-eq p0, p1, :cond_2

    .line 128
    iput p0, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPlaying:I

    .line 129
    const/4 p1, 0x1

    iput-boolean p1, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPending:Z

    .line 130
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_oem:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v6, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    add-long v9, v6, v1

    iput-wide v9, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const-wide/16 v7, 0x0

    move v6, p0

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 131
    invoke-direct {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->schedule()V

    .line 133
    :cond_2
    :goto_0
    return-void

    .line 120
    :cond_3
    :goto_1
    return-void
.end method

.method private playing(Ljava/util/List;)Landroid/media/session/MediaController;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)",
            "Landroid/media/session/MediaController;"
        }
    .end annotation

    .line 167
    nop

    .line 168
    nop

    .line 169
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, v0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaController;

    .line 170
    invoke-direct {p0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->eligible(Landroid/media/session/MediaController;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 171
    :cond_0
    nop

    .line 172
    add-int/lit8 v1, v1, 0x1

    .line 173
    move-object v2, v3

    goto :goto_0

    .line 174
    :cond_1
    const/4 p1, 0x1

    if-ne v1, p1, :cond_2

    move-object v0, v2

    :cond_2
    return-object v0
.end method

.method private playingCount(Ljava/util/List;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)I"
        }
    .end annotation

    .line 178
    nop

    .line 179
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->eligible(Landroid/media/session/MediaController;)Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 180
    :cond_1
    return v0
.end method

.method private returnToOem(I)V
    .locals 20

    .line 203
    move-object/from16 v0, p0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPending:Z

    .line 204
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->applied:Landroid/media/session/MediaSession$Token;

    .line 205
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->hasSelection()Z

    move-result v1

    const-wide/16 v2, 0x1

    if-nez v1, :cond_0

    .line 206
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_oem:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v7, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    add-long v10, v7, v2

    iput-wide v10, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const-wide/16 v8, 0x0

    move/from16 v7, p1

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 207
    return-void

    .line 209
    :cond_0
    iget-wide v4, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    add-long/2addr v4, v2

    iput-wide v4, v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    .line 210
    sget-object v12, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_oem:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v13, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v16, 0x0

    move/from16 v15, p1

    move-wide/from16 v18, v4

    invoke-static/range {v12 .. v19}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 211
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->oemSelected()V

    .line 212
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->hasSelection()Z

    move-result v1

    if-nez v1, :cond_1

    .line 213
    sget-object v12, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_oem:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v13, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v16, 0x0

    move/from16 v15, p1

    invoke-static/range {v12 .. v19}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto :goto_0

    .line 214
    :cond_1
    sget-object v12, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_oem:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v13, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v16, 0x0

    move/from16 v15, p1

    invoke-static/range {v12 .. v19}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 215
    :goto_0
    return-void
.end method

.method private schedule()V
    .locals 3

    .line 92
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->started:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->scheduled:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->main:Landroid/os/Handler;

    const-wide/16 v1, 0x78

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->scheduled:Z

    .line 93
    :cond_0
    return-void
.end method

.method private select(Landroid/media/session/MediaController;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;I)V
    .locals 12

    .line 218
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    .line 219
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->suppressed:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p1, v0}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 220
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->applied:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p1, v0}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->isSelected(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 221
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 222
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->lastSelectionToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p1, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 223
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->lastSelectionToken:Landroid/media/session/MediaSession$Token;

    .line 224
    const/4 v2, 0x0

    iput v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->selectionAttempts:I

    .line 226
    :cond_2
    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->selectionAttempts:I

    const/4 v3, 0x2

    if-ge v2, v3, :cond_5

    iget-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->lastSelectionAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x640

    cmp-long v2, v2, v4

    if-gez v2, :cond_3

    move v7, p3

    goto :goto_1

    .line 230
    :cond_3
    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->lastSelectionAt:J

    .line 231
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->selectionAttempts:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->selectionAttempts:I

    .line 232
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->applied:Landroid/media/session/MediaSession$Token;

    .line 233
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const-wide/16 v2, 0x1

    add-long v10, v0, v2

    iput-wide v10, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    .line 234
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_session:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v8, 0x0

    move v7, p3

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 235
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->owner:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-virtual {p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->select(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    .line 236
    invoke-virtual {p2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->isSelected(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 237
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_session:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v8, 0x0

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto :goto_0

    .line 238
    :cond_4
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_session:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v8, 0x0

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 239
    :goto_0
    return-void

    .line 226
    :cond_5
    move v7, p3

    .line 227
    :goto_1
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->rate_limit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v7}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->skip(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 228
    return-void
.end method

.method private skip(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V
    .locals 12

    .line 194
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->ordinal()I

    move-result v0

    .line 195
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 196
    iget v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->skipCode:I

    if-ne v0, v3, :cond_0

    iget-wide v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->lastSkipAt:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x5dc

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    return-void

    .line 197
    :cond_0
    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->skipCode:I

    .line 198
    iput-wide v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->lastSkipAt:J

    .line 199
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_session:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const-wide/16 v2, 0x1

    add-long v10, v0, v2

    iput-wide v10, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const-wide/16 v8, 0x0

    move-object v6, p1

    move v7, p2

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 200
    return-void
.end method

.method private stillPlaying(Ljava/util/List;Landroid/media/session/MediaSession$Token;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;",
            "Landroid/media/session/MediaSession$Token;",
            ")Z"
        }
    .end annotation

    .line 184
    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 185
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 186
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->isPlaying(Landroid/media/session/MediaController;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p1, 0x1

    return p1

    .line 187
    :cond_1
    goto :goto_0

    .line 188
    :cond_2
    return v0
.end method

.method private unwatch(Landroid/media/session/MediaController;)V
    .locals 9

    .line 85
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->changes:Landroid/media/session/MediaController$Callback;

    invoke-virtual {p1, v0}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_disconnected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const-wide/16 v6, 0x1

    add-long v7, v4, v6

    iput-wide v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 87
    :goto_0
    return-void
.end method


# virtual methods
.method manual()V
    .locals 21

    .line 103
    move-object/from16 v1, p0

    const/4 v0, 0x0

    iput-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPending:Z

    .line 104
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->applied:Landroid/media/session/MediaSession$Token;

    .line 105
    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    if-nez v3, :cond_0

    return-void

    .line 107
    :cond_0
    const-wide/16 v3, 0x1

    :try_start_0
    iget-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v5, v2}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v5

    .line 108
    invoke-direct {v1, v5}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->mediaKeyPlaying(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v6

    .line 109
    if-nez v6, :cond_1

    invoke-direct {v1, v5}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->playing(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v6

    .line 110
    :cond_1
    if-nez v6, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v6}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    :goto_0
    iput-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->suppressed:Landroid/media/session/MediaSession$Token;

    .line 111
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->suppressed:Landroid/media/session/MediaSession$Token;

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    :goto_1
    move v8, v0

    iget-wide v9, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    add-long v11, v9, v3

    iput-wide v11, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const-wide/16 v9, 0x0

    invoke-static/range {v5 .. v12}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 115
    goto :goto_2

    .line 113
    :catch_0
    move-exception v0

    .line 114
    sget-object v13, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v15, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    add-long/2addr v5, v3

    iput-wide v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    move-wide/from16 v19, v5

    invoke-static/range {v13 .. v20}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 116
    :goto_2
    return-void
.end method

.method public onActiveSessionsChanged(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)V"
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->schedule()V

    return-void
.end method

.method resume()V
    .locals 1

    .line 95
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->waiting:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->schedule()V

    :cond_0
    return-void
.end method

.method public run()V
    .locals 13

    .line 260
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->scheduled:Z

    .line 261
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->started:Z

    if-eqz v1, :cond_d

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p0, :cond_0

    goto/16 :goto_2

    .line 262
    :cond_0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->owner:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->ready()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->waiting:Z

    .line 263
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->waiting:Z

    if-eqz v1, :cond_1

    return-void

    .line 265
    :cond_1
    :try_start_0
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->observeSessions()Ljava/util/List;

    move-result-object v1

    .line 266
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->mediaKeyPlaying(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v3

    .line 267
    const/4 v4, 0x0

    if-eqz v3, :cond_4

    .line 268
    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v5

    .line 269
    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->suppressed:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v5, v6}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    return-void

    .line 270
    :cond_2
    iput-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->suppressed:Landroid/media/session/MediaSession$Token;

    .line 271
    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 272
    invoke-direct {p0, v5}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->factory(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 273
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->returnToOem(I)V

    .line 274
    return-void

    .line 276
    :cond_3
    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->savedSource(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v5

    .line 277
    if-eqz v5, :cond_4

    .line 278
    invoke-direct {p0, v3, v5, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->select(Landroid/media/session/MediaController;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;I)V

    .line 279
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPending:Z

    .line 280
    return-void

    .line 283
    :cond_4
    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPending:Z

    if-eqz v3, :cond_5

    .line 284
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPlaying:I

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->returnToOem(I)V

    .line 285
    return-void

    .line 287
    :cond_5
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->suppressed:Landroid/media/session/MediaSession$Token;

    if-eqz v3, :cond_7

    .line 288
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->suppressed:Landroid/media/session/MediaSession$Token;

    invoke-direct {p0, v1, v3}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->stillPlaying(Ljava/util/List;Landroid/media/session/MediaSession$Token;)Z

    move-result v3

    if-eqz v3, :cond_6

    return-void

    .line 289
    :cond_6
    iput-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->suppressed:Landroid/media/session/MediaSession$Token;

    .line 291
    :cond_7
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->playingCount(Ljava/util/List;)I

    move-result v3

    .line 292
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->playing(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v4

    .line 293
    if-nez v4, :cond_a

    .line 294
    if-le v3, v2, :cond_8

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->ambiguous_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->skip(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    goto :goto_0

    .line 295
    :cond_8
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->no_candidates:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->skip(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 296
    :cond_9
    :goto_0
    return-void

    .line 298
    :cond_a
    invoke-virtual {v4}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 299
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->factory(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 300
    invoke-direct {p0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->returnToOem(I)V

    .line 301
    return-void

    .line 303
    :cond_b
    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->savedSource(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v0

    .line 304
    if-eqz v0, :cond_c

    invoke-direct {p0, v4, v0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->select(Landroid/media/session/MediaController;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 307
    :cond_c
    goto :goto_1

    .line 305
    :catch_0
    move-exception v0

    .line 306
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_session:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const-wide/16 v2, 0x1

    add-long v11, v0, v2

    iput-wide v11, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    invoke-static/range {v5 .. v12}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 308
    :goto_1
    return-void

    .line 261
    :cond_d
    :goto_2
    return-void
.end method

.method start()V
    .locals 22

    .line 44
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->started:Z

    if-eqz v0, :cond_1

    .line 45
    iget-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->waiting:Z

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->owner:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->ready()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->schedule()V

    .line 46
    :cond_0
    return-void

    .line 48
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->started:Z

    .line 49
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->owner:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 50
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->active:Ljava/lang/ref/WeakReference;

    .line 51
    const-string v2, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    const-wide/16 v3, 0x1

    if-eqz v2, :cond_2

    .line 52
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unsupported:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->permission_denied:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v8, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    add-long v11, v8, v3

    iput-wide v11, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    invoke-static/range {v5 .. v12}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 53
    return-void

    .line 56
    :cond_2
    const/4 v2, 0x0

    :try_start_0
    const-string v5, "media_session"

    invoke-virtual {v0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    iput-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    .line 57
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    iget-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v5}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    .line 58
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v9, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    add-long v12, v9, v3

    iput-wide v12, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const/4 v9, 0x1

    const-wide/16 v10, 0x0

    invoke-static/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 59
    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->schedule()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    goto :goto_0

    .line 60
    :catch_0
    move-exception v0

    .line 61
    iput-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    .line 62
    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v15, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->component_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    add-long/2addr v5, v3

    iput-wide v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    move-wide/from16 v20, v5

    invoke-static/range {v14 .. v21}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 64
    :goto_0
    return-void
.end method

.method stop()V
    .locals 10

    .line 67
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->started:Z

    if-nez v0, :cond_0

    return-void

    .line 68
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->started:Z

    .line 69
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_1

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 70
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 71
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_2

    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, p0}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_disconnected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const-wide/16 v7, 0x1

    add-long v8, v5, v7

    iput-wide v8, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->operation:J

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 73
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->watching:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaController;

    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->unwatch(Landroid/media/session/MediaController;)V

    goto :goto_1

    .line 74
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->watching:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 75
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manager:Landroid/media/session/MediaSessionManager;

    .line 76
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->suppressed:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->applied:Landroid/media/session/MediaSession$Token;

    .line 77
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->scheduled:Z

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->waiting:Z

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPending:Z

    .line 78
    iput v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->oemPlaying:I

    .line 79
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->lastSelectionToken:Landroid/media/session/MediaSession$Token;

    .line 80
    iput v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->selectionAttempts:I

    .line 81
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->lastSkipAt:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->lastSelectionAt:J

    .line 82
    return-void
.end method
