.class public final synthetic Lcom/hozonauto/widget/list/-$$Lambda$MultiContainerListItemView$MUDi9jaAgbXrh9gLRxnrKPrpZTo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Landroid/view/View$OnClickListener;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View$OnClickListener;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/list/-$$Lambda$MultiContainerListItemView$MUDi9jaAgbXrh9gLRxnrKPrpZTo;->f$0:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/widget/list/-$$Lambda$MultiContainerListItemView$MUDi9jaAgbXrh9gLRxnrKPrpZTo;->f$0:Landroid/view/View$OnClickListener;

    invoke-static {v0, p1}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->lambda$setTitleClickListener$0(Landroid/view/View$OnClickListener;Landroid/view/View;)V

    return-void
.end method
