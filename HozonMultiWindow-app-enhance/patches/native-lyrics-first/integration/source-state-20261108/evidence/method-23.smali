.method public static final e0(Lwi/j0;Landroid/os/Message;)Z
    .registers 4

    .line 1
    const-string v0, "this$0"

    .line 2
    .line 3
    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget v0, p1, Landroid/os/Message;->what:I

    .line 7
    .line 8
    const v1, 0x134ff91

    .line 9
    .line 10
    .line 11
    if-ne v0, v1, :cond_11

    .line 12
    .line 13
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lwi/j0;->p0(I)V

    .line 16
    .line 17
    .line 18
    :cond_11
    const/4 p0, 0x1

    .line 19
    return p0
.end method
