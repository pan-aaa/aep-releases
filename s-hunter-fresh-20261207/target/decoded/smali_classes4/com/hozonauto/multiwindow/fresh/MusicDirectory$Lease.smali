.class final Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;
.super Ljava/lang/Object;
.source "MusicDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Lease"
.end annotation


# instance fields
.field final generation:J

.field volatile valid:Z


# direct methods
.method constructor <init>(J)V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    .line 50
    iput-wide p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    return-void
.end method
