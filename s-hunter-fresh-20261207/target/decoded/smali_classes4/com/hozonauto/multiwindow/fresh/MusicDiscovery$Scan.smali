.class public final Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;
.super Ljava/lang/Object;
.source "MusicDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Scan"
.end annotation


# instance fields
.field public final candidates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;",
            ">;"
        }
    .end annotation
.end field

.field public final channelsDenied:I

.field public final channelsFailed:I

.field public final channelsSucceeded:I

.field public final truncated:Z


# direct methods
.method constructor <init>(Ljava/util/List;IIIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;",
            ">;IIIZ)V"
        }
    .end annotation

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    .line 67
    iput p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsSucceeded:I

    .line 68
    iput p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsDenied:I

    .line 69
    iput p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsFailed:I

    .line 70
    iput-boolean p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->truncated:Z

    .line 71
    return-void
.end method
