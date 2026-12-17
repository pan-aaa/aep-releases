.class final Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;
.super Landroid/widget/LinearLayout;
.source "MusicDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Rows"
.end annotation


# instance fields
.field operation:J

.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Landroid/content/Context;)V
    .locals 0

    .line 428
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 427
    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->operation:J

    .line 428
    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 430
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 431
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->operation:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-ltz p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$600(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$600(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    move-result-object p1

    iget-boolean p1, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$800(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 432
    iget-wide v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->operation:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->operation:J

    .line 433
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_draw:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->getChildCount()I

    move-result v3

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$600(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    move-result-object p1

    iget-wide v4, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 435
    :cond_0
    return-void
.end method
