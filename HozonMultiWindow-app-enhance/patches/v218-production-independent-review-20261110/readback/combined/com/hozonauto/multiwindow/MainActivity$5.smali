.class Lcom/hozonauto/multiwindow/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/hozonauto/sr/util/SrEnvDebugUtil$OnReceiveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/MainActivity;->initSrEnvDebugUtil()V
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

    .line 678
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$5;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Z)V
    .registers 4

    .line 681
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$5;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$500(Lcom/hozonauto/multiwindow/MainActivity;)Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    move-result-object p1

    if-nez p1, :cond_1c

    .line 682
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$5;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    const v0, 0x7f0903ae

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/MainActivity;->access$502(Lcom/hozonauto/multiwindow/MainActivity;Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    .line 684
    :cond_1c
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$5;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$500(Lcom/hozonauto/multiwindow/MainActivity;)Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogEnable()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->onTimeAction(ZZ)V

    return-void
.end method
