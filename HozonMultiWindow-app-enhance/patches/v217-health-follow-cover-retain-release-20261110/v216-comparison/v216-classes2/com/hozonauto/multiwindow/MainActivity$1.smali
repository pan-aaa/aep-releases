.class Lcom/hozonauto/multiwindow/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;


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

    .line 248
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$1;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageChanged(I)V
    .registers 4

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPageChanged,position="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_1b

    const-string v0, "\u591a\u5a92\u4f53"

    goto :goto_29

    :cond_1b
    const/4 v0, 0x1

    if-ne p1, v0, :cond_21

    const-string v0, "\u8d5b\u9053\u6a21\u5f0f"

    goto :goto_29

    :cond_21
    const/4 v0, 0x2

    if-ne p1, v0, :cond_27

    const-string v0, "\u7f57\u76d8"

    goto :goto_29

    :cond_27
    const-string v0, ""

    .line 260
    :goto_29
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 261
    invoke-static {}, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->getInstance()Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->exchangeAPPCard(Ljava/lang/String;)V

    .line 263
    :cond_36
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$1;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/MainActivity;->access$200(Lcom/hozonauto/multiwindow/MainActivity;)Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->updateCurrentPage(I)V

    return-void
.end method
