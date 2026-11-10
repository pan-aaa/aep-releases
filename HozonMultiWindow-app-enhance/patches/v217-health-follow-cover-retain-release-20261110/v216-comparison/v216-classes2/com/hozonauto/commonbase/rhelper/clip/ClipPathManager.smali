.class public Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;
.super Ljava/lang/Object;
.source "ClipPathManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager$ClipPathCreator;
    }
.end annotation


# instance fields
.field private createClipPath:Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager$ClipPathCreator;

.field protected final path:Landroid/graphics/Path;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;->path:Landroid/graphics/Path;

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;->createClipPath:Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager$ClipPathCreator;

    return-void
.end method


# virtual methods
.method public getClipPath()Landroid/graphics/Path;
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;->path:Landroid/graphics/Path;

    return-object v0
.end method

.method public setClipPathCreator(Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager$ClipPathCreator;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;->createClipPath:Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager$ClipPathCreator;

    return-void
.end method

.method public setupClipLayout(II)V
    .registers 4

    .line 19
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 21
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;->createClipPath:Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager$ClipPathCreator;

    if-eqz v0, :cond_e

    .line 22
    invoke-interface {v0, p1, p2}, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager$ClipPathCreator;->createClipPath(II)Landroid/graphics/Path;

    move-result-object p1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    if-eqz p1, :cond_16

    .line 25
    iget-object p2, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;->path:Landroid/graphics/Path;

    invoke-virtual {p2, p1}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    :cond_16
    return-void
.end method
