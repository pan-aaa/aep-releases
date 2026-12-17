.class final Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;
.super Ljava/lang/Object;
.source "LyricSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/LyricSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Outcome"
.end annotation


# instance fields
.field final lyric:Ljava/lang/String;

.field final retryable:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;->lyric:Ljava/lang/String;

    .line 128
    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;->retryable:Z

    .line 129
    return-void
.end method
