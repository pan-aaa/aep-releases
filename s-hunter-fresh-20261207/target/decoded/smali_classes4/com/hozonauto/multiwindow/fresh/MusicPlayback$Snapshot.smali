.class public final Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;
.super Ljava/lang/Object;
.source "MusicPlayback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicPlayback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field actions:Lcom/hozonauto/multiwindow/fresh/MusicActions;

.field public album:Ljava/lang/String;

.field public final artist:Ljava/lang/String;

.field public artwork:Landroid/graphics/Bitmap;

.field public final connected:Z

.field public final duration:J

.field public lyrics:Ljava/lang/String;

.field public mediaId:Ljava/lang/String;

.field public final next:Z

.field public oemSource:I

.field public final playPause:Z

.field public final playing:Z

.field public final position:J

.field public final previous:Z

.field qishui:Z

.field qishuiTrack:Ljava/lang/String;

.field public final seek:Z

.field public final state:Ljava/lang/String;

.field public final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZZZZJJ)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const-string v0, ""

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->album:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->lyrics:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->mediaId:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->qishuiTrack:Ljava/lang/String;

    .line 18
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->oemSource:I

    .line 27
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->state:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artist:Ljava/lang/String;

    .line 28
    iput-boolean p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->connected:Z

    iput-boolean p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    iput-boolean p6, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playPause:Z

    .line 29
    iput-boolean p7, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->previous:Z

    iput-boolean p8, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->next:Z

    iput-boolean p9, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->seek:Z

    .line 30
    iput-wide p10, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->position:J

    iput-wide p12, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->duration:J

    .line 31
    return-void
.end method
