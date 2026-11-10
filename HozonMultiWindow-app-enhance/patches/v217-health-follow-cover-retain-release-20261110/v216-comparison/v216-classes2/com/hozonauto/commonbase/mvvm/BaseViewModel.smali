.class public Lcom/hozonauto/commonbase/mvvm/BaseViewModel;
.super Landroidx/lifecycle/AndroidViewModel;
.source "BaseViewModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/mvvm/BaseViewModel$ParameterField;,
        Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<M:",
        "Lcom/hozonauto/commonbase/mvvm/BaseModel;",
        ">",
        "Landroidx/lifecycle/AndroidViewModel;"
    }
.end annotation


# instance fields
.field private mBaseLiveData:Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/commonbase/mvvm/BaseViewModel<",
            "TM;>.UIChange",
            "LiveData;"
        }
    .end annotation
.end field

.field protected mModel:Lcom/hozonauto/commonbase/mvvm/BaseModel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TM;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .registers 3
    .param p1    # Landroid/app/Application;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;-><init>(Landroid/app/Application;Lcom/hozonauto/commonbase/mvvm/BaseModel;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Application;Lcom/hozonauto/commonbase/mvvm/BaseModel;)V
    .registers 3
    .param p1    # Landroid/app/Application;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Application;",
            "TM;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1}, Landroidx/lifecycle/AndroidViewModel;-><init>(Landroid/app/Application;)V

    .line 29
    iput-object p2, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->mModel:Lcom/hozonauto/commonbase/mvvm/BaseModel;

    return-void
.end method


# virtual methods
.method public getBaseLiveData()Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hozonauto/commonbase/mvvm/BaseViewModel<",
            "TM;>.UIChange",
            "LiveData;"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->mBaseLiveData:Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;

    if-nez v0, :cond_b

    .line 34
    new-instance v0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;

    invoke-direct {v0, p0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;-><init>(Lcom/hozonauto/commonbase/mvvm/BaseViewModel;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->mBaseLiveData:Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;

    .line 36
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->mBaseLiveData:Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;

    return-object v0
.end method

.method protected onCleared()V
    .registers 2

    .line 103
    invoke-super {p0}, Landroidx/lifecycle/ViewModel;->onCleared()V

    .line 104
    iget-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->mModel:Lcom/hozonauto/commonbase/mvvm/BaseModel;

    if-nez v0, :cond_8

    return-void

    .line 105
    :cond_8
    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseModel;->onCleared()V

    const/4 v0, 0x0

    throw v0
.end method
