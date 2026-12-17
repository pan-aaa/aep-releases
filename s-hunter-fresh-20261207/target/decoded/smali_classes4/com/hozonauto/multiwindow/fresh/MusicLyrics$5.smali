.class Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;
.super Ljava/lang/Object;
.source "MusicLyrics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->renderOem(Landroid/view/View;Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;JII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$count:I

.field final synthetic val$document:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

.field final synthetic val$position:J

.field final synthetic val$request:I

.field final synthetic val$selected:I

.field final synthetic val$values:Ljava/util/List;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(ILcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;Landroid/view/View;ILjava/util/List;JI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 775
    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$request:I

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$document:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$view:Landroid/view/View;

    iput p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$selected:I

    iput-object p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$values:Ljava/util/List;

    iput-wide p6, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$position:J

    iput p8, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$count:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 777
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1900()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 778
    :try_start_0
    iget v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$request:I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$2000()I

    move-result v2

    if-ne v1, v2, :cond_5

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$document:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$2100()Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v2

    if-eq v1, v2, :cond_0

    goto/16 :goto_4

    .line 779
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 781
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setLyric"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/util/List;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 782
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$view:Landroid/view/View;

    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$selected:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$values:Ljava/util/List;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 783
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$document:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$document:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$position:J

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->indexAt(J)I

    move-result v0

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$document:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$document:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$position:J

    .line 784
    invoke-virtual {v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->indexAt(J)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;->interlude:Z

    if-eqz v0, :cond_1

    move v4, v5

    goto :goto_0

    :cond_1
    nop

    .line 785
    :goto_0
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$request:I

    if-eqz v4, :cond_2

    const/16 v1, 0x15

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$document:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz v1, :cond_3

    const/16 v1, 0x14

    goto :goto_1

    :cond_3
    const/16 v1, 0x16

    :goto_1
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$document:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->result:I

    .line 787
    iget v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;->val$count:I

    const/4 v4, 0x5

    if-ne v3, v4, :cond_4

    goto :goto_2

    :cond_4
    const/4 v4, 0x3

    .line 785
    :goto_2
    invoke-static {v0, v1, v2, v4}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$500(IIII)V
    :try_end_1
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    .line 788
    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    :goto_3
    nop

    .line 789
    return-void

    .line 778
    :cond_5
    :goto_4
    :try_start_2
    monitor-exit v0

    return-void

    .line 779
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
