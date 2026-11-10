.class public abstract Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
.super Ljava/lang/Object;
.source "HzTabAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzTabAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "HzViewHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<HTP:",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;",
        "HTI:",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "THTI;"
        }
    .end annotation
.end field

.field public hzTabParams:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "THTP;"
        }
    .end annotation
.end field

.field private isEnabled:Z

.field public isUserClick:Z

.field public itemView:Landroid/view/View;

.field mPosition:I


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "itemView",
            "hzTabParams",
            "hzTabInfo"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "THTP;THTI;)V"
        }
    .end annotation

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 150
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    const/4 v0, 0x1

    .line 155
    iput-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isEnabled:Z

    if-eqz p1, :cond_12

    .line 161
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    .line 162
    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabParams:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;

    .line 163
    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    return-void

    .line 159
    :cond_12
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "itemView may not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;Z)V
    .registers 2

    .line 146
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->selectedChange(Z)V

    return-void
.end method

.method private selectedChange(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selected"
        }
    .end annotation

    .line 170
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    .line 171
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->onSelectedChange(Z)V

    return-void
.end method


# virtual methods
.method public isEnabled()Z
    .registers 2

    .line 190
    iget-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isEnabled:Z

    return v0
.end method

.method abstract onEnabledChange(Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation
.end method

.method abstract onFontScaleChanged()V
.end method

.method abstract onSelectedChange(Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selected"
        }
    .end annotation
.end method

.method public setEnabled(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 194
    iput-boolean p1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isEnabled:Z

    .line 195
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->onEnabledChange(Z)V

    .line 196
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method abstract themeChanged()V
.end method
