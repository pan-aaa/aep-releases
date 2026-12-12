.class Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$5;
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


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0

    .line 359
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 360
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->retry:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    return-void
.end method
