.class public Lcom/hozonauto/multiwindow/roadtest/AdasToggleClickListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final mBtn:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/AdasToggleClickListener;->mBtn:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssSaveState(Landroid/content/Context;Z)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/AdasToggleClickListener;->mBtn:Landroid/widget/ImageView;

    if-eqz v1, :cond_1d

    if-eqz v0, :cond_17

    const v2, 0x7f070564

    goto :goto_1a

    :cond_17
    const v2, 0x7f070565

    :goto_1a
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1d
    const-string v1, "type_acc"

    const-string v2, "acc_off"

    invoke-static {v1, v2, v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssRefreshAdasIcons()V

    const-string v1, "RoadTest"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "adas toggle btn: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
