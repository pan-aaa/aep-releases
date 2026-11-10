.class public Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;
.super Ljava/lang/Object;
.source "CardSizeChangeBean.java"


# instance fields
.field public isSrBig:Z

.field public isStart:Z


# direct methods
.method public constructor <init>(ZZ)V
    .registers 3

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;->isStart:Z

    .line 9
    iput-boolean p2, p0, Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;->isSrBig:Z

    return-void
.end method
