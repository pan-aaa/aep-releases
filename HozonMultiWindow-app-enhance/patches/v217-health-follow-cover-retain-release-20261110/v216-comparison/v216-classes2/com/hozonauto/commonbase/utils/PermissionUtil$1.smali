.class final Lcom/hozonauto/commonbase/utils/PermissionUtil$1;
.super Lme/jessyan/rxerrorhandler/handler/ErrorHandleSubscriber;
.source "PermissionUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/utils/PermissionUtil;->requestPermission(Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;Lcom/tbruyelle/rxpermissions2/RxPermissions;Lme/jessyan/rxerrorhandler/core/RxErrorHandler;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lme/jessyan/rxerrorhandler/handler/ErrorHandleSubscriber<",
        "Ljava/util/List<",
        "Lcom/tbruyelle/rxpermissions2/Permission;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic val$requestPermission:Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;


# direct methods
.method constructor <init>(Lme/jessyan/rxerrorhandler/core/RxErrorHandler;Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;)V
    .registers 3

    .line 75
    iput-object p2, p0, Lcom/hozonauto/commonbase/utils/PermissionUtil$1;->val$requestPermission:Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;

    invoke-direct {p0, p1}, Lme/jessyan/rxerrorhandler/handler/ErrorHandleSubscriber;-><init>(Lme/jessyan/rxerrorhandler/core/RxErrorHandler;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2
    .param p1    # Ljava/lang/Object;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param

    .line 75
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/utils/PermissionUtil$1;->onNext(Ljava/util/List;)V

    return-void
.end method

.method public onNext(Ljava/util/List;)V
    .registers 6
    .param p1    # Ljava/util/List;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tbruyelle/rxpermissions2/Permission;",
            ">;)V"
        }
    .end annotation

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 79
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 80
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tbruyelle/rxpermissions2/Permission;

    .line 81
    iget-boolean v3, v2, Lcom/tbruyelle/rxpermissions2/Permission;->granted:Z

    if-nez v3, :cond_e

    .line 82
    iget-boolean v3, v2, Lcom/tbruyelle/rxpermissions2/Permission;->shouldShowRequestPermissionRationale:Z

    if-eqz v3, :cond_28

    .line 83
    iget-object v2, v2, Lcom/tbruyelle/rxpermissions2/Permission;->name:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 85
    :cond_28
    iget-object v2, v2, Lcom/tbruyelle/rxpermissions2/Permission;->name:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 89
    :cond_2e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    const-string v2, "Permission"

    if-lez p1, :cond_40

    const-string p1, "Request permissions failure"

    .line 90
    invoke-static {v2, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    iget-object p1, p0, Lcom/hozonauto/commonbase/utils/PermissionUtil$1;->val$requestPermission:Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;

    invoke-interface {p1, v0}, Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;->onRequestPermissionFailure(Ljava/util/List;)V

    .line 94
    :cond_40
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_50

    const-string p1, "Request permissions failure with ask never again"

    .line 95
    invoke-static {v2, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    iget-object p1, p0, Lcom/hozonauto/commonbase/utils/PermissionUtil$1;->val$requestPermission:Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;

    invoke-interface {p1, v1}, Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;->onRequestPermissionFailureWithAskNeverAgain(Ljava/util/List;)V

    .line 99
    :cond_50
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_66

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_66

    const-string p1, "Request permissions success"

    .line 100
    invoke-static {v2, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    iget-object p1, p0, Lcom/hozonauto/commonbase/utils/PermissionUtil$1;->val$requestPermission:Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;->onRequestPermissionSuccess()V

    :cond_66
    return-void
.end method
