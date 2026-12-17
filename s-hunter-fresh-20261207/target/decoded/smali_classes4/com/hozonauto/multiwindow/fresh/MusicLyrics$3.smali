.class Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;
.super Ljava/lang/Object;
.source "MusicLyrics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->startSearch(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

.field final synthetic val$album:Ljava/lang/String;

.field final synthetic val$artist:Ljava/lang/String;

.field final synthetic val$currentRequest:I

.field final synthetic val$duration:J

.field final synthetic val$expectedTrack:Ljava/lang/String;

.field final synthetic val$qishui:Z

.field final synthetic val$qishuiTrack:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIZLjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 256
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$title:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$artist:Ljava/lang/String;

    iput-object p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$album:Ljava/lang/String;

    iput-wide p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$duration:J

    iput p7, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$currentRequest:I

    iput-boolean p8, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$qishui:Z

    iput-object p9, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$qishuiTrack:Ljava/lang/String;

    iput-object p10, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$expectedTrack:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 258
    nop

    .line 259
    nop

    .line 260
    nop

    .line 262
    const/4 v1, 0x4

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_0
    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$title:Ljava/lang/String;

    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$artist:Ljava/lang/String;

    iget-object v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$album:Ljava/lang/String;

    iget-wide v8, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$duration:J

    iget v10, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$currentRequest:I

    iget-boolean v11, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$qishui:Z

    iget-object v12, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$qishuiTrack:Ljava/lang/String;

    invoke-static/range {v5 .. v12}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->find(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIZLjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;

    move-result-object v0

    .line 264
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;->retryable:Z

    .line 265
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_0

    .line 266
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$currentRequest:I

    const/4 v5, 0x5

    const/4 v7, 0x7

    invoke-static {v0, v5, v7, v6}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$500(IIII)V

    .line 267
    return-void

    .line 269
    :cond_0
    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;->lyric:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$700(Ljava/lang/String;Z)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v4

    .line 270
    if-eqz v4, :cond_2

    iget-boolean v0, v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_0

    :cond_2
    const/4 v0, 0x6

    .line 275
    :goto_0
    goto :goto_1

    .line 273
    :catch_0
    move-exception v0

    .line 274
    move v0, v2

    goto :goto_1

    .line 271
    :catch_1
    move-exception v0

    .line 272
    nop

    .line 275
    move v0, v2

    .line 276
    :goto_1
    nop

    .line 277
    nop

    .line 278
    nop

    .line 279
    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1700(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;

    invoke-direct {v6, p0, v4, v3, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;ZI)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 297
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$currentRequest:I

    const/4 v3, 0x2

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$500(IIII)V

    .line 298
    :cond_3
    return-void
.end method
