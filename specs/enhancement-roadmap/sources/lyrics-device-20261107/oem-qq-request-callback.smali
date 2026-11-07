.method public onReturn(Landroid/os/Bundle;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bundle"
        }
    .end annotation

    .line 991
    iget-object v0, p0, Lof/mediaserver/hz/qqmusic/QPlayControl$7;->this$0:Lof/mediaserver/hz/qqmusic/QPlayControl;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lof/mediaserver/hz/qqmusic/QPlayControl;->access$3302(Lof/mediaserver/hz/qqmusic/QPlayControl;I)I

    const-string v0, "QPlayControl"

    if-nez p1, :cond_15

    const-string p1, "getLyricWithId bundle is null"

    .line 993
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 994
    iget-object p1, p0, Lof/mediaserver/hz/qqmusic/QPlayControl$7;->this$0:Lof/mediaserver/hz/qqmusic/QPlayControl;

    invoke-static {p1}, Lof/mediaserver/hz/qqmusic/QPlayControl;->access$3400(Lof/mediaserver/hz/qqmusic/QPlayControl;)V

    return-void

    :cond_15
    const-string v1, "code"

    .line 997
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_39

    .line 999
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLyricWithId returnCode="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1000
    iget-object p1, p0, Lof/mediaserver/hz/qqmusic/QPlayControl$7;->this$0:Lof/mediaserver/hz/qqmusic/QPlayControl;

    invoke-static {p1}, Lof/mediaserver/hz/qqmusic/QPlayControl;->access$3400(Lof/mediaserver/hz/qqmusic/QPlayControl;)V

    return-void

    .line 1004
    :cond_39
    iget-object v1, p0, Lof/mediaserver/hz/qqmusic/QPlayControl$7;->this$0:Lof/mediaserver/hz/qqmusic/QPlayControl;

    invoke-static {v1}, Lof/mediaserver/hz/qqmusic/QPlayControl;->access$2700(Lof/mediaserver/hz/qqmusic/QPlayControl;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lof/mediaserver/hz/qqmusic/QPlayControl$7;->val$params:Landroid/os/Bundle;

    const/4 v3, 0x0

    const-string v4, "songId"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_54

    const-string p1, "getLyricWithId songId has changed"

    .line 1005
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_54
    const-string v1, "data"

    .line 1008
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1009
    iget-object v1, p0, Lof/mediaserver/hz/qqmusic/QPlayControl$7;->this$0:Lof/mediaserver/hz/qqmusic/QPlayControl;

    invoke-static {v1}, Lof/mediaserver/hz/qqmusic/QPlayControl;->access$3500(Lof/mediaserver/hz/qqmusic/QPlayControl;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1010
    iget-object v1, p0, Lof/mediaserver/hz/qqmusic/QPlayControl$7;->this$0:Lof/mediaserver/hz/qqmusic/QPlayControl;

    invoke-static {v1}, Lof/mediaserver/hz/qqmusic/QPlayControl;->access$3500(Lof/mediaserver/hz/qqmusic/QPlayControl;)Ljava/util/List;

    move-result-object v1

    invoke-static {p1}, Lof/mediaserver/hz/lyric/LrcParseUtil;->parseLrc(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1011
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLyricWithId lyric="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1013
    iget-object p1, p0, Lof/mediaserver/hz/qqmusic/QPlayControl$7;->this$0:Lof/mediaserver/hz/qqmusic/QPlayControl;

    invoke-static {p1}, Lof/mediaserver/hz/qqmusic/QPlayControl;->access$3500(Lof/mediaserver/hz/qqmusic/QPlayControl;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_98

    .line 1014
    iget-object p1, p0, Lof/mediaserver/hz/qqmusic/QPlayControl$7;->this$0:Lof/mediaserver/hz/qqmusic/QPlayControl;

    invoke-static {p1}, Lof/mediaserver/hz/qqmusic/QPlayControl;->access$3400(Lof/mediaserver/hz/qqmusic/QPlayControl;)V

    goto :goto_9d

    .line 1016
    :cond_98
    iget-object p1, p0, Lof/mediaserver/hz/qqmusic/QPlayControl$7;->this$0:Lof/mediaserver/hz/qqmusic/QPlayControl;

    invoke-static {p1}, Lof/mediaserver/hz/qqmusic/QPlayControl;->access$3600(Lof/mediaserver/hz/qqmusic/QPlayControl;)V

    :goto_9d
    return-void
.end method
