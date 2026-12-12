.class Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;
.super Ljava/lang/Object;
.source "MusicCardPanel.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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

    .line 80
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 82
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 81
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$102(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;Z)Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 5

    .line 84
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$102(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;Z)Z

    .line 85
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$300(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$200(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)J

    move-result-wide v1

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    int-to-long v3, p1

    mul-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    const/4 p1, 0x3

    invoke-virtual {v0, p1, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->command(IJ)V

    .line 86
    return-void
.end method
