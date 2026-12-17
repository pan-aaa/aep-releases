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

.field final synthetic val$candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 557
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;->val$candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 558
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->add:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;->val$candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    invoke-static {p1, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$2800(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    return-void
.end method
