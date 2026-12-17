.class public final Lcom/hozonauto/multiwindow/fresh/MusicPlayback;
.super Ljava/lang/Object;
.source "MusicPlayback.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;,
        Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;
    }
.end annotation


# static fields
.field private static final INFO:Ljava/lang/String; = "com.hozonauto.netahome.dockcard.media.CardMediaInfo"

.field private static final MANAGER:Ljava/lang/String; = "com.hozonauto.netahome.dockcard.media.MediaManager"

.field private static final STATUS:Ljava/lang/String; = "com.hozonauto.netahome.dockcard.media.MediaStatusManager"


# instance fields
.field private final context:Landroid/content/Context;

.field private framework:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

.field private generation:J

.field private final main:Landroid/os/Handler;

.field private observationTimeout:Ljava/lang/Runnable;

.field private final observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

.field private operation:J

.field private pendingAction:I

.field private previousTrack:Ljava/lang/String;

.field private requestedPlaying:Z

.field private requestedPosition:J

.field private selected:Ljava/lang/String;

.field private source:I

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;)V
    .locals 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->main:Landroid/os/Handler;

    .line 43
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    .line 44
    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    .line 47
    const-string v0, ""

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->previousTrack:Ljava/lang/String;

    .line 49
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->tick:Ljava/lang/Runnable;

    .line 58
    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    .line 59
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->context:Landroid/content/Context;

    .line 60
    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->initialize(Landroid/content/Context;)V

    .line 61
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)Ljava/lang/String;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->selected:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->publish()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)Landroid/os/Handler;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)J
    .locals 2

    .line 10
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->generation:J

    return-wide v0
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)I
    .locals 0

    .line 10
    iget p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    return p0
.end method

.method static synthetic access$402(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;I)I
    .locals 0

    .line 10
    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    return p1
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V
    .locals 0

    .line 10
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    return-void
.end method

.method private static bool(Ljava/lang/Object;)Z
    .locals 1

    .line 230
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static empty(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;
    .locals 14

    .line 100
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const-string v2, ""

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v13}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZZZZJJ)V

    return-object v0
.end method

