.class public abstract Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;
.super Ljava/lang/Object;
.source "FrameSeqDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder$RenderListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R::",
        "Ljava/lang/Object;",
        "W::",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final RECT_EMPTY:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->RECT_EMPTY:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public abstract addRenderListener(Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder$RenderListener;)V
.end method

.method public abstract getBounds()Landroid/graphics/Rect;
.end method

.method public abstract getSampleSize()I
.end method

.method public abstract isRunning()Z
.end method

.method public abstract removeRenderListener(Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder$RenderListener;)V
.end method

.method public abstract reset()V
.end method

.method public abstract setDesiredSize(II)Z
.end method

.method public abstract start()V
.end method

.method public abstract stop()V
.end method

.method public abstract stopIfNeeded()V
.end method
