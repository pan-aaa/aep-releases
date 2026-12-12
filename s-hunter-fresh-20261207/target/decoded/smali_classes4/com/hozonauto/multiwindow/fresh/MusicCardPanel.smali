.class public final Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;
.super Landroid/widget/FrameLayout;
.source "MusicCardPanel.java"

# interfaces
.implements Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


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
.field private final album:Landroid/widget/ImageView;

.field private final artist:Landroid/widget/TextView;

.field private final covered:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private disposed:Z

.field private dragging:Z

.field private duration:J

.field private final durationView:Landroid/widget/TextView;

.field private final header:Landroid/view/View;

.field private mirroredGeometry:I

.field private final mirrors:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Landroid/view/View;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final next:Landroid/view/View;

.field private pendingDraw:Z

.field private final play:Landroid/view/View;

.field private final playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

.field private final previous:Landroid/view/View;

.field private final progress:Landroid/widget/SeekBar;

.field private final source:Landroid/widget/ImageView;

.field private sourceIcon:Landroid/graphics/drawable/Drawable;

.field private final time:Landroid/widget/TextView;

.field private final title:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 8

    .line 39
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 34
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->covered:Ljava/util/LinkedHashMap;

    .line 35
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirrors:Ljava/util/LinkedHashMap;

    .line 40
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setId(I)V

    .line 41
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x42000000    # 32.0f

    mul-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setElevation(F)V

    .line 42
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "layout"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "dock_card_media_play_panel"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 43
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v0, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 44
    const-string v0, "dock_card_media_type_expand"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->header:Landroid/view/View;

    .line 45
    const-string v0, "source_icon"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->source:Landroid/widget/ImageView;

    .line 46
    const-string v0, "fresh_music_manage_button"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 47
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 48
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 49
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v4

    .line 50
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 51
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v5, "style"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "HozonTheme.Widget.Button.TextOnly.Mini"

    invoke-virtual {v0, v7, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 52
    new-instance v5, Landroid/widget/Button;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct {v5, p1, v6, v7, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 53
    invoke-virtual {v5, v4}, Landroid/widget/Button;->setId(I)V

    .line 54
    const-string v0, "\uff0b \u7ba1\u7406"

    invoke-virtual {v5, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 55
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;

    invoke-direct {v0, p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;Ljava/lang/Runnable;)V

    invoke-virtual {v5, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    invoke-virtual {v1, v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->header:Landroid/view/View;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    const-string p2, "dock_card_btn_collect"

    invoke-direct {p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 67
    if-eqz p2, :cond_0

    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 68
    :cond_0
    const-string p2, "tv_title"

    invoke-direct {p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->title:Landroid/widget/TextView;

    .line 69
    const-string p2, "tv_album"

    invoke-direct {p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->artist:Landroid/widget/TextView;

    .line 70
    const-string p2, "music_time"

    invoke-direct {p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->time:Landroid/widget/TextView;

    .line 71
    const-string p2, "music_duration"

    invoke-direct {p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->durationView:Landroid/widget/TextView;

    .line 72
    const-string p2, "dock_card_iv_album"

    invoke-direct {p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    .line 73
    const-string p2, "dock_card_btn_state"

    invoke-direct {p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/view/View;

    .line 74
    const-string p2, "dock_card_btn_previous"

    invoke-direct {p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->previous:Landroid/view/View;

    .line 75
    const-string p2, "dock_card_btn_next"

    invoke-direct {p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->next:Landroid/view/View;

    .line 76
    const-string p2, "dock_card_seek_media_progress"

    invoke-direct {p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    .line 77
    new-instance p2, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-direct {p2, p1, p0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;-><init>(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    .line 78
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/view/View;

    invoke-direct {p0, p1, v7}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->bind(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->previous:Landroid/view/View;

    invoke-direct {p0, p1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->bind(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->next:Landroid/view/View;

    const/4 p2, 0x2

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->bind(Landroid/view/View;I)V

    .line 79
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    const/16 p2, 0x3e8

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 80
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    new-instance p2, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;

    invoke-direct {p2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 88
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;Ljava/lang/String;)Landroid/view/View;
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->original(Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$102(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;Z)Z
    .locals 0

    .line 22
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dragging:Z

    return p1
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)J
    .locals 2

    .line 22
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    return-object p0
.end method

.method static synthetic access$400()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 22
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method private bind(Landroid/view/View;I)V
    .locals 1

    .line 140
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$4;

    invoke-direct {v0, p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$4;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    return-void
.end method

.method private static clock(J)Ljava/lang/String;
    .locals 3

    .line 212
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

.method private lookup(Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 91
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public static oemSelected()V
    .locals 9

    .line 228
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$5;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$5;-><init>()V

    .line 240
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 241
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 242
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->output_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v5, -0x1

    const-wide/16 v7, -0x1

    const/4 v4, 0x0

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 243
    :cond_1
    :goto_0
    return-void
.end method

.method private original(Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 95
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 96
    :cond_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 97
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v2, p1, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 98
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 99
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 100
    if-ne v3, p0, :cond_1

    goto :goto_1

    .line 101
    :cond_1
    invoke-virtual {v3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 102
    if-eqz v3, :cond_2

    return-object v3

    .line 98
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 104
    :cond_3
    return-object v1
.end method


# virtual methods
.method public changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V
    .locals 9

    .line 181
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    .line 182
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->title:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->state:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->artist:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/view/View;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playPause:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 185
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/view/View;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-boolean v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    if-eqz v2, :cond_2

    .line 186
    const-string v2, "dock_card_button_pause_selector"

    goto :goto_1

    :cond_2
    const-string v2, "dock_card_button_play_selector"

    :goto_1
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 185
    const-string v4, "drawable"

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 187
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/view/View;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    if-eqz v1, :cond_3

    const-string v1, "\u6682\u505c"

    goto :goto_2

    :cond_3
    const-string v1, "\u64ad\u653e"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 188
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->previous:Landroid/view/View;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->previous:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 189
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->next:Landroid/view/View;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->next:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 190
    iget-wide v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->duration:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    .line 191
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->seek:Z

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 192
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dragging:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_4

    iget-wide v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->position:J

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    div-long/2addr v1, v5

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 193
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->time:Landroid/widget/TextView;

    iget-wide v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->position:J

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->clock(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 194
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->durationView:Landroid/widget/TextView;

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->clock(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artwork:Landroid/graphics/Bitmap;

    .line 196
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_4

    .line 197
    :cond_6
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->sourceIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->sourceIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 198
    :cond_7
    :goto_4
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->pendingDraw:Z

    .line 199
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->invalidate()V

    .line 200
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_submit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-boolean v4, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->connected:Z

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 201
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 204
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 205
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->pendingDraw:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 206
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->pendingDraw:Z

    .line 207
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_draw:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v3, 0x1

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 209
    :cond_0
    return-void
.end method

.method public dispose()V
    .locals 3

    .line 216
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    .line 217
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    .line 218
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->release()V

    .line 219
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 220
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->covered:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    .line 221
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->covered:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 222
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirrors:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 223
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_3

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 224
    :cond_3
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 225
    :cond_4
    return-void
.end method

.method public disposed()Z
    .locals 1

    .line 178
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 245
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method public onPreDraw()Z
    .locals 12

    .line 108
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->covered:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_1

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    .line 110
    :cond_2
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getWidth()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getHeight()I

    move-result v2

    add-int/2addr v0, v2

    .line 111
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirrors:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 112
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    add-int/2addr v0, v4

    .line 113
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v4

    add-int/2addr v0, v4

    .line 114
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v0, v4

    .line 115
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr v0, v3

    .line 116
    goto :goto_1

    .line 117
    :cond_3
    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirroredGeometry:I

    if-eq v0, v2, :cond_6

    .line 118
    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirroredGeometry:I

    .line 119
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirrors:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 120
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 122
    :try_start_0
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    new-array v6, v1, [Ljava/lang/Class;

    .line 123
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    aput-object v7, v6, v3

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    .line 124
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 127
    goto :goto_4

    .line 125
    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    .line 126
    :goto_3
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_submit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->contract_pending:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 128
    :goto_4
    goto :goto_2

    .line 129
    :cond_4
    const-string v0, "music_time"

    const-string v2, "music_duration"

    const-string v4, "tv_title"

    const-string v5, "tv_album"

    filled-new-array {v4, v5, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 130
    move v2, v3

    :goto_5
    const/4 v4, 0x4

    if-ge v2, v4, :cond_6

    aget-object v4, v0, v2

    .line 131
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->original(Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 132
    instance-of v6, v5, Landroid/widget/TextView;

    if-eqz v6, :cond_5

    instance-of v6, v4, Landroid/widget/TextView;

    if-eqz v6, :cond_5

    .line 133
    check-cast v4, Landroid/widget/TextView;

    check-cast v5, Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getTextSize()F

    move-result v5

    invoke-virtual {v4, v3, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 130
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 136
    :cond_6
    return v1
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 251
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onVisibilityChanged(Landroid/view/View;I)V

    .line 252
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->isShown()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    .line 253
    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 247
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    .line 248
    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    .line 249
    :cond_0
    return-void
.end method

.method public removed(Ljava/lang/String;)V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->selected(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    :cond_0
    return-void
.end method

.method public select(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 8

    .line 146
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    .line 147
    :cond_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    .line 148
    if-eqz v0, :cond_1

    if-eq v0, p0, :cond_1

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    .line 149
    :cond_1
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    .line 150
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->covered:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 151
    const-string v6, "dock_card_media_type_expand"

    const-string v7, "fresh_music_manage_button"

    const-string v1, "dock_card_iv_album"

    const-string v2, "media_info_layout"

    const-string v3, "progress_layout"

    const-string v4, "control_btn_group"

    const-string v5, "dock_card_btn_hint"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    .line 153
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x7

    if-ge v1, v2, :cond_3

    aget-object v2, v0, v1

    .line 154
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->original(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 155
    if-eqz v3, :cond_2

    if-eqz v2, :cond_2

    .line 156
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->covered:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Landroid/view/View;->getAlpha()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirrors:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    .line 153
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 161
    :cond_3
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 162
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->onPreDraw()Z

    .line 165
    :cond_4
    :try_start_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->sourceIcon:Landroid/graphics/drawable/Drawable;

    .line 166
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->sourceIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 167
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->source:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->sourceIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 170
    goto :goto_1

    .line 168
    :catch_0
    move-exception v0

    .line 169
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->sourceIcon:Landroid/graphics/drawable/Drawable;

    .line 171
    :goto_1
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 172
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->header:Landroid/view/View;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff0c\u5207\u6362\u97f3\u6e90"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 173
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->connect(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    .line 174
    return-void
.end method

.method public selected(Ljava/lang/String;)Z
    .locals 1

    .line 177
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
