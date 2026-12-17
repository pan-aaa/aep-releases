.class Lcom/hozonauto/multiwindow/fresh/MusicActions$2$1;
.super Ljava/lang/Object;
.source "MusicActions.java"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicActions$2;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicActions$2;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicActions$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 97
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicActions$2;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->val$playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicActions$2;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicActions$2;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicActions;->modes:Ljava/util/ArrayList;

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    invoke-virtual {v0, v1, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->extra(Lcom/hozonauto/multiwindow/fresh/MusicActions;Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)V

    .line 98
    const/4 p1, 0x1

    return p1
.end method
