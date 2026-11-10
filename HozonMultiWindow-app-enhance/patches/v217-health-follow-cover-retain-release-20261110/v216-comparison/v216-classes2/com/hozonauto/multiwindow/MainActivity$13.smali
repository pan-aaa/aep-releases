.class Lcom/hozonauto/multiwindow/MainActivity$13;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/MainActivity;->checkAndRequestPermission()V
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

    .line 1109
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$13;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRequestPermissionFailure(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1117
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v0

    const-string v1, "key_app_permission_status"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->putBoolean(Ljava/lang/String;Z)V

    .line 1118
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MultiMainActivity"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onRequestPermissionFailureWithAskNeverAgain(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1123
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v0

    const-string v1, "key_app_permission_status"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->putBoolean(Ljava/lang/String;Z)V

    .line 1124
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MultiMainActivity"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onRequestPermissionSuccess()V
    .registers 4

    .line 1112
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v0

    const-string v1, "key_app_permission_status"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method
