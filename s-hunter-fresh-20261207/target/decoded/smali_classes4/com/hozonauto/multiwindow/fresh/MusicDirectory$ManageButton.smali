.class public final Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;
.super Landroid/widget/Button;
.source "MusicDirectory.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field private drawRecorded:Z

.field private generation:J

.field private lastModel:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

.field private lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

.field private listenedRoot:Landroid/view/View;

.field private panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

.field private final rootLayout:Landroid/view/View$OnLayoutChangeListener;

.field private rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

.field private status:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 10

    .line 271
    invoke-direct {p0, p1, p2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 264
    new-instance p2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;

    invoke-direct {p2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rootLayout:Landroid/view/View$OnLayoutChangeListener;

    .line 272
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getId()I

    move-result p2

    const/4 v0, -0x1

    const v1, 0x7f090357

    if-ne p2, v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->setId(I)V

    .line 273
    :cond_0
    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->initialize(Landroid/content/Context;)V

    .line 274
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

    .line 275
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getId()I

    move-result p1

    if-ne p1, v1, :cond_2

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->missing_id:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_1
    move-object v4, p1

    .line 274
    const/4 v5, 0x1

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 276
    const-string p1, "\uff0b \u7ba1\u7406"

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->setText(Ljava/lang/CharSequence;)V

    .line 277
    const-string p1, "\u7ba1\u7406\u539f\u5382\u4e0e\u7b2c\u4e09\u65b9\u97f3\u4e50\u97f3\u6e90"

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 278
    return-void
.end method

.method static synthetic access$1000(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0

    .line 240
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    return-void
.end method

.method static synthetic access$1100(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0

    .line 240
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->fitPanel()V

    return-void
.end method

.method static synthetic access$1400(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V
    .locals 0

    .line 240
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 0

    .line 240
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->submit(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 0

    .line 240
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->select(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;
    .locals 0

    .line 240
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;
    .locals 0

    .line 240
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Landroid/app/AlertDialog;
    .locals 0

    .line 240
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Z
    .locals 0

    .line 240
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result p0

    return p0
.end method

.method static synthetic access$602(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Z)Z
    .locals 0

    .line 240
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    return p1
.end method

.method static synthetic access$702(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;
    .locals 0

    .line 240
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lastModel:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    return-object p1
.end method

.method static synthetic access$800(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V
    .locals 0

    .line 240
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->render(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V

    return-void
.end method

.method static synthetic access$900(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;
    .locals 0

    .line 240
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    return-object p0
.end method

.method private button(Ljava/lang/String;Z)Landroid/widget/Button;
    .locals 3

    .line 423
    new-instance v0, Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 424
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

    .line 436
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 437
    if-nez v0, :cond_0

    return-void

    .line 438
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    .line 439
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    .line 440
    if-eqz v1, :cond_1

    :try_start_0
    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 441
    :catchall_0
    move-exception v2

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V

    throw v2

    :cond_1
    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V

    .line 442
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 280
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
    .locals 4

    .line 407
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto :goto_1

    .line 408
    :cond_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 409
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getBottom()I

    move-result v1

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dp(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 410
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v2

    if-le v2, v1, :cond_3

    if-gtz v1, :cond_1

    goto :goto_0

    .line 413
    :cond_1
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 414
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v0

    sub-int/2addr v0, v1

    .line 415
    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v3, v0, :cond_2

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 416
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setTranslationY(F)V

    .line 417
    return-void

    .line 411
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    return-void

    .line 407
    :cond_4
    :goto_1
    return-void
.end method

.method private invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V
    .locals 10

    .line 427
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-ne v0, p1, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eq v0, p2, :cond_0

    goto :goto_1

    .line 428
    :cond_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1700()Ljava/util/concurrent/ThreadPoolExecutor;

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

    .line 429
    instance-of v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-ne v2, p1, :cond_1

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1700()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->remove(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 430
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->operation_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v6, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    iget-wide v8, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->operation:J

    const/4 v5, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 429
    :cond_1
    goto :goto_0

    .line 431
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

    .line 432
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1300()Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p0, :cond_3

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1300()Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 433
    :cond_3
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_close:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 434
    return-void

    .line 427
    :cond_4
    :goto_1
    return-void
.end method

.method private render(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V
    .locals 9

    .line 350
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->removeAllViews()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    const/4 v1, -0x3

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 351
    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    const-string v0, "\u8bf7\u5237\u65b0\u8bfb\u53d6\u76ee\u5f55\u3002"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 352
    :cond_0
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    .line 353
    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u53ef\u89c1\u5019\u9009 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff1b\u6210\u5458 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    .line 354
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff1b\u6e20\u9053\u6210\u529f/\u62d2\u7edd/\u5931\u8d25 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsSucceeded:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v3, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsDenied:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsFailed:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 356
    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->truncated:Z

    if-eqz v2, :cond_1

    const-string v2, "\uff08\u8fbe\u5230\u626b\u63cf\u4e0a\u9650\uff0c\u7ed3\u679c\u4e0d\u5b8c\u6574\uff09"

    goto :goto_0

    :cond_1
    const-string v2, ""

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u3002\u672a\u53d1\u73b0\u4e0d\u4ee3\u8868\u672a\u5b89\u88c5\u3002"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 357
    :cond_2
    iget-boolean v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e0a\u6b21\u4fdd\u5b58\u672a\u786e\u8ba4\u6301\u4e45\u6210\u529f\u3002"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 358
    :cond_3
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 359
    iget-boolean v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    if-eqz v0, :cond_4

    const-string v0, "\u91cd\u8bd5\u4fdd\u5b58\u5f53\u524d\u76ee\u5f55"

    iget-boolean v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$5;

    invoke-direct {v2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$5;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 362
    :cond_4
    const-string v0, "\u5df2\u4fdd\u5b58\u6210\u5458\uff08\u4fdd\u5b58\u4e0d\u4ee3\u8868\u8fde\u63a5\u53ef\u7528\uff09"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 363
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "\u6682\u65e0\u53ef\u663e\u793a\u7684\u6210\u5458\u8bb0\u5f55\u3002"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 364
    :cond_5
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 365
    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const-string v5, "\n"

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;

    .line 366
    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    invoke-virtual {v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->key()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    invoke-virtual {v0, v6, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_6

    const-string v6, "\u8eab\u4efd\u6682\u65e0\u6cd5\u6838\u5bf9\uff0c\u4fdd\u7559\u610f\u56fe"

    goto :goto_2

    .line 368
    :cond_6
    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v7, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    iget-object v7, v7, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->signers:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    const-string v6, "\u672c\u673a\u8bc1\u4e66\u5feb\u7167\u4e00\u81f4\uff0c\u672a\u8ba4\u8bc1\u53d1\u5e03\u8005"

    goto :goto_2

    .line 369
    :cond_7
    const-string v6, "\u8eab\u4efd\u5df2\u53d8\u5316\uff0c\u7981\u6b62\u6cbf\u7528\uff1b\u9700\u79fb\u9664\u540e\u660e\u786e\u91cd\u52a0"

    .line 370
    :goto_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v8, v8, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    iget-object v8, v8, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    invoke-static {v7}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1800(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "\uff1b"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 371
    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    if-eqz v5, :cond_8

    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    invoke-virtual {v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->key()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->selected(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    const-string v5, "\u91cd\u65b0\u8fde\u63a5\u6b64\u97f3\u6e90"

    goto :goto_3

    :cond_8
    const-string v5, "\u8fde\u63a5\u5e76\u4f7f\u7528"

    :goto_3
    iget-boolean v6, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    if-eqz v6, :cond_9

    iget-boolean v6, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    if-nez v6, :cond_9

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-ne v6, v7, :cond_9

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-boolean v6, v6, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->exported:Z

    if-eqz v6, :cond_9

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v7, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    iget-object v7, v7, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->signers:Ljava/lang/String;

    .line 373
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    move v4, v1

    goto :goto_4

    :cond_9
    nop

    .line 371
    :goto_4
    invoke-direct {p0, v5, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v4

    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$6;

    invoke-direct {v5, p0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$6;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;)V

    .line 373
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 376
    const-string v4, "\u79fb\u9664"

    iget-boolean v5, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v4

    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;

    invoke-direct {v5, p0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$7;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 382
    goto/16 :goto_1

    .line 383
    :cond_a
    const-string v2, "\u53d1\u73b0\u7684\u5019\u9009"

    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 384
    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    if-eqz v2, :cond_d

    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 385
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1800(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\uff1b\u6765\u6e90 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    .line 386
    invoke-virtual {v7}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->name()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\uff1b\u672a\u8fde\u63a5/\u672a\u9a8c\u8bc1\u63a7\u5236\u80fd\u529b"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 385
    invoke-direct {p0, v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 387
    invoke-virtual {v3}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    .line 388
    if-eqz v6, :cond_b

    const-string v7, "\u5df2\u4fdd\u5b58\uff0c\u5f85\u8fde\u63a5"

    goto :goto_6

    :cond_b
    const-string v7, "\u4fdd\u5b58\u6210\u5458"

    :goto_6
    if-nez v6, :cond_c

    iget-boolean v6, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    if-eqz v6, :cond_c

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-static {v6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validSigners(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-eq v6, v8, :cond_c

    move v6, v1

    goto :goto_7

    :cond_c
    move v6, v4

    :goto_7
    invoke-direct {p0, v7, v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v6

    new-instance v7, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$8;

    invoke-direct {v7, p0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$8;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    .line 389
    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 392
    goto :goto_5

    .line 393
    :cond_d
    return-void
.end method

.method private select(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 4

    .line 395
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 396
    :cond_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 397
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 398
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 399
    :cond_1
    new-instance v1, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$9;

    invoke-direct {v3, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$9;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    .line 402
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    :cond_2
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->fitPanel()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->bringToFront()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->select(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    .line 405
    return-void

    .line 395
    :cond_3
    :goto_0
    return-void
.end method

.method private submit(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 22

    .line 328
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

    .line 332
    :cond_0
    iget-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1600()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v12

    .line 333
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    .line 334
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v3, v4, :cond_1

    const-string v4, "\u6b63\u5728\u8bfb\u53d6\u53ef\u89c1\u5019\u9009\u4e0e\u5df2\u4fdd\u5b58\u6210\u5458\u2026"

    goto :goto_0

    :cond_1
    const-string v4, "\u6b63\u5728\u6838\u5bf9\u5e76\u4fdd\u5b58\u6210\u5458\u610f\u56fe\u2026"

    :goto_0
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    const/4 v14, 0x0

    move v0, v14

    :goto_1
    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->getChildCount()I

    move-result v4

    if-ge v0, v4, :cond_3

    .line 336
    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v4, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroid/widget/Button;

    if-eqz v4, :cond_2

    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v4, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v14}, Landroid/view/View;->setEnabled(Z)V

    .line 335
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 337
    :cond_3
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    const/4 v4, -0x3

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v14}, Landroid/widget/Button;->setEnabled(Z)V

    .line 338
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

    .line 339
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

    .line 338
    const/4 v9, 0x0

    invoke-static/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 342
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1700()Ljava/util/concurrent/ThreadPoolExecutor;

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

    .line 347
    goto :goto_6

    .line 343
    :catch_0
    move-exception v0

    move-wide v12, v6

    goto :goto_5

    :catch_1
    move-exception v0

    .line 344
    :goto_5
    iput-boolean v14, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lastModel:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    invoke-direct {v1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->render(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    const-string v2, "\u540e\u53f0\u4ecd\u5728\u5904\u7406\u4e0a\u4e00\u64cd\u4f5c\uff0c\u8bf7\u7a0d\u540e\u5237\u65b0\u3002"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 345
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->worker_busy:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v9, 0x0

    iget-wide v10, v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    invoke-static/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 346
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->operation_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->worker_busy:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v10, v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    invoke-static/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 348
    :goto_6
    return-void

    .line 329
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

    .line 330
    return-void
.end method

.method private text(Ljava/lang/String;)V
    .locals 3

    .line 419
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 420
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

    .line 421
    return-void
.end method

.method private visible()Z
    .locals 1

    .line 279
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 22

    .line 444
    move-object/from16 v1, p0

    invoke-super {v1}, Landroid/widget/Button;->onAttachedToWindow()V

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getRootView()Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rootLayout:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 445
    const/4 v0, 0x0

    iput-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->drawRecorded:Z

    .line 448
    nop

    .line 449
    :try_start_0
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 450
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_6

    .line 451
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 452
    move v4, v0

    move v5, v4

    :goto_0
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v0, v6, :cond_2

    .line 453
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v6

    .line 454
    const/4 v7, -0x1

    if-ne v6, v7, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 455
    :cond_0
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    add-int/lit8 v5, v5, 0x1

    .line 452
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 457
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

    .line 458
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

    .line 459
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    iget-wide v10, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    .line 457
    const-wide/16 v12, 0x0

    invoke-static/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    .line 461
    :catchall_0
    move-exception v0

    :cond_6
    :goto_4
    nop

    .line 462
    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_attach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v15, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v20, 0x0

    const/16 v17, 0x0

    move-wide/from16 v18, v2

    invoke-static/range {v14 .. v21}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 463
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 20

    .line 282
    move-object/from16 v1, p0

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v6, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 283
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

    .line 284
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

    .line 285
    :cond_1
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1200(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 286
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_1

    .line 289
    :cond_2
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1300()Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    .line 290
    if-eqz v2, :cond_3

    if-eq v2, v1, :cond_3

    invoke-direct {v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 291
    :cond_3
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1302(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    invoke-direct {v2, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;-><init>(J)V

    iput-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 292
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 293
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

    .line 294
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 295
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 296
    const-string v5, "\u539f\u5382\u97f3\u6e90\u6cbf\u539f\u5207\u6e90\u94fe\uff1b\u7b2c\u4e09\u65b9\u8fde\u63a5\u6240\u9009\u5e94\u7528\u7684\u516c\u5f00\u5a92\u4f53\u670d\u52a1\uff0c\u6216\u5df2\u6709\u8bfb\u53d6\u6388\u6743\u7684\u552f\u4e00\u64ad\u653e\u4f1a\u8bdd\u3002\u4fdd\u5b58\u540e\u4ecd\u9700\u70b9\u201c\u8fde\u63a5\u5e76\u4f7f\u7528\u201d\uff0c\u64ad\u653e\u9700\u624b\u52a8\u64cd\u4f5c\u3002\u8fde\u63a5\u5931\u8d25\u53ef\u5148\u6253\u5f00\u5e94\u7528\u64ad\u653e\u540e\u91cd\u8bd5\uff1b\u4e0d\u4f1a\u81ea\u52a8\u6388\u4e88\u6743\u9650\u3002\u65e7\u8bb0\u5f55\u4fdd\u7559\uff0c\u8bc1\u4e66\u4ec5\u4f5c\u672c\u673a\u8fde\u7eed\u6027\u6838\u5bf9\u3002"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 297
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 298
    new-instance v4, Landroid/widget/Button;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v5, "\u5bfc\u51fa\u8bca\u65ad"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 299
    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$2;

    invoke-direct {v5, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$2;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 302
    new-instance v4, Landroid/widget/ScrollView;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 303
    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v1, v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Landroid/content/Context;)V

    iput-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    iget-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v5, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->setOrientation(I)V

    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 304
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    invoke-direct {v3, v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u97f3\u4e50\u97f3\u6e90\u7ba1\u7406 \u00b7 \u8def\u7ebfA"

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 306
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

    .line 307
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 308
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    new-instance v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$3;

    invoke-direct {v4, v1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$3;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;)V

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 312
    :try_start_0
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 313
    if-eqz v0, :cond_4

    .line 314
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

    .line 315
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

    .line 316
    if-lez v2, :cond_4

    if-lez v4, :cond_4

    invoke-virtual {v0, v2, v4}, Landroid/view/Window;->setLayout(II)V

    .line 318
    :cond_4
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    const/4 v2, -0x3

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$4;

    invoke-direct {v2, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$4;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 321
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v8, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    const-wide/16 v10, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 322
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    invoke-direct {v1, v0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->submit(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 325
    goto :goto_0

    .line 323
    :catch_0
    move-exception v0

    .line 324
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->component_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v8, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v10, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 326
    :goto_0
    return-void

    .line 287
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

.method protected onDetachedFromWindow()V
    .locals 11

    .line 472
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    .line 473
    :cond_0
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rootLayout:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v2}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_1
    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    .line 474
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_detach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v9, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    invoke-super {p0}, Landroid/widget/Button;->onDetachedFromWindow()V

    .line 475
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 465
    invoke-super {p0, p1}, Landroid/widget/Button;->onDraw(Landroid/graphics/Canvas;)V

    .line 466
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->drawRecorded:Z

    if-nez p1, :cond_0

    .line 467
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->drawRecorded:Z

    .line 468
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_draw:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v6, 0x0

    const/4 v3, 0x1

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 470
    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 484
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Button;->onSizeChanged(IIII)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 485
    :cond_0
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 477
    invoke-super {p0, p1, p2}, Landroid/widget/Button;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 478
    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 1

    .line 480
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->panel:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    .line 481
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/Button;->onWindowVisibilityChanged(I)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 482
    :cond_1
    return-void
.end method
