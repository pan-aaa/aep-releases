.class final Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;
.super Ljava/lang/Object;
.source "MusicLyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MutableEntry"
.end annotation


# instance fields
.field interlude:Z

.field final text:Ljava/lang/StringBuilder;

.field final timeMs:J


# direct methods
.method constructor <init>(J)V
    .locals 1

    .line 489
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 487
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->text:Ljava/lang/StringBuilder;

    .line 489
    iput-wide p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->timeMs:J

    return-void
.end method
