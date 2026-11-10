.class public Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;
.super Ljava/lang/Object;
.source "LccBandClickListener.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private mBtn:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;->mBtn:Landroid/widget/ImageView;

    return-void
.end method

.method public static iconOf(Z)I
    .registers 1

    if-eqz p0, :cond_6

    const p0, 0x7f07056c

    return p0

    :cond_6
    const p0, 0x7f07056d

    return p0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssSaveLccBand(Landroid/content/Context;Z)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;->mBtn:Landroid/widget/ImageView;

    if-eqz v1, :cond_1b

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;->iconOf(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1b
    const-string v1, "RoadTest"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "lcc band -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
