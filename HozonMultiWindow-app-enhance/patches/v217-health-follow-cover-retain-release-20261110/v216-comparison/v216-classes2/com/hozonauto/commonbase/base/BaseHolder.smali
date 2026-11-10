.class public abstract Lcom/hozonauto/commonbase/base/BaseHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "BaseHolder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/base/BaseHolder$OnItemChildClickListener;,
        Lcom/hozonauto/commonbase/base/BaseHolder$OnViewClickListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "Landroid/view/View$OnClickListener;"
    }
.end annotation


# instance fields
.field protected mOnViewClickListener:Lcom/hozonauto/commonbase/base/BaseHolder$OnViewClickListener;

.field private onItemChildClickListener:Lcom/hozonauto/commonbase/base/BaseHolder$OnItemChildClickListener;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    .line 35
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 22
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lcom/hozonauto/commonbase/base/BaseHolder;->mOnViewClickListener:Lcom/hozonauto/commonbase/base/BaseHolder$OnViewClickListener;

    .line 37
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 60
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v0, v1, :cond_18

    .line 61
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseHolder;->mOnViewClickListener:Lcom/hozonauto/commonbase/base/BaseHolder$OnViewClickListener;

    if-eqz v0, :cond_23

    .line 62
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/hozonauto/commonbase/base/BaseHolder$OnViewClickListener;->onViewClick(Landroid/view/View;I)V

    goto :goto_23

    .line 65
    :cond_18
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseHolder;->onItemChildClickListener:Lcom/hozonauto/commonbase/base/BaseHolder$OnItemChildClickListener;

    if-eqz v0, :cond_23

    .line 66
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/hozonauto/commonbase/base/BaseHolder$OnItemChildClickListener;->onChildClick(Landroid/view/View;I)V

    :cond_23
    :goto_23
    return-void
.end method

.method public abstract setData(Ljava/lang/Object;I)V
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation
.end method

.method public setOnItemChildClickListener(Lcom/hozonauto/commonbase/base/BaseHolder$OnItemChildClickListener;)V
    .registers 2

    .line 100
    iput-object p1, p0, Lcom/hozonauto/commonbase/base/BaseHolder;->onItemChildClickListener:Lcom/hozonauto/commonbase/base/BaseHolder$OnItemChildClickListener;

    return-void
.end method

.method public setOnItemClickListener(Lcom/hozonauto/commonbase/base/BaseHolder$OnViewClickListener;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lcom/hozonauto/commonbase/base/BaseHolder;->mOnViewClickListener:Lcom/hozonauto/commonbase/base/BaseHolder$OnViewClickListener;

    return-void
.end method

.method public abstract setWidget(Ljava/lang/Object;I)V
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;I)V"
        }
    .end annotation
.end method
