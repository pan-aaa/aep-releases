.class final Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;
.super Ljava/lang/Object;
.source "LyricDocument.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Row"
.end annotation


# instance fields
.field final ms:J

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(JLjava/lang/String;)V
    .registers 4

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;->ms:J

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;->text:Ljava/lang/String;

    return-void
.end method
