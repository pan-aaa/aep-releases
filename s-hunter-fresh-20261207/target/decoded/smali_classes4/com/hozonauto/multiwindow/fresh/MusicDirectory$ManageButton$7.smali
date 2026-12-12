.class Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;
.super Ljava/lang/Object;
.source "MusicDirectory.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->render(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

.field final synthetic val$row:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 376
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;->val$row:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 378
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$2000(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$2000(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;->val$row:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->key()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->removed(Ljava/lang/String;)V

    .line 379
    :cond_0
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->remove:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;->val$row:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    invoke-static {p1, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    .line 380
    return-void
.end method
