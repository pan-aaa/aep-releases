.class public final synthetic Lcom/hozonauto/widget/-$$Lambda$CheckBox$kjwjCAdz1vZo5ZD4OLpkq2rc8no;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/CheckBox;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/CheckBox;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/-$$Lambda$CheckBox$kjwjCAdz1vZo5ZD4OLpkq2rc8no;->f$0:Lcom/hozonauto/widget/CheckBox;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/hozonauto/widget/-$$Lambda$CheckBox$kjwjCAdz1vZo5ZD4OLpkq2rc8no;->f$0:Lcom/hozonauto/widget/CheckBox;

    invoke-virtual {v0}, Lcom/hozonauto/widget/CheckBox;->lambda$animActionCancel$1$CheckBox()V

    return-void
.end method
