.class Lcom/hozonauto/commonbase/base/BaseActivity$5;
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
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/base/BaseActivity;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/base/BaseActivity;)V
    .registers 2

    .line 144
    iput-object p1, p0, Lcom/hozonauto/commonbase/base/BaseActivity$5;->this$0:Lcom/hozonauto/commonbase/base/BaseActivity;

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

    .line 144
    check-cast p1, Ljava/util/Map;

    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/base/BaseActivity$5;->onChanged(Ljava/util/Map;)V

    return-void
.end method

.method public onChanged(Ljava/util/Map;)V
    .registers 4
    .param p1    # Ljava/util/Map;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 147
    sget-object v0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$ParameterField;->CLASS:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    .line 148
    sget-object v1, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$ParameterField;->BUNDLE:Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 149
    iget-object v1, p0, Lcom/hozonauto/commonbase/base/BaseActivity$5;->this$0:Lcom/hozonauto/commonbase/base/BaseActivity;

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/commonbase/base/BaseActivity;->startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V

    return-void
.end method
