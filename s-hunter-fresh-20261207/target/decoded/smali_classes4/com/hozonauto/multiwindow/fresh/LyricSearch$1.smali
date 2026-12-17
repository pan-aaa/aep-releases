.class Lcom/hozonauto/multiwindow/fresh/LyricSearch$1;
.super Ljava/lang/Object;
.source "LyricSearch.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/LyricSearch;->sortCandidates(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 798
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;)I
    .locals 7

    .line 800
    iget v0, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->score:I

    iget v1, p2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->score:I

    if-eq v0, v1, :cond_0

    iget p2, p2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->score:I

    iget p1, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->score:I

    sub-int/2addr p2, p1

    return p2

    .line 801
    :cond_0
    iget-wide v0, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->durationDifferenceMs:J

    iget-wide v2, p2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->durationDifferenceMs:J

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eqz v0, :cond_2

    .line 802
    iget-wide v3, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->durationDifferenceMs:J

    iget-wide p1, p2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->durationDifferenceMs:J

    cmp-long p1, v3, p1

    if-gez p1, :cond_1

    move v1, v2

    :cond_1
    return v1

    .line 803
    :cond_2
    iget-wide v3, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->id:J

    iget-wide v5, p2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->id:J

    cmp-long v0, v3, v5

    if-gez v0, :cond_3

    move v1, v2

    goto :goto_0

    :cond_3
    iget-wide v2, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->id:J

    iget-wide p1, p2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->id:J

    cmp-long p1, v2, p1

    if-nez p1, :cond_4

    const/4 v1, 0x0

    :cond_4
    :goto_0
    return v1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 798
    check-cast p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    check-cast p2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$1;->compare(Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;)I

    move-result p1

    return p1
.end method
