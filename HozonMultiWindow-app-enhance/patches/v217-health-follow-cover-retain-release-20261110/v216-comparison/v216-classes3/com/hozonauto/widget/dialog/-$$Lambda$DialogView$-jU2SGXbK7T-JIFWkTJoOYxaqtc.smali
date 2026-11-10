.class public final synthetic Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$-jU2SGXbK7T-JIFWkTJoOYxaqtc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/dialog/DialogView;

.field private final synthetic f$1:I

.field private final synthetic f$2:Lcom/hozonauto/widget/btn/ContainerButton;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/dialog/DialogView;ILcom/hozonauto/widget/btn/ContainerButton;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$-jU2SGXbK7T-JIFWkTJoOYxaqtc;->f$0:Lcom/hozonauto/widget/dialog/DialogView;

    iput p2, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$-jU2SGXbK7T-JIFWkTJoOYxaqtc;->f$1:I

    iput-object p3, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$-jU2SGXbK7T-JIFWkTJoOYxaqtc;->f$2:Lcom/hozonauto/widget/btn/ContainerButton;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$-jU2SGXbK7T-JIFWkTJoOYxaqtc;->f$0:Lcom/hozonauto/widget/dialog/DialogView;

    iget v1, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$-jU2SGXbK7T-JIFWkTJoOYxaqtc;->f$1:I

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$-jU2SGXbK7T-JIFWkTJoOYxaqtc;->f$2:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, v1, v2, p1}, Lcom/hozonauto/widget/dialog/DialogView;->lambda$buildBtn$2$DialogView(ILcom/hozonauto/widget/btn/ContainerButton;Landroid/view/View;)V

    return-void
.end method
