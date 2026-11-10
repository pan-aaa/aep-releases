.class public final synthetic Lcom/hozonauto/libs/carmanager/-$$Lambda$CarServiceHelper$1FZBlIuQWnWpAL6lyC3ma-3he14;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:I

.field private final synthetic f$1:I

.field private final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(III)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/hozonauto/libs/carmanager/-$$Lambda$CarServiceHelper$1FZBlIuQWnWpAL6lyC3ma-3he14;->f$0:I

    iput p2, p0, Lcom/hozonauto/libs/carmanager/-$$Lambda$CarServiceHelper$1FZBlIuQWnWpAL6lyC3ma-3he14;->f$1:I

    iput p3, p0, Lcom/hozonauto/libs/carmanager/-$$Lambda$CarServiceHelper$1FZBlIuQWnWpAL6lyC3ma-3he14;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/hozonauto/libs/carmanager/-$$Lambda$CarServiceHelper$1FZBlIuQWnWpAL6lyC3ma-3he14;->f$0:I

    iget v1, p0, Lcom/hozonauto/libs/carmanager/-$$Lambda$CarServiceHelper$1FZBlIuQWnWpAL6lyC3ma-3he14;->f$1:I

    iget v2, p0, Lcom/hozonauto/libs/carmanager/-$$Lambda$CarServiceHelper$1FZBlIuQWnWpAL6lyC3ma-3he14;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->lambda$setCarHalType$0(III)V

    return-void
.end method
