.class Lcom/hozonauto/multiwindow/fresh/MusicActions$2;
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
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicActions;Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 88
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->val$playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 90
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicActions;->modes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->val$playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicActions;->modes:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->extra(Lcom/hozonauto/multiwindow/fresh/MusicActions;Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)V

    return-void

    .line 91
    :cond_0
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 92
    move p1, v2

    :goto_0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicActions;->modes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    .line 93
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;->val$options:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/fresh/MusicActions;->modes:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->label:Ljava/lang/String;

    invoke-interface {v1, v2, p1, p1, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 92
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 95
    :cond_1
    new-instance p1, Lcom/hozonauto/multiwindow/fresh/MusicActions$2$1;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/fresh/MusicActions$2$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicActions$2;)V

    invoke-virtual {v0, p1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 101
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    .line 102
    return-void
.end method
