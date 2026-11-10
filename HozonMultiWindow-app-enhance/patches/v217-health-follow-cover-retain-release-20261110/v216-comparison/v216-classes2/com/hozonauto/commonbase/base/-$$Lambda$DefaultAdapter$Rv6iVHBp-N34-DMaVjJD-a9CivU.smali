.class public final synthetic Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$Rv6iVHBp-N34-DMaVjJD-a9CivU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/hozonauto/commonbase/base/BaseHolder$OnItemChildClickListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/base/DefaultAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/base/DefaultAdapter;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$Rv6iVHBp-N34-DMaVjJD-a9CivU;->f$0:Lcom/hozonauto/commonbase/base/DefaultAdapter;

    return-void
.end method


# virtual methods
.method public final onChildClick(Landroid/view/View;I)V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/commonbase/base/-$$Lambda$DefaultAdapter$Rv6iVHBp-N34-DMaVjJD-a9CivU;->f$0:Lcom/hozonauto/commonbase/base/DefaultAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->lambda$onCreateViewHolder$1$DefaultAdapter(Landroid/view/View;I)V

    return-void
.end method
