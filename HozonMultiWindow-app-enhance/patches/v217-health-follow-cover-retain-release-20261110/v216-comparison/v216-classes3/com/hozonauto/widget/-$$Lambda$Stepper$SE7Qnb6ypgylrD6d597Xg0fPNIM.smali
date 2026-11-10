.class public final synthetic Lcom/hozonauto/widget/-$$Lambda$Stepper$SE7Qnb6ypgylrD6d597Xg0fPNIM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/Stepper;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/Stepper;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/-$$Lambda$Stepper$SE7Qnb6ypgylrD6d597Xg0fPNIM;->f$0:Lcom/hozonauto/widget/Stepper;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/widget/-$$Lambda$Stepper$SE7Qnb6ypgylrD6d597Xg0fPNIM;->f$0:Lcom/hozonauto/widget/Stepper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/Stepper;->lambda$setOnStepperChangeListener$0$Stepper(Landroid/view/View;)V

    return-void
.end method
