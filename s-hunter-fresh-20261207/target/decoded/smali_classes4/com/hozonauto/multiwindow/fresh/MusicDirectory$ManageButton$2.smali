.class Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$2;
.super Ljava/lang/Object;
.source "MusicDirectory.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0

    .line 299
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 300
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->export(Landroid/content/Context;)V

    return-void
.end method
