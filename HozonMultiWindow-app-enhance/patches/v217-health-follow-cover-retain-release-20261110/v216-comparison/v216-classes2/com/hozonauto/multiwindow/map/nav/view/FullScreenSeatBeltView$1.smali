.class Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$1;
.super Ljava/lang/Object;
.source "FullScreenSeatBeltView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->onCreateView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)V
    .registers 2

    .line 61
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 64
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp41()Z

    move-result p1

    if-eqz p1, :cond_d

    .line 65
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->clickIgnoreBtn()V

    :cond_d
    return-void
.end method
