.class final Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;
.super Ljava/lang/Object;
.source "MusicLyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field final interlude:Z

.field final text:Ljava/lang/String;

.field final timeMs:J


# direct methods
.method constructor <init>(JLjava/lang/String;Z)V
    .locals 0

    .line 496
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 497
    iput-wide p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;->timeMs:J

    .line 498
    iput-object p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;->text:Ljava/lang/String;

    .line 499
    iput-boolean p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;->interlude:Z

    .line 500
    return-void
.end method
