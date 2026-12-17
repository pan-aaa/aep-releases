.class final Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;
.super Ljava/lang/Object;
.source "LyricSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/LyricSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HttpResponse"
.end annotation


# instance fields
.field final body:Ljava/lang/String;

.field final cancelled:Z

.field final failureKind:I

.field final status:I


# direct methods
.method constructor <init>(ILjava/lang/String;IZ)V
    .locals 0

    .line 1004
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1005
    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->status:I

    .line 1006
    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->body:Ljava/lang/String;

    .line 1007
    iput p3, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failureKind:I

    .line 1008
    iput-boolean p4, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->cancelled:Z

    .line 1009
    return-void
.end method

.method static body(ILjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;
    .locals 2

    .line 1012
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1, v1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;-><init>(ILjava/lang/String;IZ)V

    return-object v0
.end method

.method static cancelled()Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;
    .locals 4

    .line 1014
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v3, v2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;-><init>(ILjava/lang/String;IZ)V

    return-object v0
.end method

.method static failure(II)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;
    .locals 3

    .line 1013
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, p1, v2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;-><init>(ILjava/lang/String;IZ)V

    return-object v0
.end method

.method static status(I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;
    .locals 3

    .line 1011
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2, v2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;-><init>(ILjava/lang/String;IZ)V

    return-object v0
.end method
