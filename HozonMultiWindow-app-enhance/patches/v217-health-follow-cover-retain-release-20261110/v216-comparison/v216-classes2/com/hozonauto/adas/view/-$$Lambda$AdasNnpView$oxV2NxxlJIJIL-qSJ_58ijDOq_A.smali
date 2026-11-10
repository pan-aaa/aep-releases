.class public final synthetic Lcom/hozonauto/adas/view/-$$Lambda$AdasNnpView$oxV2NxxlJIJIL-qSJ_58ijDOq_A;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/adas/view/AdasNnpView;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/adas/view/AdasNnpView;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/adas/view/-$$Lambda$AdasNnpView$oxV2NxxlJIJIL-qSJ_58ijDOq_A;->f$0:Lcom/hozonauto/adas/view/AdasNnpView;

    iput p2, p0, Lcom/hozonauto/adas/view/-$$Lambda$AdasNnpView$oxV2NxxlJIJIL-qSJ_58ijDOq_A;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/adas/view/-$$Lambda$AdasNnpView$oxV2NxxlJIJIL-qSJ_58ijDOq_A;->f$0:Lcom/hozonauto/adas/view/AdasNnpView;

    iget v1, p0, Lcom/hozonauto/adas/view/-$$Lambda$AdasNnpView$oxV2NxxlJIJIL-qSJ_58ijDOq_A;->f$1:I

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/view/AdasNnpView;->lambda$updateAdasFault$0$AdasNnpView(I)V

    return-void
.end method
