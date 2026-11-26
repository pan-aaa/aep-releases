.class final Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;
.super Ljava/lang/Object;
.source "NavLogStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/collection/NavLogStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StateData"
.end annotation


# instance fields
.field final generation:J

.field final props:Ljava/util/Properties;


# direct methods
.method constructor <init>(Ljava/util/Properties;J)V
    .registers 4

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;->props:Ljava/util/Properties;

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;->generation:J

    return-void
.end method
