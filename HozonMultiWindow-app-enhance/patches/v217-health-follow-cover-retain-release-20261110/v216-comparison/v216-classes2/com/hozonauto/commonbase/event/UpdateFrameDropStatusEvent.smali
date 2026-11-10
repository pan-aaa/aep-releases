.class public Lcom/hozonauto/commonbase/event/UpdateFrameDropStatusEvent;
.super Ljava/lang/Object;
.source "UpdateFrameDropStatusEvent.java"


# instance fields
.field public isHideAvmOrApa:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/event/UpdateFrameDropStatusEvent;->isHideAvmOrApa:Z

    return-void
.end method
