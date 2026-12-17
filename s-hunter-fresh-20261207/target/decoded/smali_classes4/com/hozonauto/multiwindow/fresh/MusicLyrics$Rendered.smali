.class public final Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;
.super Ljava/lang/Object;
.source "MusicLyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Rendered"
.end annotation


# instance fields
.field public final interlude:Z

.field public final result:I

.field public final rows:I

.field public final text:Ljava/lang/CharSequence;

.field public final visible:Z


# direct methods
.method constructor <init>(Ljava/lang/CharSequence;ZZII)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->text:Ljava/lang/CharSequence;

    .line 39
    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->visible:Z

    .line 40
    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->interlude:Z

    .line 41
    iput p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->rows:I

    .line 42
    iput p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->result:I

    .line 43
    return-void
.end method
