.class Lcom/hozonauto/multiwindow/MainActivity$7$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/MainActivity$7;->onServiceDisconnected(Landroid/content/ComponentName;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozonauto/multiwindow/MainActivity$7;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/MainActivity$7;)V
    .registers 2

    .line 831
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$7$1;->this$1:Lcom/hozonauto/multiwindow/MainActivity$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 834
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$7$1;->this$1:Lcom/hozonauto/multiwindow/MainActivity$7;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/MainActivity$7;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/MainActivity;->access$600(Lcom/hozonauto/multiwindow/MainActivity;)V

    return-void
.end method