.method private fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V
    .locals 3

    .line 196
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    if-gez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    :goto_0
    invoke-direct {p0, v0, v1, p2, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 197
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->release()V

    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->empty(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;->changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 198
    return-void
.end method

.method private static varargs invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 215
    instance-of v0, p0, Ljava/lang/Class;

    if-eqz v0, :cond_0

    move-object v1, p0

    check-cast v1, Ljava/lang/Class;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 216
    :goto_0
    if-eqz v0, :cond_1

    const/4 p0, 0x0

    .line 217
    :cond_1
    array-length v0, p2

    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [Ljava/lang/Class;

    .line 218
    array-length v2, p2

    div-int/lit8 v2, v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    .line 219
    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_2

    .line 220
    mul-int/lit8 v5, v4, 0x2

    aget-object v6, p2, v5

    check-cast v6, Ljava/lang/Class;

    aput-object v6, v0, v4

    add-int/lit8 v5, v5, 0x1

    aget-object v5, p2, v5

    aput-object v5, v3, v4

    .line 219
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 222
    :cond_2
    invoke-virtual {v1, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 223
    invoke-virtual {p1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static varargs invokeStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 211
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V
    .locals 8

    .line 192
    iget-wide v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->generation:J

    iget-wide v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->operation:J

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move v3, p4

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 193
    return-void
.end method

.method private static manager()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 208
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "com.hozonauto.netahome.dockcard.media.MediaManager"

    const-string v2, "getInstance"

    invoke-static {v1, v2, v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invokeStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static number(Ljava/lang/Object;I)I
    .locals 1

    .line 227
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p1

    :cond_0
    return p1
.end method

.method private observe(JZLjava/lang/String;)V
    .locals 2

    .line 182
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->requestedPlaying:Z

    if-eq p3, v0, :cond_4

    :cond_0
    iget p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    if-eq p3, v1, :cond_1

    iget p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    const/4 v0, 0x2

    if-ne p3, v0, :cond_2

    :cond_1
    iget-object p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->previousTrack:Ljava/lang/String;

    .line 183
    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    :cond_2
    iget p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    const/4 p4, 0x3

    if-ne p3, p4, :cond_3

    iget-wide p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->requestedPosition:J

    sub-long/2addr p1, p3

    .line 184
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    const-wide/16 p3, 0x5dc

    cmp-long p1, p1, p3

    if-gez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    goto :goto_1

    :cond_4
    :goto_0
    nop

    .line 185
    :goto_1
    if-nez v1, :cond_5

    return-void

    .line 186
    :cond_5
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_observation:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object p2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object p3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 187
    const/4 p1, -0x1

    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    .line 188
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observationTimeout:Ljava/lang/Runnable;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observationTimeout:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 189
    :cond_6
    return-void
.end method

.method private publish()V
    .locals 19

    .line 110
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->selected:Ljava/lang/String;

    if-eqz v0, :cond_6

    iget v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    if-gez v0, :cond_0

    goto/16 :goto_4

    .line 112
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->manager()Ljava/lang/Object;

    move-result-object v0

    const-string v2, "getCurrentMode"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v0, v2, v4}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, -0x1

    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->number(Ljava/lang/Object;I)I

    move-result v0

    iget v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    if-eq v0, v4, :cond_1

    .line 113
    const-string v0, "\u5df2\u5207\u6362\u5230\u5176\u4ed6\u539f\u5382\u97f3\u6e90"

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_disconnected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {v1, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 115
    :cond_1
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->manager()Ljava/lang/Object;

    move-result-object v0

    const-string v4, "getMediaInfo"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget v6, v1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 116
    if-eqz v0, :cond_5

    const-string v4, "com.hozonauto.netahome.dockcard.media.CardMediaInfo"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto/16 :goto_2

    .line 119
    :cond_2
    const-string v4, "getDuration"

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v0, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->number(Ljava/lang/Object;I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-long v4, v4

    .line 120
    const-string v6, "getProgress"

    new-array v7, v3, [Ljava/lang/Object;

    invoke-static {v0, v6, v7}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v3}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->number(Ljava/lang/Object;I)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-long v6, v6

    .line 121
    const-string v8, "isPlaying"

    new-array v9, v3, [Ljava/lang/Object;

    invoke-static {v0, v8, v9}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->bool(Ljava/lang/Object;)Z

    move-result v10

    .line 122
    const-string v8, "getTitle"

    new-array v9, v3, [Ljava/lang/Object;

    invoke-static {v0, v8, v9}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 123
    const-string v9, "getArtist"

    new-array v11, v3, [Ljava/lang/Object;

    invoke-static {v0, v9, v11}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 124
    move-wide/from16 v17, v4

    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    move-wide v15, v6

    const-string v6, "\u539f\u5382\u97f3\u6e90\u72b6\u6001\u5df2\u8bfb\u53d6\uff08\u64ad\u653e\u7ed3\u679c\u5f85\u89c2\u5bdf\uff09"

    const-wide/16 v11, 0x0

    cmp-long v4, v17, v11

    if-lez v4, :cond_3

    const/4 v4, 0x1

    move v14, v4

    goto :goto_0

    :cond_3
    move v14, v3

    :goto_0
    move-object v7, v8

    move-object v8, v9

    const/4 v9, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x1

    const/4 v13, 0x1

    invoke-direct/range {v5 .. v18}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZZZZJJ)V

    move-object v6, v5

    move-wide v4, v15

    .line 127
    iget v9, v1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    iput v9, v6, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->oemSource:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    :try_start_1
    const-string v9, "getAlbum"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0, v9, v3}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->album:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 129
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 130
    :try_start_2
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    invoke-interface {v0, v6}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;->changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 131
    iget v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    if-eq v0, v2, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v4, v5, v10, v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observe(JZLjava/lang/String;)V

    .line 134
    :cond_4
    goto :goto_3

    .line 117
    :cond_5
    :goto_2
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    const-string v2, "\u539f\u5382\u97f3\u6e90\u6682\u65e0\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->empty(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;->changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    .line 132
    :catchall_0
    move-exception v0

    .line 133
    const-string v0, "\u539f\u5382\u5a92\u4f53\u72b6\u6001\u8bfb\u53d6\u5931\u8d25"

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {v1, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 135
    :goto_3
    return-void

    .line 110
    :cond_6
    :goto_4
    return-void
.end method

.method private static text(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 104
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 105
    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 106
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x100

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method


# virtual methods
.method public command(IJ)V
    .locals 7

    .line 142
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->framework:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->framework:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-virtual {v0, p1, p2, p3}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->command(IJ)V

    return-void

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->selected:Ljava/lang/String;

    if-eqz v0, :cond_c

    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    if-gez v0, :cond_1

    goto/16 :goto_7

    .line 144
    :cond_1
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 145
    sget-object p2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object p3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->worker_busy:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p2, p3, v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    return-void

    .line 147
    :cond_2
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->operation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->operation:J

    .line 149
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->manager()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getMediaInfo"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 150
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    const-string v3, "isPlaying"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->bool(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    move v3, v1

    goto :goto_0

    :cond_3
    move v3, v2

    .line 151
    :goto_0
    if-nez v3, :cond_4

    move v4, v1

    goto :goto_1

    :cond_4
    move v4, v2

    :goto_1
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->requestedPlaying:Z

    .line 152
    if-nez v0, :cond_5

    const-string v4, ""

    goto :goto_2

    :cond_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getTitle"

    new-array v6, v2, [Ljava/lang/Object;

    invoke-static {v0, v5, v6}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "getArtist"

    new-array v6, v2, [Ljava/lang/Object;

    invoke-static {v0, v5, v6}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_2
    iput-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->previousTrack:Ljava/lang/String;

    .line 153
    const-string v4, "com.hozonauto.netahome.dockcard.media.MediaStatusManager"

    const-string v5, "getInstance"

    new-array v6, v2, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invokeStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 154
    if-nez p1, :cond_7

    if-eqz v3, :cond_6

    const-string p2, "controlMediaPause"

    goto :goto_3

    :cond_6
    const-string p2, "controlMediaPlay"

    :goto_3
    sget-object p3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p3, v0}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {v4, p2, p3}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 155
    :cond_7
    if-ne p1, v1, :cond_8

    const-string p2, "controlMediaPrev"

    sget-object p3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p3, v0}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {v4, p2, p3}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 156
    :cond_8
    const/4 v1, 0x2

    if-ne p1, v1, :cond_9

    const-string p2, "controlMediaNext"

    sget-object p3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p3, v0}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {v4, p2, p3}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 157
    :cond_9
    const/4 v1, 0x3

    if-ne p1, v1, :cond_b

    .line 158
    if-nez v0, :cond_a

    move-wide v0, p2

    goto :goto_4

    .line 159
    :cond_a
    const-string v1, "getDuration"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-wide/32 v1, 0x7fffffff

    invoke-static {v1, v2, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->number(Ljava/lang/Object;I)I

    move-result v0

    int-to-long v0, v0

    .line 158
    :goto_4
    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    .line 160
    iput-wide p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->requestedPosition:J

    .line 161
    const-string v0, "controlMediaPosition"

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    long-to-int p2, p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v1, v2, v3, p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v4, v0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    nop

    .line 163
    :goto_5
    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    .line 164
    sget-object p2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_request:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object p3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p2, p3, v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 165
    iget-wide p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->generation:J

    .line 166
    new-instance p3, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$2;

    invoke-direct {p3, p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$2;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;J)V

    iput-object p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observationTimeout:Ljava/lang/Runnable;

    .line 174
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observationTimeout:Ljava/lang/Runnable;

    const-wide/16 v0, 0xbb8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 175
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->publish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    goto :goto_6

    .line 162
    :cond_b
    return-void

    .line 176
    :catchall_0
    move-exception p1

    .line 177
    const-string p1, "\u539f\u5382\u5a92\u4f53\u63a7\u5236\u5931\u8d25"

    sget-object p2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 179
    :goto_6
    return-void

    .line 143
    :cond_c
    :goto_7
    return-void
.end method

.method public connect(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 11

    .line 66
    const-string v0, "getCurrentMode"

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->release()V

    .line 67
    iget-wide v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->generation:J

    const-wide/16 v3, 0x1

    add-long v9, v1, v3

    iput-wide v9, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->generation:J

    .line 68
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->selected:Ljava/lang/String;

    .line 69
    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->legacy:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-eq v1, v2, :cond_7

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->system:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne v1, v2, :cond_0

    goto/16 :goto_2

    .line 75
    :cond_0
    :try_start_0
    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->oem:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne v1, v2, :cond_5

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-eq v1, v2, :cond_1

    goto/16 :goto_0

    .line 79
    :cond_1
    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->source(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    .line 80
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    if-gez p1, :cond_2

    .line 81
    const-string p1, "\u539f\u5382\u97f3\u6e90\u6a21\u5f0f\u4e0d\u53ef\u8bfb"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_not_ready:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 83
    :cond_2
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->manager()Ljava/lang/Object;

    move-result-object p1

    .line 84
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, -0x1

    invoke-static {v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->number(Ljava/lang/Object;I)I

    move-result v2

    .line 85
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    const-string v5, "\u6b63\u5728\u5207\u6362\u539f\u5382\u5df2\u767b\u8bb0\u97f3\u6e90"

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->empty(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;->changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 86
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_request:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    invoke-direct {p0, v4, v5, v6, v7}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 87
    const-string v4, "setCurrentMode"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    filled-new-array {v5, v6, v7, v8}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {p1, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    iget v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    if-eq v2, v4, :cond_3

    const-string v4, "pauseAndPlaySource"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v2, v6, v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v4, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    :cond_3
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v3}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->number(Ljava/lang/Object;I)I

    move-result p1

    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    if-eq p1, v0, :cond_4

    .line 90
    const-string p1, "\u97f3\u6e90\u5207\u6362\u5c1a\u672a\u786e\u8ba4"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 92
    :cond_4
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 93
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->tick:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 96
    goto :goto_1

    .line 77
    :cond_5
    :goto_0
    const-string p1, "\u539f\u5382\u97f3\u6e90\u4e0d\u53ef\u7528"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->component_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 94
    :catchall_0
    move-exception v0

    .line 95
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->generation:J

    cmp-long p1, v9, v0

    if-nez p1, :cond_6

    const-string p1, "\u539f\u5382\u97f3\u6e90\u8bfb\u53d6\u5931\u8d25"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 97
    :cond_6
    :goto_1
    return-void

    .line 70
    :cond_7
    :goto_2
    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->context:Landroid/content/Context;

    iget-object v8, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    move-object v7, p1

    invoke-direct/range {v5 .. v10}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;-><init>(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;J)V

    iput-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->framework:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    .line 71
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->framework:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->connect()V

    .line 72
    return-void
.end method

.method extra(Lcom/hozonauto/multiwindow/fresh/MusicActions;Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->framework:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->framework:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extra(Lcom/hozonauto/multiwindow/fresh/MusicActions;Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)V

    .line 139
    :cond_0
    return-void
.end method

.method public release()V
    .locals 6

    .line 201
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->framework:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->framework:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->close()V

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->framework:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    .line 202
    :cond_0
    iget-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->generation:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->generation:J

    .line 203
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 204
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observationTimeout:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observationTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 205
    :cond_1
    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->observationTimeout:Ljava/lang/Runnable;

    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->pendingAction:I

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->selected:Ljava/lang/String;

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->source:I

    .line 206
    return-void
.end method

.method public selected(Ljava/lang/String;)Z
    .locals 1

    .line 63
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->selected:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
