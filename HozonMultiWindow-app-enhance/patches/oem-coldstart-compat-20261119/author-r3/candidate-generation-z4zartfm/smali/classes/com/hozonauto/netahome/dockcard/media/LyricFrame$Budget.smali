.class final Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;
.super Ljava/lang/Object;
.source "LyricFrame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/LyricFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Budget"
.end annotation


# instance fields
.field at:J

.field emitted:I

.field suppressed:J


# direct methods
.method constructor <init>()V
    .registers 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->at:J

    return-void
.end method
