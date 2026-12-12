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
.field public final artist:Ljava/lang/String;

.field public artwork:Landroid/graphics/Bitmap;

.field public final connected:Z

.field public final duration:J

.field public final next:Z

.field public final playPause:Z

.field public final playing:Z

.field public final position:J

.field public final previous:Z

.field public final seek:Z

.field public final state:Ljava/lang/String;

.field public final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZZZZJJ)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->state:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artist:Ljava/lang/String;

    .line 23
    iput-boolean p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->connected:Z

    iput-boolean p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    iput-boolean p6, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playPause:Z

    .line 24
    iput-boolean p7, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->previous:Z

    iput-boolean p8, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->next:Z

    iput-boolean p9, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->seek:Z

    .line 25
    iput-wide p10, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->position:J

    iput-wide p12, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->duration:J

    .line 26
    return-void
.end method
