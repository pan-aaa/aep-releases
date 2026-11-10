.class public Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final mBtn:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;->mBtn:Landroid/widget/ImageView;

    return-void
.end method

.method public static iconOfMode(I)I
    .registers 3

    const/4 v0, 0x4

    rem-int v0, p0, v0

    if-eqz v0, :cond_12

    const/4 v1, 0x1

    if-eq v0, v1, :cond_16

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1a

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1e

    const v0, 0x7f0700b9

    return v0

    :cond_12
    const v0, 0x7f0700b9

    return v0

    :cond_16
    const v0, 0x7f070566

    return v0

    :cond_1a
    const v0, 0x7f070569

    return v0

    :cond_1e
    const v0, 0x7f07056e

    return v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssNextNamingMode(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;->mBtn:Landroid/widget/ImageView;

    if-eqz v1, :cond_14

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;->iconOfMode(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_14
    const-string v1, "RoadTest"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "naming btn clicked -> mode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;->mBtn:Landroid/widget/ImageView;

    if-eqz v1, :cond_42

    invoke-virtual {v1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssModeName(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :cond_42
    return-void
.end method
