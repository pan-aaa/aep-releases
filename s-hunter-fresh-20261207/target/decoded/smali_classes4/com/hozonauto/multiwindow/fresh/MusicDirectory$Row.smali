.class final Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;
.super Ljava/lang/Object;
.source "MusicDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Row"
.end annotation


# instance fields
.field final current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

.field final member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->member:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;->current:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    return-void
.end method
