.class public final Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;
.super Landroid/widget/ScrollView;
.source "MusicCardPanel.java"

# interfaces
.implements Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;


# static fields
.field private static current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final artist:Landroid/widget/TextView;

.field private disposed:Z

.field private dragging:Z

.field private duration:J

.field private final manage:Ljava/lang/Runnable;

.field private final next:Landroid/widget/Button;

.field private final play:Landroid/widget/Button;

.field private final playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

.field private final previous:Landroid/widget/Button;

.field private final progress:Landroid/widget/SeekBar;

.field private final source:Landroid/widget/TextView;

.field private final state:Landroid/widget/TextView;

.field private final time:Landroid/widget/TextView;

.field private final title:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 4

    .line 27
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->manage:Ljava/lang/Runnable;

    .line 28
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setId(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setFillViewport(Z)V

    const/16 v1, 0x1e

    const/16 v2, 0x22

    const/16 v3, 0x1c

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setBackgroundColor(I)V

    .line 29
    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setClickable(Z)V

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x42000000    # 32.0f

    mul-float/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setElevation(F)V

    .line 30
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 31
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 32
    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->addView(Landroid/view/View;)V

    .line 33
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->label(Landroid/widget/LinearLayout;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->source:Landroid/widget/TextView;

    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->label(Landroid/widget/LinearLayout;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->state:Landroid/widget/TextView;

    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->label(Landroid/widget/LinearLayout;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->title:Landroid/widget/TextView;

    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->label(Landroid/widget/LinearLayout;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->artist:Landroid/widget/TextView;

    .line 34
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 35
    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;

    invoke-direct {v2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V

    const-string v3, "\u4e0a\u4e00\u9996"

    invoke-direct {p0, v0, v3, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->previous:Landroid/widget/Button;

    .line 36
    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;

    invoke-direct {v2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V

    const-string v3, "\u64ad\u653e"

    invoke-direct {p0, v0, v3, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/widget/Button;

    .line 37
    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;

    invoke-direct {v2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V

    const-string v3, "\u4e0b\u4e00\u9996"

    invoke-direct {p0, v0, v3, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->next:Landroid/widget/Button;

    .line 38
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    const/16 v2, 0x3e8

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setMax(I)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 39
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->label(Landroid/widget/LinearLayout;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->time:Landroid/widget/TextView;

    .line 40
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$4;

    invoke-direct {v2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$4;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 47
    const-string v0, "\u7ba1\u7406\u97f3\u4e50\u97f3\u6e90"

    invoke-direct {p0, v1, v0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 48
    new-instance p2, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$5;

    invoke-direct {p2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$5;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V

    const-string v0, "\u8fd4\u56de\u539f\u5382\u5361\u7247\uff08\u4e0d\u505c\u6b62\u64ad\u653e\uff09"

    invoke-direct {p0, v1, v0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 49
    new-instance p2, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-direct {p2, p1, p0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;-><init>(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    .line 50
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    return-object p0
.end method

.method static synthetic access$102(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;Z)Z
    .locals 0

    .line 17
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dragging:Z

    return p1
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)J
    .locals 2

    .line 17
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    return-wide v0
.end method

.method static synthetic access$300()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 17
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method private button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .locals 2

    .line 56
    new-instance v0, Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 57
    new-instance p1, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$6;

    invoke-direct {p1, p0, p3}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$6;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    return-object v0
.end method

.method private static clock(J)Ljava/lang/String;
    .locals 3

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/32 v1, 0xea60

    div-long v1, p0, v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    div-long/2addr p0, v1

    const-wide/16 v1, 0x3c

    rem-long/2addr p0, v1

    const-wide/16 v1, 0xa

    cmp-long v1, p0, v1

    if-gez v1, :cond_0

    const-string v1, "0"

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private label(Landroid/widget/LinearLayout;)Landroid/widget/TextView;
    .locals 4

    .line 52
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 53
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static oemSelected()V
    .locals 9

    .line 86
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$7;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$7;-><init>()V

    .line 97
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 98
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 99
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->output_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v5, -0x1

    const-wide/16 v7, -0x1

    const/4 v4, 0x0

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 100
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V
    .locals 10

    .line 70
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    .line 71
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->state:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->title:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->artist:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/widget/Button;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playPause:Z

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/widget/Button;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    if-eqz v1, :cond_1

    const-string v1, "\u6682\u505c"

    goto :goto_0

    :cond_1
    const-string v1, "\u64ad\u653e"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 73
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->previous:Landroid/widget/Button;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->previous:Z

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->next:Landroid/widget/Button;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->next:Z

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 74
    iget-wide v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->duration:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->seek:Z

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 75
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dragging:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_2

    iget-wide v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->position:J

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    div-long/2addr v1, v5

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 76
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->time:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->position:J

    invoke-static {v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->clock(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    invoke-static {v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->clock(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_submit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-boolean v5, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->connected:Z

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 78
    return-void
.end method

.method public dispose()V
    .locals 1

    .line 81
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    .line 82
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->release()V

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_1

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 83
    :cond_1
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 84
    :cond_2
    return-void
.end method

.method public disposed()Z
    .locals 1

    .line 68
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 101
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    invoke-super {p0}, Landroid/widget/ScrollView;->onDetachedFromWindow()V

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 107
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onVisibilityChanged(Landroid/view/View;I)V

    .line 108
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->isShown()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    .line 109
    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 103
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onWindowVisibilityChanged(I)V

    .line 104
    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    .line 105
    :cond_0
    return-void
.end method

.method public removed(Ljava/lang/String;)V
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->selected(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    :cond_0
    return-void
.end method

.method public select(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 2

    .line 61
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    .line 62
    :cond_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    if-eqz v0, :cond_1

    if-eq v0, p0, :cond_1

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    .line 63
    :cond_1
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    .line 64
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->source:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->connect(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    .line 65
    return-void
.end method

.method public selected(Ljava/lang/String;)Z
    .locals 1

    .line 67
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->selected(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
