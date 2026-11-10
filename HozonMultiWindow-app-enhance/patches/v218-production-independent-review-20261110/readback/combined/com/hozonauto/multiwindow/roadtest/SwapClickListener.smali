.class public Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private mBtn:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static iconOf(Z)I
    .registers 2

    if-eqz p0, :cond_6

    const v0, 0x7f0700bd

    return v0

    :cond_6
    const v0, 0x7f0700b9

    return v0
.end method


# virtual methods
.method public attachBtn(Landroid/widget/ImageView;)V
    .registers 2

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;->mBtn:Landroid/widget/ImageView;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 6

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssSaveNnpIcon(Landroid/content/Context;Z)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;->mBtn:Landroid/widget/ImageView;

    if-eqz v1, :cond_18

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;->iconOf(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_18
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssRefreshAdasIcons()V

    const-string v1, "RoadTest"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "nnp icon toggle -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;->mBtn:Landroid/widget/ImageView;

    if-eqz v1, :cond_48

    invoke-virtual {v1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v0, :cond_3e

    const-string v2, "NNP \u6682\u505c\u6001\u4e5f\u51fa\u8272\u5e26\uff08\u6a59\uff09"

    goto :goto_40

    :cond_3e
    const-string v2, "\u4ec5 NNP \u6fc0\u6d3b\u6001\u51fa\u8272\u5e26\uff08\u84dd\uff09"

    :goto_40
    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :cond_48
    return-void
.end method
