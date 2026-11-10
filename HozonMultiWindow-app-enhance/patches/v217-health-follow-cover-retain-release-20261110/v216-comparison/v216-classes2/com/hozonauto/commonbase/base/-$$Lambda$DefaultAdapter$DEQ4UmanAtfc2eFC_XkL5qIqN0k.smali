.class public final synthetic Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$DEQ4UmanAtfc2eFC_XkL5qIqN0k;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/hozonauto/commonbase/base/BaseHolder$OnViewClickListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/base/DefaultAdapter;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/base/DefaultAdapter;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$DEQ4UmanAtfc2eFC_XkL5qIqN0k;->f$0:Lcom/hozonauto/commonbase/base/DefaultAdapter;

    iput p2, p0, Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$DEQ4UmanAtfc2eFC_XkL5qIqN0k;->f$1:I

    return-void
.end method


# virtual methods
.method public final onViewClick(Landroid/view/View;I)V
    .registers 5

    iget-object v0, p0, Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$DEQ4UmanAtfc2eFC_XkL5qIqN0k;->f$0:Lcom/hozonauto/commonbase/base/DefaultAdapter;

    iget v1, p0, Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$DEQ4UmanAtfc2eFC_XkL5qIqN0k;->f$1:I

    invoke-virtual {v0, v1, p1, p2}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->lambda$onCreateViewHolder$0$DefaultAdapter(ILandroid/view/View;I)V

    return-void
.end method
