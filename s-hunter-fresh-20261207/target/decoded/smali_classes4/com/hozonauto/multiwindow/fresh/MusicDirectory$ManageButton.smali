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


# instance fields
.field private busy:Z

.field private dialog:Landroid/app/AlertDialog;

.field private generation:J

.field private lastModel:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

.field private lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

.field private listenedRoot:Landroid/view/View;

.field private final rootLayout:Landroid/view/View$OnLayoutChangeListener;

.field private rows:Landroid/widget/LinearLayout;

.field private status:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 234
    invoke-direct {p0, p1, p2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 228
    new-instance p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rootLayout:Landroid/view/View$OnLayoutChangeListener;

    .line 234
    const-string p1, "\uff0b \u7ba1\u7406"

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->setText(Ljava/lang/CharSequence;)V

    .line 235
    const-string p1, "\u7ba1\u7406\u7b2c\u4e09\u65b9\u97f3\u4e50\u97f3\u6e90"

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 236
    return-void
.end method

.method static synthetic access$1200(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V
    .locals 0

    .line 219
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 0

    .line 219
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->submit(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;
    .locals 0

    .line 219
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Landroid/app/AlertDialog;
    .locals 0

    .line 219
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Z
    .locals 0

    .line 219
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result p0

    return p0
.end method

.method static synthetic access$602(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Z)Z
    .locals 0

    .line 219
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    return p1
.end method

.method static synthetic access$702(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;
    .locals 0

    .line 219
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lastModel:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    return-object p1
.end method

.method static synthetic access$800(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V
    .locals 0

    .line 219
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->render(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V

    return-void
.end method

.method static synthetic access$900(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V
    .locals 0

    .line 219
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    return-void
.end method

.method private button(Ljava/lang/String;Z)Landroid/widget/Button;
    .locals 3

    .line 340
    new-instance v0, Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 341
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private close()V
    .locals 3

    .line 352
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 353
    if-nez v0, :cond_0

    return-void

    .line 354
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    .line 355
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    .line 356
    if-eqz v1, :cond_1

    :try_start_0
    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 357
    :catchall_0
    move-exception v2

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V

    throw v2

    :cond_1
    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V

    .line 358
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 238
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

.method private invalidateLease(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;Landroid/content/DialogInterface;)V
    .locals 8

    .line 344
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-ne v0, p1, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eq v0, p2, :cond_0

    goto :goto_1

    .line 345
    :cond_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1500()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/BlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 346
    instance-of v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-ne v1, p1, :cond_1

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1500()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->remove(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 347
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

    .line 348
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1100()Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p0, :cond_3

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1100()Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 349
    :cond_3
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_close:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 350
    return-void

    .line 344
    :cond_4
    :goto_1
    return-void
.end method

.method private render(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V
    .locals 8

    .line 299
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    const/4 v1, -0x3

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 300
    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    const-string v0, "\u8bf7\u5237\u65b0\u8bfb\u53d6\u76ee\u5f55\u3002"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 301
    :cond_0
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    .line 302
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

    .line 303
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

    .line 305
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

    .line 306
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

    .line 307
    :cond_3
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 308
    iget-boolean v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    if-eqz v0, :cond_4

    const-string v0, "\u91cd\u8bd5\u4fdd\u5b58\u5f53\u524d\u76ee\u5f55"

    iget-boolean v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$4;

    invoke-direct {v2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$4;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 311
    :cond_4
    const-string v0, "\u5df2\u6dfb\u52a0\u6210\u5458"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 312
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "\u6682\u65e0\u53ef\u663e\u793a\u7684\u6210\u5458\u8bb0\u5f55\u3002"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 313
    :cond_5
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 314
    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "\n"

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;

    .line 315
    iget-object v5, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    invoke-virtual {v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->key()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    invoke-virtual {v0, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    iget-object v5, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, "\u8eab\u4efd\u6682\u65e0\u6cd5\u6838\u5bf9\uff0c\u4fdd\u7559\u610f\u56fe"

    goto :goto_2

    .line 317
    :cond_6
    iget-object v5, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->signers:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    const-string v5, "\u672c\u673a\u8bc1\u4e66\u5feb\u7167\u4e00\u81f4\uff0c\u672a\u8ba4\u8bc1\u53d1\u5e03\u8005"

    goto :goto_2

    .line 318
    :cond_7
    const-string v5, "\u8eab\u4efd\u5df2\u53d8\u5316\uff0c\u7981\u6b62\u6cbf\u7528\uff1b\u9700\u79fb\u9664\u540e\u660e\u786e\u91cd\u52a0"

    .line 319
    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v7, v7, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    iget-object v7, v7, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    invoke-static {v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1600(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\uff1b"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 320
    const-string v4, "\u79fb\u9664"

    iget-boolean v5, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v4

    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$5;

    invoke-direct {v5, p0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$5;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 323
    goto/16 :goto_1

    .line 324
    :cond_8
    const-string v2, "\u53d1\u73b0\u7684\u5019\u9009"

    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 325
    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    if-eqz v2, :cond_b

    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 326
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1600(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\uff1b\u6765\u6e90 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    .line 327
    invoke-virtual {v6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->name()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\uff1b\u672a\u8fde\u63a5/\u672a\u9a8c\u8bc1\u63a7\u5236\u80fd\u529b"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 326
    invoke-direct {p0, v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->text(Ljava/lang/String;)V

    .line 328
    invoke-virtual {v3}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    .line 329
    if-eqz v5, :cond_9

    const-string v6, "\u5df2\u6dfb\u52a0"

    goto :goto_4

    :cond_9
    const-string v6, "\u6dfb\u52a0"

    :goto_4
    if-nez v5, :cond_a

    iget-boolean v5, p1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    if-eqz v5, :cond_a

    iget-object v5, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validSigners(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    iget-object v5, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-eq v5, v7, :cond_a

    move v5, v1

    goto :goto_5

    :cond_a
    const/4 v5, 0x0

    :goto_5
    invoke-direct {p0, v6, v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v5

    new-instance v6, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$6;

    invoke-direct {v6, p0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$6;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    .line 330
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 333
    goto :goto_3

    .line 334
    :cond_b
    return-void
.end method

.method private submit(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 15

    .line 281
    move-object/from16 v3, p1

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 282
    :cond_0
    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1400()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v12

    .line 283
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    .line 284
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v3, v1, :cond_1

    const-string v1, "\u6b63\u5728\u8bfb\u53d6\u53ef\u89c1\u5019\u9009\u4e0e\u5df2\u4fdd\u5b58\u6210\u5458\u2026"

    goto :goto_0

    :cond_1
    const-string v1, "\u6b63\u5728\u6838\u5bf9\u5e76\u4fdd\u5b58\u6210\u5458\u610f\u56fe\u2026"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 285
    const/4 v14, 0x0

    move v0, v14

    :goto_1
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 286
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/Button;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v14}, Landroid/view/View;->setEnabled(Z)V

    .line 285
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 287
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    const/4 v1, -0x3

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v14}, Landroid/widget/Button;->setEnabled(Z)V

    .line 288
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

    .line 289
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

    .line 288
    const/4 v9, 0x0

    invoke-static/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 292
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1500()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v8

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v1, p0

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

    .line 296
    goto :goto_6

    .line 293
    :catch_0
    move-exception v0

    move-wide v12, v6

    goto :goto_5

    :catch_1
    move-exception v0

    .line 294
    :goto_5
    iput-boolean v14, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->busy:Z

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lastModel:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->render(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    const-string v2, "\u540e\u53f0\u4ecd\u5728\u5904\u7406\u4e0a\u4e00\u64cd\u4f5c\uff0c\u8bf7\u7a0d\u540e\u5237\u65b0\u3002"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 295
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->worker_busy:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v9, 0x0

    iget-wide v10, v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    invoke-static/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 297
    :goto_6
    return-void

    .line 281
    :cond_7
    :goto_7
    return-void
.end method

.method private text(Ljava/lang/String;)V
    .locals 3

    .line 336
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 337
    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dp(I)I

    move-result p1

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 338
    return-void
.end method

.method private visible()Z
    .locals 1

    .line 237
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
    .locals 10

    .line 360
    invoke-super {p0}, Landroid/widget/Button;->onAttachedToWindow()V

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getRootView()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rootLayout:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 361
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_attach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 362
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 20

    .line 240
    move-object/from16 v1, p0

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

    .line 241
    :cond_0
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    return-void

    .line 242
    :cond_1
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1000(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 243
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_1

    .line 246
    :cond_2
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1100()Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    .line 247
    if-eqz v2, :cond_3

    if-eq v2, v1, :cond_3

    invoke-direct {v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 248
    :cond_3
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1102(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    invoke-direct {v2, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;-><init>(J)V

    iput-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 249
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 250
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

    .line 251
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 253
    const-string v5, "\u6dfb\u52a0\u53ea\u4fdd\u5b58\u6210\u5458\u610f\u56fe\uff1b\u4e0d\u4f1a\u542f\u52a8\u3001\u8fde\u63a5\u6216\u64ad\u653e\u3002\u8bc1\u4e66\u4ec5\u4f5c\u672c\u673a\u8fde\u7eed\u6027\u6838\u5bf9\uff0c\u672a\u8ba4\u8bc1\u53d1\u5e03\u8005\u3002\u9009\u62e9\u4e0e\u63a7\u5236\u6682\u4e0d\u53ef\u7528\uff0c\u539f\u5382\u97f3\u6e90\u7167\u5e38\u4f7f\u7528\u3002"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 254
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    new-instance v4, Landroid/widget/ScrollView;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 256
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 257
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    invoke-direct {v3, v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u7b2c\u4e09\u65b9\u97f3\u6e90\u7ba1\u7406"

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 259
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

    .line 260
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 261
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    new-instance v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$2;

    invoke-direct {v4, v1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$2;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;)V

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 265
    :try_start_0
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 266
    if-eqz v0, :cond_4

    .line 267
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

    .line 268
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

    .line 269
    if-lez v2, :cond_4

    if-lez v4, :cond_4

    invoke-virtual {v0, v2, v4}, Landroid/view/Window;->setLayout(II)V

    .line 271
    :cond_4
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    const/4 v2, -0x3

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$3;

    invoke-direct {v2, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$3;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 274
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v8, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    const-wide/16 v10, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 275
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    invoke-direct {v1, v0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->submit(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 278
    goto :goto_0

    .line 276
    :catch_0
    move-exception v0

    .line 277
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->component_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v8, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v10, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 279
    :goto_0
    return-void

    .line 244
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
    .locals 9

    .line 364
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->rootLayout:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->listenedRoot:Landroid/view/View;

    .line 365
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_detach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->generation:J

    const-wide/16 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    invoke-super {p0}, Landroid/widget/Button;->onDetachedFromWindow()V

    .line 366
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 374
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Button;->onSizeChanged(IIII)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 375
    :cond_0
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 368
    invoke-super {p0, p1, p2}, Landroid/widget/Button;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 369
    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 371
    invoke-super {p0, p1}, Landroid/widget/Button;->onWindowVisibilityChanged(I)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->dialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->visible()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->close()V

    .line 372
    :cond_0
    return-void
.end method
