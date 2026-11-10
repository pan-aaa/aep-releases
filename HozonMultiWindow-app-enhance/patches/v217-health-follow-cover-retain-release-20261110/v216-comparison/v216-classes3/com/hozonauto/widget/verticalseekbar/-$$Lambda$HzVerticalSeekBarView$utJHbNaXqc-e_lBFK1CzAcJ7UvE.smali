.class public final synthetic Lcom/hozonauto/widget/verticalseekbar/-$$Lambda$HzVerticalSeekBarView$utJHbNaXqc-e_lBFK1CzAcJ7UvE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/-$$Lambda$HzVerticalSeekBarView$utJHbNaXqc-e_lBFK1CzAcJ7UvE;->f$0:Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;

    iput p2, p0, Lcom/hozonauto/widget/verticalseekbar/-$$Lambda$HzVerticalSeekBarView$utJHbNaXqc-e_lBFK1CzAcJ7UvE;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/-$$Lambda$HzVerticalSeekBarView$utJHbNaXqc-e_lBFK1CzAcJ7UvE;->f$0:Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;

    iget v1, p0, Lcom/hozonauto/widget/verticalseekbar/-$$Lambda$HzVerticalSeekBarView$utJHbNaXqc-e_lBFK1CzAcJ7UvE;->f$1:I

    invoke-virtual {v0, v1}, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->lambda$setProgress$0$HzVerticalSeekBarView(I)V

    return-void
.end method
