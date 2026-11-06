.class Lcom/hozon/widget/Filter$RequestHandler;
.super Landroid/os/Handler;
.source "Filter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/Filter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RequestHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/Filter;


# direct methods
.method public constructor <init>(Lcom/hozon/widget/Filter;Landroid/os/Looper;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            "this$0",
            "looper"
        }
    .end annotation

    .line 214
    iput-object p1, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    .line 215
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msg"
        }
    .end annotation

    .line 226
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, -0x2f2f0ff3

    const v2, -0x21524111

    if-eq v0, v1, :cond_2

    if-eq v0, v2, :cond_0

    goto/16 :goto_2

    .line 250
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    invoke-static {p1}, Lcom/hozon/widget/Filter;->access$300(Lcom/hozon/widget/Filter;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 251
    :try_start_0
    iget-object p1, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    invoke-static {p1}, Lcom/hozon/widget/Filter;->access$400(Lcom/hozon/widget/Filter;)Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 252
    iget-object p1, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    invoke-static {p1}, Lcom/hozon/widget/Filter;->access$400(Lcom/hozon/widget/Filter;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->quit()V

    .line 253
    iget-object p1, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozon/widget/Filter;->access$402(Lcom/hozon/widget/Filter;Landroid/os/Handler;)Landroid/os/Handler;

    .line 255
    :cond_1
    monitor-exit v1

    goto :goto_2

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 230
    :cond_2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/hozon/widget/Filter$RequestArguments;

    .line 232
    :try_start_1
    iget-object v1, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    iget-object v3, p1, Lcom/hozon/widget/Filter$RequestArguments;->constraint:Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Lcom/hozon/widget/Filter;->performFiltering(Ljava/lang/CharSequence;)Lcom/hozon/widget/Filter$FilterResults;

    move-result-object v1

    iput-object v1, p1, Lcom/hozon/widget/Filter$RequestArguments;->results:Lcom/hozon/widget/Filter$FilterResults;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 237
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    invoke-static {v1}, Lcom/hozon/widget/Filter;->access$200(Lcom/hozon/widget/Filter;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 238
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 239
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1

    :catchall_1
    move-exception v1

    goto :goto_3

    :catch_0
    move-exception v1

    .line 234
    :try_start_2
    new-instance v3, Lcom/hozon/widget/Filter$FilterResults;

    invoke-direct {v3}, Lcom/hozon/widget/Filter$FilterResults;-><init>()V

    iput-object v3, p1, Lcom/hozon/widget/Filter$RequestArguments;->results:Lcom/hozon/widget/Filter$FilterResults;

    const-string v3, "Filter"

    const-string v4, "An exception occured during performFiltering()!"

    .line 235
    invoke-static {v3, v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    .line 242
    :goto_1
    iget-object p1, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    invoke-static {p1}, Lcom/hozon/widget/Filter;->access$300(Lcom/hozon/widget/Filter;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 243
    :try_start_3
    iget-object p1, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    invoke-static {p1}, Lcom/hozon/widget/Filter;->access$400(Lcom/hozon/widget/Filter;)Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 244
    iget-object p1, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    invoke-static {p1}, Lcom/hozon/widget/Filter;->access$400(Lcom/hozon/widget/Filter;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 245
    iget-object v0, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    invoke-static {v0}, Lcom/hozon/widget/Filter;->access$400(Lcom/hozon/widget/Filter;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, p1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 247
    :cond_3
    monitor-exit v1

    :goto_2
    return-void

    :catchall_2
    move-exception p1

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p1

    .line 237
    :goto_3
    iget-object v2, p0, Lcom/hozon/widget/Filter$RequestHandler;->this$0:Lcom/hozon/widget/Filter;

    invoke-static {v2}, Lcom/hozon/widget/Filter;->access$200(Lcom/hozon/widget/Filter;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 238
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 239
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 240
    throw v1
.end method
