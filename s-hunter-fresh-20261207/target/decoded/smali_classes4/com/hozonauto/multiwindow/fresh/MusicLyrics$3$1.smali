.class Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;
.super Ljava/lang/Object;
.source "MusicLyrics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

.field final synthetic val$answer:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

.field final synthetic val$outcome:I

.field final synthetic val$retry:Z


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;ZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 279
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->val$answer:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->val$retry:Z

    iput p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->val$outcome:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 281
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$currentRequest:I

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$800(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)I

    move-result v1

    if-ne v0, v1, :cond_7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$expectedTrack:Ljava/lang/String;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$900(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$300(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 285
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1002(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;Ljava/util/concurrent/Future;)Ljava/util/concurrent/Future;

    .line 286
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->val$answer:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1100(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1100(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v0

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-nez v0, :cond_3

    .line 287
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->val$answer:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1100(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v0

    if-nez v0, :cond_3

    :cond_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->val$answer:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1202(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 289
    :cond_3
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->val$retry:Z

    const/16 v1, 0x8

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1300(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$300(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 290
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x4e20

    add-long/2addr v2, v4

    invoke-static {v0, v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1402(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;J)J

    .line 291
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$currentRequest:I

    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->val$outcome:I

    const/16 v3, 0x14

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$500(IIII)V

    .line 293
    :cond_4
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$currentRequest:I

    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->val$outcome:I

    const/4 v3, 0x6

    if-eq v2, v3, :cond_6

    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->val$outcome:I

    if-ne v2, v1, :cond_5

    goto :goto_0

    .line 294
    :cond_5
    const/4 v1, 0x3

    goto :goto_1

    :cond_6
    :goto_0
    const/4 v1, 0x4

    :goto_1
    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->val$outcome:I

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$200(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)I

    move-result v3

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1500(I)I

    move-result v3

    .line 293
    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$500(IIII)V

    .line 295
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1600(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)V

    .line 296
    return-void

    .line 282
    :cond_7
    :goto_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3$1;->this$1:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;

    iget v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;->val$currentRequest:I

    const/4 v1, 0x7

    const/4 v2, 0x1

    const/4 v3, 0x5

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$500(IIII)V

    .line 283
    return-void
.end method
