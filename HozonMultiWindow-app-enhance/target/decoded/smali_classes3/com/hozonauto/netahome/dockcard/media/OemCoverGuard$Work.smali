.class final Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;
.super Ljava/lang/Object;
.source "OemCoverGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Work"
.end annotation


# instance fields
.field cancelled:Z

.field decoded:Landroid/graphics/Bitmap;

.field final delivery:Ljava/lang/Runnable;

.field encoded:[B

.field final owner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;",
            ">;"
        }
    .end annotation
.end field

.field final ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;[B)V
    .registers 5

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->delivery:Ljava/lang/Runnable;

    .line 155
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->owner:Ljava/lang/ref/WeakReference;

    .line 156
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->encoded:[B

    .line 157
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;)V
    .registers 1

    .line 147
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->deliver()V

    return-void
.end method

.method private deliver()V
    .registers 7

    .line 189
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$500()V

    .line 191
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$100()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 192
    :try_start_8
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->decoded:Landroid/graphics/Bitmap;

    .line 193
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->decoded:Landroid/graphics/Bitmap;

    .line 194
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    if-ne v3, p0, :cond_17

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iput-object v2, v3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    .line 195
    :cond_17
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->target:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    .line 196
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    .line 197
    iget-boolean v4, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->cancelled:Z

    if-nez v4, :cond_55

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$200(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;)Z

    move-result v4

    if-eqz v4, :cond_55

    if-eqz v3, :cond_55

    .line 198
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->source:I

    invoke-virtual {v4, v5}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object v4

    if-eq v4, v2, :cond_46

    goto :goto_55

    .line 202
    :cond_46
    invoke-virtual {v2, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setCover(Landroid/graphics/Bitmap;)V

    .line 203
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_8 .. :try_end_4a} :catchall_5a

    .line 205
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->source:I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    invoke-static {v3, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->notifyCurrent(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZLjava/lang/Object;)V

    .line 206
    return-void

    .line 199
    :cond_55
    :goto_55
    :try_start_55
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$300(Landroid/graphics/Bitmap;)V

    .line 200
    monitor-exit v0

    return-void

    .line 203
    :catchall_5a
    move-exception v1

    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_55 .. :try_end_5c} :catchall_5a

    throw v1
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 160
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$100()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 161
    :try_start_5
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->encoded:[B

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->encoded:[B

    .line 162
    iget-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->cancelled:Z

    if-nez v3, :cond_9d

    if-eqz v1, :cond_9d

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$200(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_9d

    .line 166
    :cond_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_a9

    .line 168
    :try_start_1b
    array-length v0, v1

    const/4 v3, 0x0

    invoke-static {v1, v3, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_21} :catch_67
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1b .. :try_end_21} :catch_65

    .line 173
    nop

    .line 174
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$100()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 175
    :try_start_27
    iget-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->cancelled:Z

    if-nez v3, :cond_53

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$200(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;)Z

    move-result v3

    if-nez v3, :cond_34

    goto :goto_53

    .line 180
    :cond_34
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->decoded:Landroid/graphics/Bitmap;

    .line 181
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$400()Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v3

    if-nez v3, :cond_51

    .line 182
    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->decoded:Landroid/graphics/Bitmap;

    .line 183
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    if-ne v3, p0, :cond_4e

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iput-object v2, v3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    .line 184
    :cond_4e
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$300(Landroid/graphics/Bitmap;)V

    .line 186
    :cond_51
    monitor-exit v1

    .line 187
    return-void

    .line 176
    :cond_53
    :goto_53
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    if-ne v3, p0, :cond_5d

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iput-object v2, v3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    .line 177
    :cond_5d
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$300(Landroid/graphics/Bitmap;)V

    .line 178
    monitor-exit v1

    return-void

    .line 186
    :catchall_62
    move-exception v0

    monitor-exit v1
    :try_end_64
    .catchall {:try_start_27 .. :try_end_64} :catchall_62

    throw v0

    .line 169
    :catch_65
    move-exception v0

    goto :goto_68

    :catch_67
    move-exception v0

    .line 170
    :goto_68
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->access$100()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_6d
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    if-ne v3, p0, :cond_77

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iput-object v2, v3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    :cond_77
    monitor-exit v1
    :try_end_78
    .catchall {:try_start_6d .. :try_end_78} :catchall_9a

    .line 171
    :try_start_78
    const-string v1, "music"

    const-string v2, "OemCoverOrder"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "decode_failed source="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->source:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x5

    invoke-static {v4, v1, v2, v3, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssSystemLog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Z
    :try_end_97
    .catchall {:try_start_78 .. :try_end_97} :catchall_98

    goto :goto_99

    :catchall_98
    move-exception v0

    .line 172
    :goto_99
    return-void

    .line 170
    :catchall_9a
    move-exception v0

    :try_start_9b
    monitor-exit v1
    :try_end_9c
    .catchall {:try_start_9b .. :try_end_9c} :catchall_9a

    throw v0

    .line 163
    :cond_9d
    :goto_9d
    :try_start_9d
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    if-ne v1, p0, :cond_a7

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->ticket:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    .line 164
    :cond_a7
    monitor-exit v0

    return-void

    .line 166
    :catchall_a9
    move-exception v1

    monitor-exit v0
    :try_end_ab
    .catchall {:try_start_9d .. :try_end_ab} :catchall_a9

    throw v1
.end method
