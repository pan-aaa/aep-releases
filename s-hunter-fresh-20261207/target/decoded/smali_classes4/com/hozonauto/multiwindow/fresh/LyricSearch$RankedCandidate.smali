.class final Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;
.super Ljava/lang/Object;
.source "LyricSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/LyricSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RankedCandidate"
.end annotation


# instance fields
.field final album:Ljava/lang/String;

.field final artist:Ljava/lang/String;

.field final durationDifferenceMs:J

.field final durationMs:J

.field final id:J

.field final payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

.field final score:I

.field final title:Ljava/lang/String;

.field url:Ljava/lang/String;


# direct methods
.method constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JIJLcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;)V
    .locals 0

    .line 1035
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1036
    iput-wide p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->id:J

    .line 1037
    iput-object p3, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->title:Ljava/lang/String;

    .line 1038
    iput-object p4, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->artist:Ljava/lang/String;

    .line 1039
    iput-object p5, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->album:Ljava/lang/String;

    .line 1040
    iput-wide p6, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->durationMs:J

    .line 1041
    iput p8, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->score:I

    .line 1042
    iput-wide p9, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->durationDifferenceMs:J

    .line 1043
    iput-object p11, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    .line 1044
    return-void
.end method
