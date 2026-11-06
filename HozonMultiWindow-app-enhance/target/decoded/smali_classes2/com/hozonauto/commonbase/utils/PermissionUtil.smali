.class public Lcom/hozonauto/commonbase/utils/PermissionUtil;
.super Ljava/lang/Object;
.source "PermissionUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;
    }
.end annotation


# direct methods
.method public static varargs requestPermission(Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;Lcom/tbruyelle/rxpermissions2/RxPermissions;Lme/jessyan/rxerrorhandler/core/RxErrorHandler;[Ljava/lang/String;)V
    .locals 6

    if-eqz p3, :cond_4

    .line 58
    array-length v0, p3

    if-nez v0, :cond_0

    goto :goto_1

    .line 62
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 63
    array-length v1, p3

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p3, v3

    .line 64
    invoke-virtual {p1, v4}, Lcom/tbruyelle/rxpermissions2/RxPermissions;->isGranted(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 65
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 69
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 70
    invoke-interface {p0}, Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;->onRequestPermissionSuccess()V

    goto :goto_1

    :cond_3
    new-array v1, v2, [Ljava/lang/String;

    .line 73
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/tbruyelle/rxpermissions2/RxPermissions;->requestEach([Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    array-length p3, p3

    .line 74
    invoke-virtual {p1, p3}, Lio/reactivex/Observable;->buffer(I)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p3, Lcom/hozonauto/commonbase/utils/PermissionUtil$1;

    invoke-direct {p3, p2, p0}, Lcom/hozonauto/commonbase/utils/PermissionUtil$1;-><init>(Lme/jessyan/rxerrorhandler/core/RxErrorHandler;Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;)V

    .line 75
    invoke-virtual {p1, p3}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    :cond_4
    :goto_1
    return-void
.end method
