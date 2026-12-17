.class final Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;
.super Ljava/lang/Object;
.source "LyricSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/LyricSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LyricChoice"
.end annotation


# instance fields
.field final candidate:Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

.field final payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

.field final source:I


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;I)V
    .locals 0

    .line 1062
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1063
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->candidate:Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    .line 1064
    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    .line 1065
    iput p3, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->source:I

    .line 1066
    return-void
.end method
