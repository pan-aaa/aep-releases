.class Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$3;
.super Ljava/lang/Object;
.source "MusicDirectory.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

.field final synthetic val$opened:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 308
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$3;->val$opened:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 309
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$3;->val$opened:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    invoke-static {v0, v1, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1400(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V

    return-void
.end method
