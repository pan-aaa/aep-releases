.class public abstract Lcom/hozonauto/widget/tablayout/HzTabAdapter;
.super Ljava/lang/Object;
.source "HzTabAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;,
        Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;,
        Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;,
        Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<VH:",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
        "THTP;THTI;>;HTP:",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;",
        "HTI:",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/view/View$OnClickListener;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field protected mHolders:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "TVH;>;"
        }
    .end annotation
.end field

.field protected mLastHolder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
            "THTP;THTI;>;"
        }
    .end annotation
.end field

.field protected mOnItemClickListener:Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener<",
            "TVH;THTP;THTI;>;"
        }
    .end annotation
.end field

.field private mPreClickChangeListener:Lcom/hozonauto/widget/tablayout/HzPreClickChangeListener;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    const-class v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mHolders:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method protected abstract getItemCount()I
.end method

.method protected abstract getItemViewType(I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation
.end method

.method public getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TVH;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mHolders:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    return-object p1
.end method

.method public instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TVH;"
        }
    .end annotation

    .line 48
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getItemViewType(I)I

    move-result v0

    .line 49
    invoke-virtual {p0, v0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->onCreateViewHolder(II)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v0

    .line 50
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mHolders:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 51
    invoke-virtual {p0, v0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->onBindViewHolder(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V

    return-object v0
.end method

.method protected onBindViewHolder(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V
    .registers 5
    .param p1    # Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "holder",
            "position"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;I)V"
        }
    .end annotation

    .line 62
    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 63
    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    iget-boolean v0, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->isEnabled:Z

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->setEnabled(Z)V

    .line 64
    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->contentDescription:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 65
    iput p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mOnItemClickListener:Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;

    if-eqz v0, :cond_5f

    .line 75
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5f

    .line 76
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    const/4 v0, 0x1

    .line 77
    iput-boolean v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isUserClick:Z

    .line 78
    invoke-virtual {p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_1a

    return-void

    .line 81
    :cond_1a
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mPreClickChangeListener:Lcom/hozonauto/widget/tablayout/HzPreClickChangeListener;

    if-eqz v1, :cond_29

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-boolean v3, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isUserClick:Z

    invoke-interface {v1, v2, v3}, Lcom/hozonauto/widget/tablayout/HzPreClickChangeListener;->onPreClick(IZ)Z

    move-result v1

    if-nez v1, :cond_29

    return-void

    .line 86
    :cond_29
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mLastHolder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    if-eqz v1, :cond_4c

    iget v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-ne v1, v2, :cond_4c

    .line 87
    sget-object v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "repeat click position:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 91
    :cond_4c
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mLastHolder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    if-eqz v1, :cond_54

    const/4 v2, 0x0

    .line 92
    invoke-static {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->access$000(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;Z)V

    .line 94
    :cond_54
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mLastHolder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    .line 95
    invoke-static {p1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->access$000(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;Z)V

    .line 96
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mOnItemClickListener:Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;

    const/4 v1, -0x1

    invoke-interface {v0, p1, v1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;->onItemClick(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V

    :cond_5f
    return-void
.end method

.method protected abstract onCreateViewHolder(II)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "viewType",
            "position"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)TVH;"
        }
    .end annotation
.end method

.method public selectedChange(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mLastHolder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    .line 122
    invoke-static {v0, v1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->access$000(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;Z)V

    .line 124
    :cond_8
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mLastHolder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    if-eqz p1, :cond_14

    const/4 v0, 0x1

    .line 126
    invoke-static {p1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->access$000(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;Z)V

    :cond_14
    return-void
.end method

.method public setCurrentPosition(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    const/4 v0, -0x1

    .line 102
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->setCurrentPosition(II)V

    return-void
.end method

.method public setCurrentPosition(II)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "position",
            "animType"
        }
    .end annotation

    .line 106
    invoke-virtual {p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getItemCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 107
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p1

    .line 108
    iput-boolean v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isUserClick:Z

    .line 109
    invoke-virtual {p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isEnabled()Z

    move-result v2

    if-nez v2, :cond_1c

    return-void

    .line 112
    :cond_1c
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mLastHolder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    if-eqz v2, :cond_23

    .line 113
    invoke-static {v2, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->access$000(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;Z)V

    .line 115
    :cond_23
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mOnItemClickListener:Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;

    invoke-interface {v0, p1, p2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;->onItemClick(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V

    .line 116
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mLastHolder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    .line 117
    invoke-static {p1, v1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->access$000(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;Z)V

    return-void
.end method

.method public setOnItemClickListener(Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onItemClickListener"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener<",
            "TVH;THTP;THTI;>;)V"
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mOnItemClickListener:Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;

    return-void
.end method

.method public setPreClickChangeListener(Lcom/hozonauto/widget/tablayout/HzPreClickChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mPreClickChangeListener"
        }
    .end annotation

    .line 236
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mPreClickChangeListener:Lcom/hozonauto/widget/tablayout/HzPreClickChangeListener;

    return-void
.end method
