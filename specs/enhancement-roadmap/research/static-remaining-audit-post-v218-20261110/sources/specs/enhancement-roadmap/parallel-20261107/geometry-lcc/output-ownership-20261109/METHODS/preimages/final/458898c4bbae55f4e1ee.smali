.method public static postBackgroundTask(Ljava/lang/Runnable;)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    .line 47
    :cond_3
    new-instance v0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lcom/hozonauto/commonbase/task/TaskProxy$Task;-><init>(ILjava/lang/Runnable;)V

    .line 48
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->access$000()Landroid/os/Handler;

    move-result-object p0

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
