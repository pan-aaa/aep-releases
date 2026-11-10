.class public abstract Lcom/hozonauto/commonbase/utils/NeOnClickListener;
.super Ljava/lang/Object;
.source "NeOnClickListener.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private lastTime:J

.field private mClickTime:J


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 14
    iput-wide v0, p0, Lcom/hozonauto/commonbase/utils/NeOnClickListener;->mClickTime:J

    const-wide/16 v0, 0x0

    .line 16
    iput-wide v0, p0, Lcom/hozonauto/commonbase/utils/NeOnClickListener;->lastTime:J

    const-wide/16 v0, 0x3e8

    .line 19
    iput-wide v0, p0, Lcom/hozonauto/commonbase/utils/NeOnClickListener;->mClickTime:J

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 39
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/utils/NeOnClickListener;->onDoubleClick()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 42
    :cond_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/commonbase/utils/NeOnClickListener;->lastTime:J

    .line 43
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/utils/NeOnClickListener;->singleClick(Landroid/view/View;)V

    return-void
.end method

.method public onDoubleClick()Z
    .registers 6

    .line 52
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/commonbase/utils/NeOnClickListener;->lastTime:J

    sub-long/2addr v0, v2

    .line 53
    iget-wide v2, p0, Lcom/hozonauto/commonbase/utils/NeOnClickListener;->mClickTime:J

    cmp-long v2, v0, v2

    if-gtz v2, :cond_f

    const/4 v2, 0x1

    goto :goto_10

    :cond_f
    const/4 v2, 0x0

    .line 54
    :goto_10
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "singleClick-----------: flag:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ",time="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ",lastTime="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/hozonauto/commonbase/utils/NeOnClickListener;->lastTime:J

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TAG"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method public abstract singleClick(Landroid/view/View;)V
.end method
