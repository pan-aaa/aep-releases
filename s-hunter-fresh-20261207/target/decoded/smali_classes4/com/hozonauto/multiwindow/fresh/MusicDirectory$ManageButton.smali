.class public final Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;
.super Landroid/view/View;
.source "MusicDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ManageButton"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;
    }
.end annotation


# static fields
.field public static final VIEW_ID:I = 0x7f090357


# instance fields
.field private busy:Z

.field private dialog:Landroid/app/AlertDialog;

.field private final follow:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

.field private generation:J

.field private gridOpen:Z

.field private lastModel:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

.field private lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

.field private listenedRoot:Landroid/view/View;

.field private panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

.field private restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

.field private final rootLayout:Landroid/view/View$OnLayoutChangeListener;

.field private rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

.field private status:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 10

    .line 445
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 384
    new-instance p2, Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    invoke-direct {p2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->follow:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    .line 437
    new-instance p2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;

    invoke-direct {p2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rootLayout:Landroid/view/View$OnLayoutChangeListener;

    .line 446
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getId()I

    move-result p2

    const/4 v0, -0x1

    const v1, 0x7f090357

    if-ne p2, v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->setId(I)V

    .line 447
    :cond_0
    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->initialize(Landroid/content/Context;)V

    .line 448
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->button_create:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getId()I

    move-result p1

    if-ne p1, v1, :cond_1

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_0
    move-object v3, p1

    .line 449
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getId()I

    move-result p1

    if-ne p1, v1, :cond_2

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->missing_id:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_1
    move-object v4, p1

    .line 448
    const/4 v5, 0x1

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 450
    return-void
.end method

.method static synthetic access$1100(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0

    .line 370
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    return-void
.end method

.method static synthetic access$1200(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0

    .line 370
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->showSources()V

    return-void
.end method

.method static synthetic access$1302(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;
    .locals 0

    .line 370
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lastModel:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V
    .locals 0

    .line 370
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->render(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;
    .locals 0

    .line 370
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Z)Z
    .locals 0

    .line 370
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->gridOpen:Z

    return p1
.end method

.method static synthetic access$1700(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;
    .locals 0

    .line 370
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0

    .line 370
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->reload()V

    return-void
.end method

.method static synthetic access$1900(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicFollow;
    .locals 0

    .line 370
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->follow:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0

    .line 370
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->open()V

    return-void
.end method

.method static synthetic access$2300(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0

    .line 370
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->fitPanel()V

    return-void
.end method

.method static synthetic access$2400(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0

    .line 370
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->syncFollow()V

    return-void
.end method

.method static synthetic access$2700(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V
    .locals 0

    .line 370
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V

    return-void
.end method

.method static synthetic access$2800(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 0

    .line 370
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->submit(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;
    .locals 0

    .line 370
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    return-object p0
.end method

.method static synthetic access$402(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;
    .locals 0

    .line 370
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    return-object p1
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;J)V
    .locals 0

    .line 370
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->publishGrid(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;J)V

    return-void
.end method

.method static synthetic access$600(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;
    .locals 0

    .line 370
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Landroid/app/AlertDialog;
    .locals 0

    .line 370
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static synthetic access$800(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Z
    .locals 0

    .line 370
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result p0

    return p0
.end method

.method static synthetic access$902(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Z)Z
    .locals 0

    .line 370
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    return p1
.end method

.method private button(Ljava/lang/String;Z)Landroid/widget/Button;
    .locals 3

    .line 596
    new-instance v0, Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 597
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private close()V
    .locals 3

    .line 611
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 612
    if-nez v0, :cond_0

    return-void

    .line 613
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    .line 614
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    .line 615
    if-eqz v1, :cond_1

    :try_start_0
    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 616
    :catchall_0
    move-exception v2

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V

    throw v2

    :cond_1
    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V

    .line 617
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 455
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private fitPanel()V
    .locals 3

    .line 581
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto :goto_0

    .line 582
    :cond_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 583
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    if-gtz v1, :cond_1

    .line 584
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    return-void

    .line 586
    :cond_1
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 587
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v0

    .line 588
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v2, v0, :cond_2

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 589
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setTranslationY(F)V

    .line 590
    return-void

    .line 581
    :cond_3
    :goto_0
    return-void
.end method

.method private invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V
    .locals 10

    .line 600
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-ne v0, p1, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eq v0, p2, :cond_0

    goto/16 :goto_1

    .line 601
    :cond_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2200()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/BlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 602
    instance-of v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-ne v2, p1, :cond_1

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2200()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->remove(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 603
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->operation_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v6, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    iget-wide v8, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->operation:J

    const/4 v5, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 602
    :cond_1
    goto :goto_0

    .line 604
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lastModel:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    .line 605
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2600()Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p0, :cond_3

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2600()Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 606
    :cond_3
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->reload()V

    .line 607
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->follow:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->resume()V

    .line 608
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_close:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 609
    return-void

    .line 600
    :cond_4
    :goto_1
    return-void
.end method

.method private open()V
    .locals 20

    .line 457
    move-object/from16 v1, p0

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v6, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 458
    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v6, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    return-void

    .line 459
    :cond_0
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->unchanged:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v6, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    return-void

    .line 460
    :cond_1
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2500(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 461
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_1

    .line 464
    :cond_2
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2600()Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    .line 465
    if-eqz v2, :cond_3

    if-eq v2, v1, :cond_3

    invoke-direct {v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 466
    :cond_3
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2602(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    invoke-direct {v2, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;-><init>(J)V

    iput-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 467
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 468
    const/16 v4, 0x10

    invoke-direct {v1, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-direct {v1, v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dp(I)I

    move-result v7

    invoke-direct {v1, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dp(I)I

    move-result v4

    invoke-direct {v1, v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dp(I)I

    move-result v6

    invoke-virtual {v2, v5, v7, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 469
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 470
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 471
    const-string v5, "\u6dfb\u52a0\u540e\uff0c\u70b9\u97f3\u6e90\u5217\u8868\u4e2d\u7684\u5e94\u7528\u56fe\u6807\u5373\u53ef\u5207\u6362\u3002\u627e\u4e0d\u5230\u5e94\u7528\u65f6\uff0c\u8bf7\u5148\u5728\u5e94\u7528\u91cc\u64ad\u653e\u4e00\u9996\u6b4c\uff0c\u518d\u70b9\u5237\u65b0\u3002"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 472
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 473
    new-instance v4, Landroid/widget/Button;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v5, "\u5bfc\u51fa\u8bca\u65ad"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 474
    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$2;

    invoke-direct {v5, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$2;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 477
    new-instance v4, Landroid/widget/ScrollView;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 478
    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v1, v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Landroid/content/Context;)V

    iput-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    iget-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v5, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->setOrientation(I)V

    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 479
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    invoke-direct {v3, v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u6dfb\u52a0\u548c\u7ba1\u7406\u97f3\u6e90"

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 481
    const-string v2, "\u5173\u95ed"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u5237\u65b0"

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    .line 482
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 483
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    new-instance v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$3;

    invoke-direct {v4, v1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$3;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;)V

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 487
    :try_start_0
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 488
    if-eqz v0, :cond_4

    .line 489
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    mul-int/lit8 v2, v2, 0x9

    div-int/lit8 v2, v2, 0xa

    const/16 v4, 0x2d0

    invoke-direct {v1, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dp(I)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 490
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getRootView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    mul-int/lit8 v4, v4, 0x4

    div-int/lit8 v4, v4, 0x5

    const/16 v5, 0x384

    invoke-direct {v1, v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dp(I)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 491
    if-lez v2, :cond_4

    if-lez v4, :cond_4

    invoke-virtual {v0, v2, v4}, Landroid/view/Window;->setLayout(II)V

    .line 493
    :cond_4
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    const/4 v2, -0x3

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$4;

    invoke-direct {v2, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$4;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 496
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v8, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    const-wide/16 v10, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 497
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    invoke-direct {v1, v0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->submit(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 500
    goto :goto_0

    .line 498
    :catch_0
    move-exception v0

    .line 499
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->component_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v8, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v10, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 501
    :goto_0
    return-void

    .line 462
    :cond_5
    :goto_1
    sget-object v12, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v13, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->no_activity:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v18, 0x0

    const/4 v15, 0x0

    move-wide/from16 v16, v2

    invoke-static/range {v12 .. v19}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    return-void
.end method

.method private publishGrid(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;J)V
    .locals 16

    .line 398
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_9

    iget-boolean v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    if-eqz v2, :cond_9

    iget-boolean v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    if-eqz v2, :cond_0

    goto/16 :goto_2

    .line 402
    :cond_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1000()Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    .line 403
    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;

    .line 404
    iget-object v3, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 405
    iget-object v4, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->oem:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-eq v4, v5, :cond_1

    iget-object v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-static {v4}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->external(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-boolean v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->exported:Z

    if-eqz v4, :cond_1

    iget-object v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-ne v4, v5, :cond_1

    iget-object v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->signers:Ljava/lang/String;

    .line 407
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 408
    :cond_2
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1000()Ljava/util/LinkedHashMap;

    move-result-object v2

    iget-object v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->legacy:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne v2, v4, :cond_4

    .line 409
    :cond_3
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1000()Ljava/util/LinkedHashMap;

    move-result-object v2

    iget-object v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    :cond_4
    goto :goto_0

    .line 411
    :cond_5
    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed()Z

    move-result v1

    if-nez v1, :cond_8

    .line 412
    nop

    .line 413
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1000()Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_6
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v4, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v3}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->selected(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/4 v2, 0x1

    goto :goto_1

    .line 414
    :cond_7
    if-nez v2, :cond_8

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    .line 416
    :cond_8
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->grid_refresh:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1000()Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v5

    iget-wide v6, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    move-wide/from16 v8, p2

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 417
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->refreshGrid()V

    .line 418
    invoke-direct {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->syncFollow()V

    .line 419
    return-void

    .line 399
    :cond_9
    :goto_2
    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->grid_refresh:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v11, 0x0

    iget-wide v12, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    move-wide/from16 v14, p2

    invoke-static/range {v8 .. v15}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 400
    return-void
.end method

.method private reload()V
    .locals 10

    .line 387
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    move-object v9, p0

    goto :goto_2

    .line 388
    :cond_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2100()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v7

    .line 389
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    invoke-direct {v0, v7, v8}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;-><init>(J)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 391
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2200()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v5, 0x0

    move-object v2, p0

    :try_start_1
    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v9, v2

    :try_start_2
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_2 .. :try_end_2} :catch_0

    .line 395
    goto :goto_1

    .line 392
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object v9, v2

    goto :goto_0

    :catch_2
    move-exception v0

    move-object v9, p0

    .line 393
    :goto_0
    const/4 v0, 0x0

    iput-object v0, v9, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 394
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->grid_refresh:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->worker_busy:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v4, 0x0

    iget-wide v5, v9, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 396
    :goto_1
    return-void

    .line 387
    :cond_1
    move-object v9, p0

    :goto_2
    return-void
.end method

.method private render(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V
    .locals 7

    .line 525
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->removeAllViews()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    const/4 v1, -0x3

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 526
    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    const-string v0, "\u8bf7\u5237\u65b0\u8bfb\u53d6\u76ee\u5f55\u3002"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 527
    :cond_0
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    .line 528
    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    if-eqz v2, :cond_1

    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsDenied:I

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u90e8\u5206\u97f3\u6e90\u6682\u65f6\u65e0\u6cd5\u8bfb\u53d6\u3002"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 529
    :cond_1
    iget-boolean v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e0a\u6b21\u4fdd\u5b58\u672a\u786e\u8ba4\u6301\u4e45\u6210\u529f\u3002"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 530
    :cond_2
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 531
    iget-boolean v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    if-eqz v0, :cond_3

    const-string v0, "\u91cd\u8bd5\u4fdd\u5b58\u5f53\u524d\u76ee\u5f55"

    iget-boolean v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$5;

    invoke-direct {v2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$5;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 534
    :cond_3
    const-string v0, "\u5df2\u6dfb\u52a0"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 535
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "\u6682\u65e0\u5df2\u6dfb\u52a0\u7684\u97f3\u6e90"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 536
    :cond_4
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 537
    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;

    .line 538
    iget-object v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->packageName:Ljava/lang/String;

    iget-object v5, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 539
    iget-object v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->oem:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne v4, v5, :cond_5

    const-string v4, "\uff08\u5df2\u5728\u539f\u5382\u5217\u8868\u4e2d\uff09"

    goto :goto_1

    .line 540
    :cond_5
    iget-object v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-eq v4, v5, :cond_6

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\uff08"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2900(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\uff09"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 541
    :cond_6
    iget-object v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v5, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->signers:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const-string v4, ""

    goto :goto_1

    :cond_7
    const-string v4, "\uff08\u8eab\u4efd\u5df2\u53d8\u5316\uff0c\u8bf7\u79fb\u9664\u540e\u518d\u6dfb\u52a0\uff09"

    .line 542
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 543
    const-string v4, "\u79fb\u9664"

    iget-boolean v5, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v4

    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$6;

    invoke-direct {v5, p0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$6;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 546
    goto/16 :goto_0

    .line 547
    :cond_8
    const-string v2, "\u53ef\u6dfb\u52a0\u7684\u97f3\u6e90"

    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 548
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 549
    iget-object v3, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    if-eqz v3, :cond_c

    iget-object v3, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 550
    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->oem:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-eq v5, v6, :cond_9

    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    .line 551
    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->external(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validSigners(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-ne v5, v6, :cond_9

    iget-boolean v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->exported:Z

    if-nez v5, :cond_a

    .line 552
    goto :goto_2

    .line 553
    :cond_a
    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v5, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 554
    :cond_b
    goto :goto_2

    .line 555
    :cond_c
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "\u6682\u65e0\u5176\u4ed6\u53ef\u6dfb\u52a0\u7684\u5e94\u7528"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 556
    :cond_d
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 557
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6dfb\u52a0  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    if-eqz v4, :cond_e

    iget-boolean v4, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    if-nez v4, :cond_e

    move v4, v1

    goto :goto_4

    :cond_e
    const/4 v4, 0x0

    :goto_4
    invoke-direct {p0, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v3

    new-instance v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;

    invoke-direct {v4, p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 560
    goto :goto_3

    .line 561
    :cond_f
    return-void
.end method

.method private showSources()V
    .locals 4

    .line 421
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->gridOpen:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 422
    :cond_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dock_card_media_type_expand"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 423
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 424
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    .line 425
    :cond_1
    return-void

    .line 421
    :cond_2
    :goto_0
    return-void
.end method

.method private submit(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 22

    .line 503
    move-object/from16 v1, p0

    move-object/from16 v3, p1

    iget-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    if-nez v0, :cond_7

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_7

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-eqz v0, :cond_7

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-eqz v0, :cond_7

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 507
    :cond_0
    iget-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2100()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v12

    .line 508
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    .line 509
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v3, v4, :cond_1

    const-string v4, "\u6b63\u5728\u67e5\u627e\u97f3\u6e90\u2026"

    goto :goto_0

    :cond_1
    const-string v4, "\u6b63\u5728\u4fdd\u5b58\u2026"

    :goto_0
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 510
    const/4 v14, 0x0

    move v0, v14

    :goto_1
    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->getChildCount()I

    move-result v4

    if-ge v0, v4, :cond_3

    .line 511
    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v4, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroid/widget/Button;

    if-eqz v4, :cond_2

    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v4, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v14}, Landroid/view/View;->setEnabled(Z)V

    .line 510
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 512
    :cond_3
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    const/4 v4, -0x3

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v14}, Landroid/widget/Button;->setEnabled(Z)V

    .line 513
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v3, v0, :cond_4

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_start:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    :goto_2
    move-object v6, v0

    goto :goto_4

    :cond_4
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->add:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v3, v0, :cond_5

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->member_add:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    goto :goto_2

    .line 514
    :cond_5
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->remove:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v3, v0, :cond_6

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->member_remove:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    goto :goto_3

    :cond_6
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    :goto_3
    move-object v6, v0

    :goto_4
    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->queued:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v10, v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    .line 513
    const/4 v9, 0x0

    invoke-static/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 517
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$2200()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v8

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v4, p2

    move-wide v6, v12

    :try_start_1
    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-virtual {v8, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_2 .. :try_end_2} :catch_1

    .line 522
    goto :goto_6

    .line 518
    :catch_0
    move-exception v0

    move-wide v12, v6

    goto :goto_5

    :catch_1
    move-exception v0

    .line 519
    :goto_5
    iput-boolean v14, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lastModel:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    invoke-direct {v1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->render(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    const-string v2, "\u540e\u53f0\u4ecd\u5728\u5904\u7406\u4e0a\u4e00\u64cd\u4f5c\uff0c\u8bf7\u7a0d\u540e\u5237\u65b0\u3002"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 520
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->worker_busy:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v9, 0x0

    iget-wide v10, v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    invoke-static/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 521
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->operation_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->worker_busy:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v10, v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    invoke-static/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 523
    :goto_6
    return-void

    .line 504
    :cond_7
    :goto_7
    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->operation_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v15, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    iget-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    if-eqz v0, :cond_8

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->worker_busy:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_8

    :cond_8
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_8
    move-object/from16 v16, v0

    iget-wide v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v20, 0x0

    const/16 v17, 0x0

    move-wide/from16 v18, v2

    invoke-static/range {v14 .. v21}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 505
    return-void
.end method

.method private syncFollow()V
    .locals 1

    .line 566
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1000()Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->follow:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->start()V

    goto :goto_0

    .line 567
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->follow:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->stop()V

    .line 568
    :goto_0
    return-void
.end method

.method private text(Ljava/lang/String;)V
    .locals 3

    .line 592
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 593
    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dp(I)I

    move-result p1

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->addView(Landroid/view/View;)V

    .line 594
    return-void
.end method

.method private visible()Z
    .locals 1

    .line 452
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 453
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 452
    :goto_0
    return v0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 22

    .line 619
    move-object/from16 v1, p0

    invoke-super {v1}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getRootView()Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rootLayout:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 622
    nop

    .line 623
    :try_start_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 624
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_6

    .line 625
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 626
    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v3, v6, :cond_2

    .line 627
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v6

    .line 628
    const/4 v7, -0x1

    if-ne v6, v7, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 629
    :cond_0
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    add-int/lit8 v5, v5, 0x1

    .line 626
    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 631
    :cond_2
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->identity_check:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    add-int v0, v4, v5

    if-nez v0, :cond_3

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_2

    :cond_3
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_2
    move-object v7, v0

    .line 632
    if-eqz v4, :cond_4

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->missing_id:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_3

    :cond_4
    if-eqz v5, :cond_5

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->duplicate_id:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_3

    :cond_5
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_3
    move-object v8, v0

    .line 633
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    iget-wide v10, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    .line 631
    const-wide/16 v12, 0x0

    invoke-static/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    .line 635
    :catchall_0
    move-exception v0

    :cond_6
    :goto_4
    nop

    .line 636
    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_attach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v15, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v20, 0x0

    const/16 v17, 0x0

    move-wide/from16 v18, v2

    invoke-static/range {v14 .. v21}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 637
    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->reload()V

    .line 638
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 11

    .line 640
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->follow:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->stop()V

    .line 641
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    iput-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 642
    :cond_0
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->gridOpen:Z

    .line 643
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    iput-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    .line 644
    :cond_1
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rootLayout:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_2
    iput-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    .line 645
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_detach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v9, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 646
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 657
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 658
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 659
    :cond_0
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 648
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz p2, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 649
    :cond_0
    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->follow:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    if-eqz p2, :cond_1

    if-eq p1, p0, :cond_1

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->syncFollow()V

    .line 650
    :cond_1
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 1

    .line 652
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    .line 653
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 654
    :cond_1
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->follow:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->syncFollow()V

    .line 655
    :cond_2
    return-void
.end method

.method ready()Z
    .locals 1

    .line 563
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->gridOpen:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method select(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 4

    .line 570
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 571
    :cond_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 572
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 573
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 574
    :cond_1
    new-instance v1, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    .line 575
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 577
    :cond_2
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->fitPanel()V

    .line 578
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->bringToFront()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->select(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    .line 579
    :cond_3
    return-void

    .line 570
    :cond_4
    :goto_0
    return-void
.end method
