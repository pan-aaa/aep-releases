.class final Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;
.super Ljava/lang/Object;
.source "LyricSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/LyricSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LyricPayload"
.end annotation


# instance fields
.field final synchronizedLyrics:Z

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 1051
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1052
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->text:Ljava/lang/String;

    .line 1053
    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->synchronizedLyrics:Z

    .line 1054
    return-void
.end method
