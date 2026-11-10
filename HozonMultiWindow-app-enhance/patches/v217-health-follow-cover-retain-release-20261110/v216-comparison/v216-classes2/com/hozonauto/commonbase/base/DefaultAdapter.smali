.class public abstract Lcom/hozonauto/commonbase/base/DefaultAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "DefaultAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/base/DefaultAdapter$OnItemChildClickListener;,
        Lcom/hozonauto/commonbase/base/DefaultAdapter$OnRecyclerViewItemClickListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/hozonauto/commonbase/base/BaseHolder<",
        "TT;TV;>;>;"
    }
.end annotation


# instance fields
.field protected itemChildClickListener:Lcom/hozonauto/commonbase/base/DefaultAdapter$OnItemChildClickListener;

.field protected mInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field protected mOnItemClickListener:Lcom/hozonauto/commonbase/base/DefaultAdapter$OnRecyclerViewItemClickListener;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mOnItemClickListener:Lcom/hozonauto/commonbase/base/DefaultAdapter$OnRecyclerViewItemClickListener;

    .line 31
    iput-object p1, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public abstract getHolder(Landroid/view/View;I)Lcom/hozonauto/commonbase/base/BaseHolder;
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "I)",
            "Lcom/hozonauto/commonbase/base/BaseHolder<",
            "TT;TV;>;"
        }
    .end annotation
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    goto :goto_a

    :cond_6
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    :goto_a
    return-object p1
.end method

.method public getItemCount()I
    .registers 2

    .line 123
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public abstract getLayoutId(I)I
.end method

.method public synthetic lambda$onCreateViewHolder$0$DefaultAdapter(ILandroid/view/View;I)V
    .registers 6

    .line 79
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mOnItemClickListener:Lcom/hozonauto/commonbase/base/DefaultAdapter$OnRecyclerViewItemClickListener;

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_39

    .line 80
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_20

    .line 82
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mOnItemClickListener:Lcom/hozonauto/commonbase/base/DefaultAdapter$OnRecyclerViewItemClickListener;

    iget-object v1, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, p2, p1, v1, p3}, Lcom/hozonauto/commonbase/base/DefaultAdapter$OnRecyclerViewItemClickListener;->onItemClick(Landroid/view/View;ILjava/lang/Object;I)V

    goto :goto_39

    .line 84
    :cond_20
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr p3, v0

    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/2addr p3, v0

    .line 85
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mOnItemClickListener:Lcom/hozonauto/commonbase/base/DefaultAdapter$OnRecyclerViewItemClickListener;

    iget-object v1, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, p2, p1, v1, p3}, Lcom/hozonauto/commonbase/base/DefaultAdapter$OnRecyclerViewItemClickListener;->onItemClick(Landroid/view/View;ILjava/lang/Object;I)V

    :cond_39
    :goto_39
    return-void
.end method

.method public synthetic lambda$onCreateViewHolder$1$DefaultAdapter(Landroid/view/View;I)V
    .registers 5

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onItemChildClickListener defaultAdapter"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->itemChildClickListener:Lcom/hozonauto/commonbase/base/DefaultAdapter$OnItemChildClickListener;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;)V

    .line 93
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->itemChildClickListener:Lcom/hozonauto/commonbase/base/DefaultAdapter$OnItemChildClickListener;

    if-eqz v0, :cond_1d

    .line 94
    invoke-interface {v0, p1, p2}, Lcom/hozonauto/commonbase/base/DefaultAdapter$OnItemChildClickListener;->onItemChildClick(Landroid/view/View;I)V

    :cond_1d
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 24
    check-cast p1, Lcom/hozonauto/commonbase/base/BaseHolder;

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->onBindViewHolder(Lcom/hozonauto/commonbase/base/BaseHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/hozonauto/commonbase/base/BaseHolder;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hozonauto/commonbase/base/BaseHolder<",
            "TT;TV;>;I)V"
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    if-eqz v0, :cond_18

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    .line 109
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr p2, v0

    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/2addr p2, v0

    .line 111
    :cond_18
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    if-eqz v0, :cond_2d

    .line 112
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_29

    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_2a

    :cond_29
    const/4 v0, 0x0

    :goto_2a
    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/base/BaseHolder;->setData(Ljava/lang/Object;I)V

    :cond_2d
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 24
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/hozonauto/commonbase/base/BaseHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/hozonauto/commonbase/base/BaseHolder;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I)",
            "Lcom/hozonauto/commonbase/base/BaseHolder<",
            "TT;TV;>;"
        }
    .end annotation

    .line 75
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {p0, p2}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->getLayoutId(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 76
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->getHolder(Landroid/view/View;I)Lcom/hozonauto/commonbase/base/BaseHolder;

    move-result-object p1

    .line 78
    new-instance v0, Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$DEQ4UmanAtfc2eFC_XkL5qIqN0k;

    invoke-direct {v0, p0, p2}, Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$DEQ4UmanAtfc2eFC_XkL5qIqN0k;-><init>(Lcom/hozonauto/commonbase/base/DefaultAdapter;I)V

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/base/BaseHolder;->setOnItemClickListener(Lcom/hozonauto/commonbase/base/BaseHolder$OnViewClickListener;)V

    .line 91
    new-instance p2, Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$Rv6iVHBp-N34-DMaVjJD-a9CivU;

    invoke-direct {p2, p0}, Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$Rv6iVHBp-N34-DMaVjJD-a9CivU;-><init>(Lcom/hozonauto/commonbase/base/DefaultAdapter;)V

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/base/BaseHolder;->setOnItemChildClickListener(Lcom/hozonauto/commonbase/base/BaseHolder$OnItemChildClickListener;)V

    return-object p1
.end method
