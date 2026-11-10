.class public final synthetic Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$uBJU4xM-DHtq1i6SUW_vovWKfg8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/dialog/MultiContainerDialogView;

.field private final synthetic f$1:I

.field private final synthetic f$2:Lcom/hozonauto/widget/btn/ContainerButton;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/dialog/MultiContainerDialogView;ILcom/hozonauto/widget/btn/ContainerButton;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$uBJU4xM-DHtq1i6SUW_vovWKfg8;->f$0:Lcom/hozonauto/widget/dialog/MultiContainerDialogView;

    iput p2, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$uBJU4xM-DHtq1i6SUW_vovWKfg8;->f$1:I

    iput-object p3, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$uBJU4xM-DHtq1i6SUW_vovWKfg8;->f$2:Lcom/hozonauto/widget/btn/ContainerButton;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$uBJU4xM-DHtq1i6SUW_vovWKfg8;->f$0:Lcom/hozonauto/widget/dialog/MultiContainerDialogView;

    iget v1, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$uBJU4xM-DHtq1i6SUW_vovWKfg8;->f$1:I

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$uBJU4xM-DHtq1i6SUW_vovWKfg8;->f$2:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, v1, v2, p1}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->lambda$buildBtn$2$MultiContainerDialogView(ILcom/hozonauto/widget/btn/ContainerButton;Landroid/view/View;)V

    return-void
.end method
