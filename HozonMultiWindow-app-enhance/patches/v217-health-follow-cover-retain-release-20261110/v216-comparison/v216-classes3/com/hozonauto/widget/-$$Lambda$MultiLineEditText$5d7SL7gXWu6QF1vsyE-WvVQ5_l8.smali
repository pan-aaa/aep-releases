.class public final synthetic Lcom/hozonauto/widget/-$$Lambda$MultiLineEditText$5d7SL7gXWu6QF1vsyE-WvVQ5_l8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/MultiLineEditText;

.field private final synthetic f$1:I

.field private final synthetic f$2:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/MultiLineEditText;ILandroid/widget/ImageView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/-$$Lambda$MultiLineEditText$5d7SL7gXWu6QF1vsyE-WvVQ5_l8;->f$0:Lcom/hozonauto/widget/MultiLineEditText;

    iput p2, p0, Lcom/hozonauto/widget/-$$Lambda$MultiLineEditText$5d7SL7gXWu6QF1vsyE-WvVQ5_l8;->f$1:I

    iput-object p3, p0, Lcom/hozonauto/widget/-$$Lambda$MultiLineEditText$5d7SL7gXWu6QF1vsyE-WvVQ5_l8;->f$2:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/hozonauto/widget/-$$Lambda$MultiLineEditText$5d7SL7gXWu6QF1vsyE-WvVQ5_l8;->f$0:Lcom/hozonauto/widget/MultiLineEditText;

    iget v1, p0, Lcom/hozonauto/widget/-$$Lambda$MultiLineEditText$5d7SL7gXWu6QF1vsyE-WvVQ5_l8;->f$1:I

    iget-object v2, p0, Lcom/hozonauto/widget/-$$Lambda$MultiLineEditText$5d7SL7gXWu6QF1vsyE-WvVQ5_l8;->f$2:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, p1}, Lcom/hozonauto/widget/MultiLineEditText;->lambda$addIcons$0$MultiLineEditText(ILandroid/widget/ImageView;Landroid/view/View;)V

    return-void
.end method
