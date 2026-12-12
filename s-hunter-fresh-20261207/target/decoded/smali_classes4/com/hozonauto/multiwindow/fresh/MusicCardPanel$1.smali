.class Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;
.super Ljava/lang/Object;
.source "MusicCardPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 35
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    move-result-object v0

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->command(IJ)V

    return-void
.end method
