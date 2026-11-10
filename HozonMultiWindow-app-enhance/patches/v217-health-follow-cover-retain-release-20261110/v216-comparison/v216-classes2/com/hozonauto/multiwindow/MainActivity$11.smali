.class Lcom/hozonauto/multiwindow/MainActivity$11;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/MainActivity;->initRightFaultView()V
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

    .line 972
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public rearSeatBeltClick()V
    .registers 3

    .line 986
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rearSeatBeltClick showIgnore:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1000(Lcom/hozonauto/multiwindow/MainActivity;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiMainActivity"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 987
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/MainActivity;->access$1000(Lcom/hozonauto/multiwindow/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 988
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->clickIgnoreBtn()V

    :cond_2b
    return-void
.end method

.method public sizeChanged(Z)V
    .registers 4

    .line 975
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$802(Lcom/hozonauto/multiwindow/MainActivity;Z)Z

    .line 976
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sizeChanged isBigSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiMainActivity"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x8

    if-nez p1, :cond_29

    .line 978
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$900(Lcom/hozonauto/multiwindow/MainActivity;)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_3b

    .line 980
    :cond_29
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$900(Lcom/hozonauto/multiwindow/MainActivity;)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1000(Lcom/hozonauto/multiwindow/MainActivity;)Z

    move-result v1

    if-eqz v1, :cond_38

    const/4 v0, 0x0

    :cond_38
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_3b
    return-void
.end method
