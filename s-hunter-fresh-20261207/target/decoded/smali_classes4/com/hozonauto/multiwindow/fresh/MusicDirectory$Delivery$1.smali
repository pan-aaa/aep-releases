.class Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery$1;
.super Ljava/lang/Object;
.source "MusicDirectory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;

.field final synthetic val$button:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 264
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery$1;->val$button:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 265
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery$1;->val$button:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1200(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    return-void
.end method
