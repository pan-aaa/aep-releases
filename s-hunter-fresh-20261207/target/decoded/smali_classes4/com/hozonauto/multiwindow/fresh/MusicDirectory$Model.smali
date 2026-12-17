.class final Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;
.super Ljava/lang/Object;
.source "MusicDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Model"
.end annotation


# instance fields
.field added:Z

.field final members:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;",
            ">;"
        }
    .end annotation
.end field

.field message:Ljava/lang/String;

.field scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

.field uncertain:Z

.field writable:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    .line 86
    const-string v0, ""

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    .line 87
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$1;)V
    .locals 0

    .line 83
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;-><init>()V

    return-void
.end method
