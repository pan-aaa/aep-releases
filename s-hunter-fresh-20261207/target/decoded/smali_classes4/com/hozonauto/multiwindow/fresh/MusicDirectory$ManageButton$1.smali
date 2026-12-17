.class Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;
.super Ljava/lang/Object;
.source "MusicDirectory.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;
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

    .line 437
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 439
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$700(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Landroid/app/AlertDialog;

    move-result-object p1

    if-eqz p1, :cond_1

    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_0

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_1

    :cond_0
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1100(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    .line 440
    :cond_1
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$2300(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    .line 441
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$2400(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    .line 442
    return-void
.end method
