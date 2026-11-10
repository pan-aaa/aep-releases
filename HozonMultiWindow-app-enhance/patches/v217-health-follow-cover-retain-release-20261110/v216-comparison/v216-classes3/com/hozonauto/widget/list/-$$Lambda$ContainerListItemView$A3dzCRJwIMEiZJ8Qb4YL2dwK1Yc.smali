.class public final synthetic Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$A3dzCRJwIMEiZJ8Qb4YL2dwK1Yc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/list/ContainerListItemView;

.field private final synthetic f$1:Landroid/view/View$OnClickListener;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/list/ContainerListItemView;Landroid/view/View$OnClickListener;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$A3dzCRJwIMEiZJ8Qb4YL2dwK1Yc;->f$0:Lcom/hozonauto/widget/list/ContainerListItemView;

    iput-object p2, p0, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$A3dzCRJwIMEiZJ8Qb4YL2dwK1Yc;->f$1:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$A3dzCRJwIMEiZJ8Qb4YL2dwK1Yc;->f$0:Lcom/hozonauto/widget/list/ContainerListItemView;

    iget-object v1, p0, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$A3dzCRJwIMEiZJ8Qb4YL2dwK1Yc;->f$1:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1, p1}, Lcom/hozonauto/widget/list/ContainerListItemView;->lambda$setOnMiddleIconClickListener$3$ContainerListItemView(Landroid/view/View$OnClickListener;Landroid/view/View;)V

    return-void
.end method
