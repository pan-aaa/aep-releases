.class interface abstract Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;
.super Ljava/lang/Object;
.source "HzTabAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzTabAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "OnItemClickListener"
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
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onItemClick(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "holder",
            "animType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;I)V"
        }
    .end annotation
.end method
