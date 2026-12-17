.class final Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;
.super Ljava/lang/Object;
.source "MusicActions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicActions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Choice"
.end annotation


# instance fields
.field final action:Ljava/lang/String;

.field final heart:Z

.field final label:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->label:Ljava/lang/String;

    .line 19
    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->action:Ljava/lang/String;

    .line 20
    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->heart:Z

    .line 21
    return-void
.end method


# virtual methods
.method same(Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)Z
    .locals 2

    .line 24
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->label:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->action:Ljava/lang/String;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->action:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
