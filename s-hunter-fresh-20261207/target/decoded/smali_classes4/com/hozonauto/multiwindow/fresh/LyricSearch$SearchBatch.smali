.class final Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;
.super Ljava/lang/Object;
.source "LyricSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/LyricSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SearchBatch"
.end annotation


# instance fields
.field badResponse:Z

.field final candidates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;",
            ">;"
        }
    .end annotation
.end field

.field final rejections:[I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1017
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1018
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    .line 1019
    const/4 v0, 0x6

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->rejections:[I

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/fresh/LyricSearch$1;)V
    .locals 0

    .line 1017
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;-><init>()V

    return-void
.end method
