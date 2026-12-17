.class final Lcom/hozonauto/multiwindow/fresh/MusicActions;
.super Ljava/lang/Object;
.source "MusicActions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;
    }
.end annotation


# instance fields
.field collect:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

.field final modes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;",
            ">;"
        }
    .end annotation
.end field

.field final session:Landroid/media/session/MediaSession$Token;

.field final track:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/media/session/MediaController;Ljava/lang/String;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions;->modes:Ljava/util/ArrayList;

    .line 34
    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions;->track:Ljava/lang/String;

    .line 35
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions;->session:Landroid/media/session/MediaSession$Token;

    .line 36
    return-void
.end method

.method static available(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;Landroid/media/MediaMetadata;)Lcom/hozonauto/multiwindow/fresh/MusicActions;
    .locals 8

    .line 39
    const-string v0, "\n"

    const/4 v1, 0x0

    if-eqz p1, :cond_a

    if-nez p2, :cond_0

    goto/16 :goto_6

    .line 41
    :cond_0
    :try_start_0
    const-string v2, "android.media.metadata.TITLE"

    invoke-virtual {p2, v2}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 42
    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto/16 :goto_5

    .line 43
    :cond_1
    new-instance v3, Lcom/hozonauto/multiwindow/fresh/MusicActions;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "android.media.metadata.MEDIA_ID"

    invoke-virtual {p2, v5}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "android.media.metadata.ARTIST"

    .line 44
    invoke-virtual {p2, v2}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicActions;-><init>(Landroid/media/session/MediaController;Ljava/lang/String;)V

    .line 45
    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v4

    const-wide/16 v6, 0x80

    and-long/2addr v4, v6

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    const/4 v2, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Landroid/media/session/MediaController;->getRatingType()I

    move-result p0

    if-ne p0, v4, :cond_4

    .line 46
    const-string p0, "android.media.metadata.USER_RATING"

    invoke-virtual {p2, p0}, Landroid/media/MediaMetadata;->getRating(Ljava/lang/String;)Landroid/media/Rating;

    move-result-object p0

    .line 47
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/media/Rating;->getRatingStyle()I

    move-result p2

    if-ne p2, v4, :cond_4

    .line 48
    new-instance p2, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    invoke-virtual {p0}, Landroid/media/Rating;->hasHeart()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "\u53d6\u6d88\u6536\u85cf"

    goto :goto_0

    :cond_2
    const-string v0, "\u6536\u85cf"

    :goto_0
    const-string v5, ""

    invoke-virtual {p0}, Landroid/media/Rating;->hasHeart()Z

    move-result p0

    if-nez p0, :cond_3

    move p0, v4

    goto :goto_1

    :cond_3
    move p0, v2

    :goto_1
    invoke-direct {p2, v0, v5, p0}, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    iput-object p2, v3, Lcom/hozonauto/multiwindow/fresh/MusicActions;->collect:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    .line 51
    :cond_4
    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/session/PlaybackState$CustomAction;

    .line 52
    invoke-virtual {p1}, Landroid/media/session/PlaybackState$CustomAction;->getName()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 53
    const-string v0, "\u6536\u85cf|\u53d6\u6d88\u6536\u85cf|\u559c\u6b22|\u53d6\u6d88\u559c\u6b22|\u6536\u85cf\u6b4c\u66f2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 54
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    invoke-virtual {p1}, Landroid/media/session/PlaybackState$CustomAction;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v5, "\u53d6\u6d88"

    invoke-virtual {p2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    move v5, v4

    goto :goto_3

    :cond_5
    move v5, v2

    :goto_3
    invoke-direct {v0, p2, p1, v5}, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    iput-object v0, v3, Lcom/hozonauto/multiwindow/fresh/MusicActions;->collect:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    goto :goto_4

    .line 55
    :cond_6
    const-string v0, "\u5355\u66f2\u5faa\u73af|\u5217\u8868\u5faa\u73af|\u968f\u673a\u64ad\u653e|\u987a\u5e8f\u64ad\u653e|\u5207\u6362\u64ad\u653e\u6a21\u5f0f|\u64ad\u653e\u6a21\u5f0f|\u5faa\u73af|\u968f\u673a|\u5173\u95ed\u968f\u673a|\u5173\u95ed\u5faa\u73af"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 56
    iget-object v0, v3, Lcom/hozonauto/multiwindow/fresh/MusicActions;->modes:Ljava/util/ArrayList;

    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    invoke-virtual {p1}, Landroid/media/session/PlaybackState$CustomAction;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v5, p2, p1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 58
    :cond_7
    :goto_4
    goto :goto_2

    .line 59
    :cond_8
    return-object v3

    .line 42
    :cond_9
    :goto_5
    return-object v1

    .line 60
    :catch_0
    move-exception p0

    return-object v1

    .line 39
    :cond_a
    :goto_6
    return-object v1
.end method

.method static bind(Landroid/view/View;Landroid/view/View;Lcom/hozonauto/multiwindow/fresh/MusicPlayback;Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V
    .locals 9

    .line 70
    iget-object p3, p3, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->actions:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    .line 71
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_0

    iget-object v2, p3, Lcom/hozonauto/multiwindow/fresh/MusicActions;->collect:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    if-eqz v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 72
    :goto_0
    if-eqz p3, :cond_1

    iget-object v3, p3, Lcom/hozonauto/multiwindow/fresh/MusicActions;->modes:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    move v3, v0

    goto :goto_1

    :cond_1
    move v3, v1

    .line 73
    :goto_1
    const/4 v4, 0x4

    const/4 v5, 0x0

    if-eqz p0, :cond_5

    .line 74
    if-eqz v2, :cond_2

    move v6, v1

    goto :goto_2

    :cond_2
    move v6, v4

    :goto_2
    invoke-virtual {p0, v6}, Landroid/view/View;->setVisibility(I)V

    .line 75
    if-nez v2, :cond_3

    move-object v6, v5

    goto :goto_3

    :cond_3
    new-instance v6, Lcom/hozonauto/multiwindow/fresh/MusicActions$1;

    invoke-direct {v6, p2, p3}, Lcom/hozonauto/multiwindow/fresh/MusicActions$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;Lcom/hozonauto/multiwindow/fresh/MusicActions;)V

    :goto_3
    invoke-virtual {p0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    if-eqz v2, :cond_5

    .line 79
    iget-object v2, p3, Lcom/hozonauto/multiwindow/fresh/MusicActions;->collect:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->label:Ljava/lang/String;

    invoke-virtual {p0, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 80
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v6, p3, Lcom/hozonauto/multiwindow/fresh/MusicActions;->collect:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    iget-boolean v6, v6, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->heart:Z

    if-eqz v6, :cond_4

    const-string v6, "dock_card_button_uncollect"

    goto :goto_4

    .line 81
    :cond_4
    const-string v6, "dock_card_button_collect"

    :goto_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 80
    const-string v8, "drawable"

    invoke-virtual {v2, v6, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 82
    if-eqz v2, :cond_5

    invoke-virtual {p0, v2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 85
    :cond_5
    instance-of p0, p1, Landroid/widget/TextView;

    if-nez p0, :cond_6

    return-void

    .line 86
    :cond_6
    check-cast p1, Landroid/widget/TextView;

    .line 87
    if-eqz v3, :cond_7

    move v4, v1

    :cond_7
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 88
    if-nez v3, :cond_8

    move-object p0, v5

    goto :goto_5

    :cond_8
    new-instance p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;

    invoke-direct {p0, p3, p2}, Lcom/hozonauto/multiwindow/fresh/MusicActions$2;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicActions;Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)V

    :goto_5
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    if-nez v3, :cond_9

    return-void

    .line 105
    :cond_9
    iget-object p0, p3, Lcom/hozonauto/multiwindow/fresh/MusicActions;->modes:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-le p0, v0, :cond_a

    const-string p0, "\u64ad\u653e\u6a21\u5f0f"

    goto :goto_6

    :cond_a
    iget-object p0, p3, Lcom/hozonauto/multiwindow/fresh/MusicActions;->modes:Ljava/util/ArrayList;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->label:Ljava/lang/String;

    .line 106
    :goto_6
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 107
    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 108
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 109
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    div-int/lit8 p2, p2, 0x3

    const/16 p3, 0x10

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 110
    const p2, -0xcb6401

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 111
    const-string p2, "\u968f\u673a"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_b

    :goto_7
    goto :goto_8

    :cond_b
    const-string p2, "\u5355\u66f2"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_c

    goto :goto_7

    :cond_c
    const-string p2, "\u5faa\u73af"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_7

    :cond_d
    const-string p2, "\u6a21\u5f0f"

    :goto_8
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 112
    return-void
.end method


# virtual methods
.method supports(Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)Z
    .locals 3

    .line 64
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions;->collect:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    invoke-virtual {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->same(Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicActions;->modes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->same(Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    .line 66
    :cond_2
    const/4 p1, 0x0

    return p1
.end method
