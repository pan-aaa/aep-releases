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

.field private final controls:Landroid/view/View;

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

.field private gridOpen:Z

.field private final header:Landroid/view/View;

.field private final lyricLines:[Landroid/widget/TextView;

.field private lyricRows:I

.field private final lyricView:Landroid/widget/LinearLayout;

.field private final lyrics:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

.field private final mediaInfo:Landroid/view/View;

.field private final mediaInfoVisibility:I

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

.field private final progressGroup:Landroid/view/View;

.field private final source:Landroid/widget/ImageView;

.field private sourceIcon:Landroid/graphics/drawable/Drawable;

.field private final time:Landroid/widget/TextView;

.field private final title:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 26
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 8

    .line 49
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 30
    const/4 v0, 0x5

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricLines:[Landroid/widget/TextView;

    .line 31
    const/4 v0, 0x3

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricRows:I

    .line 44
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->covered:Ljava/util/LinkedHashMap;

    .line 45
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirrors:Ljava/util/LinkedHashMap;

    .line 50
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setId(I)V

    .line 51
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x42000000    # 32.0f

    mul-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setElevation(F)V

    .line 52
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "layout"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "dock_card_media_play_panel"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 53
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v0, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 54
    const-string v0, "dock_card_media_type_expand"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->header:Landroid/view/View;

    .line 55
    const-string v0, "source_icon"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->source:Landroid/widget/ImageView;

    .line 56
    const-string v0, "media_info_layout"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mediaInfo:Landroid/view/View;

    .line 57
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mediaInfo:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mediaInfo:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mediaInfoVisibility:I

    .line 58
    const-string v0, "fresh_music_manage_button"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 59
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 60
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->header:Landroid/view/View;

    new-instance v3, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;

    invoke-direct {v3, p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    const-string v0, "dock_card_btn_collect"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 67
    const/4 v3, 0x4

    if-eqz v0, :cond_1

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 68
    :cond_1
    const-string v0, "tv_title"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->title:Landroid/widget/TextView;

    .line 69
    const-string v0, "tv_album"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->artist:Landroid/widget/TextView;

    .line 70
    const-string v0, "music_time"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->time:Landroid/widget/TextView;

    .line 71
    const-string v0, "music_duration"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->durationView:Landroid/widget/TextView;

    .line 72
    const-string v0, "dock_card_iv_album"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    .line 73
    const-string v0, "dock_card_btn_state"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/view/View;

    .line 74
    const-string v0, "dock_card_btn_previous"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->previous:Landroid/view/View;

    .line 75
    const-string v0, "dock_card_btn_next"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->next:Landroid/view/View;

    .line 76
    const-string v0, "dock_card_seek_media_progress"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    .line 77
    const-string v0, "progress_layout"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progressGroup:Landroid/view/View;

    .line 78
    const-string v0, "control_btn_group"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->controls:Landroid/view/View;

    .line 79
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    .line 80
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 81
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setImportantForAccessibility(I)V

    .line 82
    move v0, v1

    :goto_1
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricLines:[Landroid/widget/TextView;

    array-length v3, v3

    if-ge v0, v3, :cond_2

    .line 83
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 84
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 85
    const v4, -0x271f18

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 86
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 87
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 88
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 89
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricLines:[Landroid/widget/TextView;

    aput-object v3, v4, v0

    .line 82
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 92
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 93
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x33

    invoke-direct {v3, v1, v1, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, v0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    new-instance v3, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;

    invoke-direct {v3, p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V

    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyrics:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    .line 113
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-direct {v0, p1, p0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;-><init>(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    .line 114
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/view/View;

    invoke-direct {p0, p1, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->bind(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->previous:Landroid/view/View;

    invoke-direct {p0, p1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->bind(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->next:Landroid/view/View;

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->bind(Landroid/view/View;I)V

    .line 115
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    const/16 v0, 0x3e8

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 116
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$3;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 124
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;Ljava/lang/String;)Landroid/view/View;
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->original(Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)Landroid/widget/LinearLayout;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)[Landroid/widget/TextView;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricLines:[Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)Landroid/view/View;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mediaInfo:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mediaInfoVisibility:I

    return p0
.end method

.method static synthetic access$502(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;Z)Z
    .locals 0

    .line 25
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dragging:Z

    return p1
.end method

.method static synthetic access$600(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    return-wide v0
.end method

.method static synthetic access$700(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    return-object p0
.end method

.method static synthetic access$800()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 25
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method private bind(Landroid/view/View;I)V
    .locals 1

    .line 212
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$4;

    invoke-direct {v0, p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$4;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 215
    return-void
.end method

.method private static clock(J)Ljava/lang/String;
    .locals 3

    .line 307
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

.method public static hasSelection()Z
    .locals 1

    .line 262
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    .line 263
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static isSelected(Ljava/lang/String;)Z
    .locals 1

    .line 258
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    .line 259
    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->selected(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private lookup(Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 127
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

    .line 324
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$5;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$5;-><init>()V

    .line 337
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 338
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 339
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->output_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v5, -0x1

    const-wide/16 v7, -0x1

    const/4 v4, 0x0

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 340
    :cond_1
    :goto_0
    return-void
.end method

.method private original(Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 131
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 132
    :cond_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 133
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v2, p1, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 134
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 135
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 136
    if-ne v3, p0, :cond_1

    goto :goto_1

    .line 137
    :cond_1
    invoke-virtual {v3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 138
    if-eqz v3, :cond_2

    return-object v3

    .line 134
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 140
    :cond_3
    return-object v1
.end method

.method private updateContentBounds()Z
    .locals 13

    .line 176
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->controls:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progressGroup:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getHeight()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 177
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->controls:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 178
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progressGroup:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->controls:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v3, v0

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progressGroup:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 179
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progressGroup:Landroid/view/View;

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progressGroup:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v4

    sub-int v4, v2, v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 180
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getTop()I

    move-result v3

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->header:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v4

    add-int/2addr v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 181
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    invoke-virtual {v5}, Landroid/widget/ImageView;->getTop()I

    move-result v5

    sub-int v5, v3, v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setTranslationY(F)V

    .line 182
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    invoke-virtual {v4}, Landroid/widget/ImageView;->getHeight()I

    move-result v4

    add-int/2addr v3, v4

    add-int/2addr v3, v0

    .line 183
    sub-int/2addr v2, v0

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 184
    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mediaInfo:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getWidth()I

    move-result v6

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr v6, v0

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 185
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getWidth()I

    move-result v5

    sub-int/2addr v5, v0

    div-int/lit8 v5, v5, 0x2

    .line 186
    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mediaInfo:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v6

    sub-int v6, v2, v6

    div-int/lit8 v6, v6, 0x2

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/2addr v6, v3

    .line 187
    iget-object v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mediaInfo:Landroid/view/View;

    iget-object v8, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mediaInfo:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v8

    sub-int/2addr v6, v8

    int-to-float v6, v6

    invoke-virtual {v7, v6}, Landroid/view/View;->setTranslationY(F)V

    .line 188
    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v6

    if-eqz v6, :cond_1

    return v1

    .line 189
    :cond_1
    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->title:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getTextSize()F

    move-result v6

    int-to-float v7, v0

    const/high16 v8, 0x41500000    # 13.0f

    div-float/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 190
    int-to-float v7, v2

    const/high16 v8, 0x40a00000    # 5.0f

    mul-float/2addr v8, v6

    const v9, 0x3fb9999a    # 1.45f

    mul-float/2addr v8, v9

    cmpl-float v8, v7, v8

    if-ltz v8, :cond_2

    const/4 v8, 0x5

    goto :goto_0

    :cond_2
    const/4 v8, 0x3

    .line 191
    :goto_0
    int-to-float v10, v8

    mul-float/2addr v10, v9

    div-float/2addr v7, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    float-to-int v6, v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 192
    iget v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricRows:I

    if-eq v7, v8, :cond_3

    .line 193
    iput v8, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricRows:I

    .line 194
    iget-object v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyrics:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-virtual {v7, v8}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->resize(I)V

    .line 196
    :cond_3
    iget-object v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricLines:[Landroid/widget/TextView;

    array-length v8, v7

    move v9, v4

    :goto_1
    if-ge v9, v8, :cond_5

    aget-object v10, v7, v9

    .line 197
    invoke-virtual {v10}, Landroid/widget/TextView;->getTextSize()F

    move-result v11

    int-to-float v12, v6

    cmpl-float v11, v11, v12

    if-eqz v11, :cond_4

    invoke-virtual {v10, v4, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 196
    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 199
    :cond_5
    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 200
    iget v7, v6, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v7, v0, :cond_7

    iget v7, v6, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v7, v2, :cond_7

    iget v7, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-ne v7, v5, :cond_7

    iget v7, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-eq v7, v3, :cond_6

    goto :goto_2

    .line 208
    :cond_6
    return v1

    .line 201
    :cond_7
    :goto_2
    iput v0, v6, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 202
    iput v2, v6, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 203
    iput v5, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 204
    iput v3, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 205
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    return v4

    .line 176
    :cond_8
    :goto_3
    return v1
.end method


# virtual methods
.method public changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V
    .locals 9

    .line 269
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    .line 270
    :cond_0
    const-string v0, "dock_card_btn_collect"

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const-string v1, "dock_card_btn_none"

    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-static {v0, v1, v2, p1}, Lcom/hozonauto/multiwindow/fresh/MusicActions;->bind(Landroid/view/View;Landroid/view/View;Lcom/hozonauto/multiwindow/fresh/MusicPlayback;Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 271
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

    .line 272
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->artist:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 273
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/view/View;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playPause:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 274
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/view/View;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-boolean v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    if-eqz v2, :cond_2

    .line 275
    const-string v2, "dock_card_button_pause_selector"

    goto :goto_1

    :cond_2
    const-string v2, "dock_card_button_play_selector"

    :goto_1
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 274
    const-string v4, "drawable"

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 276
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->play:Landroid/view/View;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    if-eqz v1, :cond_3

    const-string v1, "\u6682\u505c"

    goto :goto_2

    :cond_3
    const-string v1, "\u64ad\u653e"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 277
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->previous:Landroid/view/View;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->previous:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 278
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->next:Landroid/view/View;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->next:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 279
    iget-wide v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->duration:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    .line 280
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progress:Landroid/widget/SeekBar;

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->seek:Z

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 281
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

    .line 282
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->time:Landroid/widget/TextView;

    iget-wide v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->position:J

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->clock(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->durationView:Landroid/widget/TextView;

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->duration:J

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->clock(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 284
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyrics:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    iget v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricRows:I

    invoke-virtual {v0, p1, v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->update(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;I)V

    .line 285
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artwork:Landroid/graphics/Bitmap;

    .line 286
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_4

    .line 287
    :cond_6
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->sourceIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->sourceIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 288
    :cond_7
    :goto_4
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->pendingDraw:Z

    .line 289
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->invalidate()V

    .line 290
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_submit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-boolean v4, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->connected:Z

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 291
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 294
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 295
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyrics:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result p1

    if-lez p1, :cond_0

    .line 296
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progressGroup:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 297
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyrics:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    iget v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricRows:I

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyricView:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v2

    sub-int v2, p1, v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->controls:Landroid/view/View;

    .line 298
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v3, p1

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->progressGroup:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    sub-int/2addr v3, p1

    .line 297
    invoke-virtual {v0, v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->observeDraw(III)V

    .line 300
    :cond_0
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->pendingDraw:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->isShown()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 301
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->pendingDraw:Z

    .line 302
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_draw:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v3, 0x1

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 304
    :cond_1
    return-void
.end method

.method public dispose()V
    .locals 3

    .line 311
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    .line 312
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    .line 313
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->release()V

    .line 314
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lyrics:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->close()V

    .line 315
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 316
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

    .line 317
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->covered:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 318
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirrors:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 319
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_3

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->refreshGrid()V

    .line 320
    :cond_3
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 321
    :cond_4
    return-void
.end method

.method public disposed()Z
    .locals 1

    .line 266
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    return v0
.end method

.method gridVisibility(Z)V
    .locals 3

    .line 250
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->gridOpen:Z

    if-ne v0, p1, :cond_0

    goto :goto_3

    .line 251
    :cond_0
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->gridOpen:Z

    .line 252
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

    .line 253
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-eqz p1, :cond_1

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    .line 254
    :cond_2
    if-eqz p1, :cond_3

    const/4 p1, 0x4

    goto :goto_2

    :cond_3
    const/4 p1, 0x0

    :goto_2
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setVisibility(I)V

    .line 255
    return-void

    .line 250
    :cond_4
    :goto_3
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 342
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method public onPreDraw()Z
    .locals 12

    .line 144
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    const/4 v1, 0x1

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->gridOpen:Z

    if-eqz v0, :cond_0

    goto/16 :goto_6

    .line 145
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

    .line 146
    :cond_2
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getWidth()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getHeight()I

    move-result v2

    add-int/2addr v0, v2

    .line 147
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

    .line 148
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    add-int/2addr v0, v4

    .line 149
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v4

    add-int/2addr v0, v4

    .line 150
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v0, v4

    .line 151
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr v0, v3

    .line 152
    goto :goto_1

    .line 153
    :cond_3
    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirroredGeometry:I

    if-eq v0, v2, :cond_6

    .line 154
    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirroredGeometry:I

    .line 155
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

    .line 156
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 158
    :try_start_0
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    new-array v6, v1, [Ljava/lang/Class;

    .line 159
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

    .line 160
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 163
    goto :goto_4

    .line 161
    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    .line 162
    :goto_3
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_submit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->contract_pending:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 164
    :goto_4
    goto :goto_2

    .line 165
    :cond_4
    const-string v0, "music_time"

    const-string v1, "music_duration"

    const-string v2, "tv_title"

    const-string v4, "tv_album"

    filled-new-array {v2, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 166
    move v1, v3

    :goto_5
    const/4 v2, 0x4

    if-ge v1, v2, :cond_6

    aget-object v2, v0, v1

    .line 167
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->original(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 168
    instance-of v5, v4, Landroid/widget/TextView;

    if-eqz v5, :cond_5

    instance-of v5, v2, Landroid/widget/TextView;

    if-eqz v5, :cond_5

    .line 169
    check-cast v2, Landroid/widget/TextView;

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getTextSize()F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 166
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 172
    :cond_6
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->updateContentBounds()Z

    move-result v0

    return v0

    .line 144
    :cond_7
    :goto_6
    return v1
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 348
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onVisibilityChanged(Landroid/view/View;I)V

    .line 349
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->gridOpen:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->isShown()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    .line 350
    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 344
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    .line 345
    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    .line 346
    :cond_0
    return-void
.end method

.method public select(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 7

    .line 218
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->disposed:Z

    if-eqz v0, :cond_0

    return-void

    .line 219
    :cond_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    .line 220
    if-eqz v0, :cond_1

    if-eq v0, p0, :cond_1

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    .line 221
    :cond_1
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->current:Ljava/lang/ref/WeakReference;

    .line 222
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->covered:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 223
    const-string v5, "dock_card_btn_hint"

    const-string v6, "dock_card_media_type_expand"

    const-string v1, "dock_card_iv_album"

    const-string v2, "media_info_layout"

    const-string v3, "progress_layout"

    const-string v4, "control_btn_group"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    .line 225
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x6

    if-ge v1, v2, :cond_3

    aget-object v2, v0, v1

    .line 226
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->original(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->lookup(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 227
    if-eqz v3, :cond_2

    if-eqz v2, :cond_2

    .line 228
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->covered:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Landroid/view/View;->getAlpha()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->mirrors:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    .line 225
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 233
    :cond_3
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 234
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->onPreDraw()Z

    .line 237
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

    .line 238
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->album:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->sourceIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 239
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->source:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->sourceIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 242
    goto :goto_1

    .line 240
    :catch_0
    move-exception v0

    .line 241
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->sourceIcon:Landroid/graphics/drawable/Drawable;

    .line 243
    :goto_1
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 244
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

    .line 245
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->playback:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->connect(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    .line 246
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->refreshGrid()V

    .line 247
    return-void
.end method

.method public selected(Ljava/lang/String;)Z
    .locals 1

    .line 265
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
