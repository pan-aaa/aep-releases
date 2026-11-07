.method private final t(Ljava/lang/String;)V
    .registers 6

    .line 1
    sget-object v0, Lvc/j;->j:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    if-eqz v0, :cond_33

    .line 9
    .line 10
    sget-boolean v0, Lvc/j;->k:Z

    .line 11
    .line 12
    if-nez v0, :cond_1a

    .line 13
    .line 14
    sget-object v0, Lvc/j;->e:Lvc/j$a;

    .line 15
    .line 16
    invoke-virtual {v0}, Lvc/j$a;->b()Ljava/util/List;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    xor-int/2addr v0, v1

    .line 25
    if-eqz v0, :cond_33

    .line 26
    .line 27
    :cond_1a
    sget-object v0, Lve/i;->a:Lve/i;

    .line 28
    .line 29
    sget-object v1, Lvc/j;->b:Ljava/lang/String;

    .line 30
    .line 31
    new-instance v2, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 34
    .line 35
    .line 36
    const-string v3, "requestLyric skip duplicated request: "

    .line 37
    .line 38
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    invoke-virtual {v0, v1, p1}, Lve/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :cond_33
    sput-object p1, Lvc/j;->j:Ljava/lang/String;

    .line 53
    .line 54
    sput-boolean v1, Lvc/j;->k:Z

    .line 55
    .line 56
    const/4 v0, 0x0

    .line 57
    sput-object v0, Lvc/j;->o:Ljava/lang/String;

    .line 58
    .line 59
    new-instance v0, Lvc/j$a;

    .line 60
    .line 61
    new-instance v1, Ljava/util/ArrayList;

    .line 62
    .line 63
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 64
    .line 65
    .line 66
    const/4 v2, 0x0

    .line 67
    invoke-direct {v0, p1, v1, v2}, Lvc/j$a;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    .line 68
    .line 69
    .line 70
    sput-object v0, Lvc/j;->e:Lvc/j$a;

    .line 71
    .line 72
    sget-object v0, Lve/i;->a:Lve/i;

    .line 73
    .line 74
    sget-object v1, Lvc/j;->b:Ljava/lang/String;

    .line 75
    .line 76
    new-instance v2, Ljava/lang/StringBuilder;

    .line 77
    .line 78
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 79
    .line 80
    .line 81
    const-string v3, "requestLyric start load: "

    .line 82
    .line 83
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v2

    .line 93
    invoke-virtual {v0, v1, v2}, Lve/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    sget-object v0, Lui/a;->a:Lui/a;

    .line 97
    .line 98
    invoke-static {p0, p1}, Lcom/netamade/lyrics/NeteaseLyricBridge;->wrap(Lui/c;Ljava/lang/String;)Lui/c;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lui/a;->e(Lui/c;Ljava/lang/String;)Lui/a$a;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    invoke-static {p1, v1}, Lcom/netamade/lyrics/NeteaseLyricBridge;->taskCreated(Ljava/lang/Object;Lui/c;)V

    .line 102
    invoke-virtual {p1}, Lui/a$a;->a()V

    .line 103
    .line 104
    .line 105
    return-void
.end method
