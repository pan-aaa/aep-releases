.class Lcom/hozonauto/multiwindow/fresh/MusicActions$1;
.super Ljava/lang/Object;
.source "MusicActions.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicActions;->bind(Landroid/view/View;Landroid/view/View;Lcom/hozonauto/multiwindow/fresh/MusicPlayback;Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

.field final synthetic val$playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;Lcom/hozonauto/multiwindow/fresh/MusicActions;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 75
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$1;->val$playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$1;->val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 76
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$1;->val$playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$1;->val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$1;->val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicActions;->collect:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->extra(Lcom/hozonauto/multiwindow/fresh/MusicActions;Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)V

    return-void
.end method
