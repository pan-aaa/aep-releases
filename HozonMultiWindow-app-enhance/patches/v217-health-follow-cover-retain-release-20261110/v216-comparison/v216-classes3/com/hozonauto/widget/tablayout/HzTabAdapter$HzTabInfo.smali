.class public abstract Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;
.super Ljava/lang/Object;
.source "HzTabAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzTabAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "HzTabInfo"
.end annotation


# instance fields
.field public contentDescription:Ljava/lang/String;

.field public isEnabled:Z

.field public visibility:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 208
    iput-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->isEnabled:Z

    const/4 v0, 0x0

    .line 212
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->visibility:I

    return-void
.end method
