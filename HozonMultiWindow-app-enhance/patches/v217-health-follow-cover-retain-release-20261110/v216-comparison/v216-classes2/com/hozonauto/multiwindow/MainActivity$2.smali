.class Lcom/hozonauto/multiwindow/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$ICardScrollChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/MainActivity;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/MainActivity;)V
    .registers 2

    .line 335
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$2;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageChanged(I)V
    .registers 7

    .line 338
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$2;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_c

    move v1, v3

    goto :goto_d

    :cond_c
    move v1, v4

    :goto_d
    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/MainActivity;->access$400(Lcom/hozonauto/multiwindow/MainActivity;Z)V

    .line 339
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-eq v1, v2, :cond_1c

    move v1, v3

    goto :goto_1d

    :cond_1c
    move v1, v4

    :goto_1d
    if-nez p1, :cond_20

    goto :goto_21

    :cond_20
    move v3, v4

    :goto_21
    invoke-virtual {v0, v1, v3}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateSRCardExpandStatus(ZZ)V

    return-void
.end method
