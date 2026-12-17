.class final Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;
.super Ljava/lang/Object;
.source "LyricSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/LyricSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CacheEntry"
.end annotation


# instance fields
.field final bytes:I

.field final expiresAt:J

.field final lyric:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;JI)V
    .locals 0

    .line 991
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 992
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;->lyric:Ljava/lang/String;

    .line 993
    iput-wide p2, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;->expiresAt:J

    .line 994
    iput p4, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;->bytes:I

    .line 995
    return-void
.end method
