.class Lcom/hozonauto/commonbase/base/BaseActivity$4;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/base/BaseActivity;->registorUIChangeLiveDataCallBack()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/lifecycle/Observer<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/base/BaseActivity;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/base/BaseActivity;)V
    .registers 2

    .line 137
    iput-object p1, p0, Lcom/hozonauto/commonbase/base/BaseActivity$4;->this$0:Lcom/hozonauto/commonbase/base/BaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onChanged(Ljava/lang/Object;)V
    .registers 2
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 137
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/base/BaseActivity$4;->onChanged(Ljava/lang/Void;)V

    return-void
.end method

.method public onChanged(Ljava/lang/Void;)V
    .registers 2
    .param p1    # Ljava/lang/Void;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 140
    iget-object p1, p0, Lcom/hozonauto/commonbase/base/BaseActivity$4;->this$0:Lcom/hozonauto/commonbase/base/BaseActivity;

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/base/BaseActivity;->hideLoadMore()V

    return-void
.end method
