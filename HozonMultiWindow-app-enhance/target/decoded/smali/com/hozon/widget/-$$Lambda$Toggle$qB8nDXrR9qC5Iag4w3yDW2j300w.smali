.class public final synthetic Lcom/hozon/widget/-$$Lambda$Toggle$qB8nDXrR9qC5Iag4w3yDW2j300w;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozon/widget/Toggle;


# direct methods
.method public synthetic constructor <init>(Lcom/hozon/widget/Toggle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozon/widget/-$$Lambda$Toggle$qB8nDXrR9qC5Iag4w3yDW2j300w;->f$0:Lcom/hozon/widget/Toggle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/hozon/widget/-$$Lambda$Toggle$qB8nDXrR9qC5Iag4w3yDW2j300w;->f$0:Lcom/hozon/widget/Toggle;

    invoke-virtual {v0}, Lcom/hozon/widget/Toggle;->lambda$onSizeChanged$0$Toggle()V

    return-void
.end method
