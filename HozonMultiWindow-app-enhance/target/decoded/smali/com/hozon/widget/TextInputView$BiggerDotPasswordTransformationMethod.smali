.class Lcom/hozon/widget/TextInputView$BiggerDotPasswordTransformationMethod;
.super Landroid/text/method/PasswordTransformationMethod;
.source "TextInputView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/TextInputView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BiggerDotPasswordTransformationMethod"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/TextInputView;


# direct methods
.method constructor <init>(Lcom/hozon/widget/TextInputView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 496
    iput-object p1, p0, Lcom/hozon/widget/TextInputView$BiggerDotPasswordTransformationMethod;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-direct {p0}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    return-void
.end method


# virtual methods
.method public getTransformation(Ljava/lang/CharSequence;Landroid/view/View;)Ljava/lang/CharSequence;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "source",
            "view"
        }
    .end annotation

    .line 499
    new-instance p2, Lcom/hozon/widget/TextInputView$PasswordCharSequence;

    iget-object v0, p0, Lcom/hozon/widget/TextInputView$BiggerDotPasswordTransformationMethod;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-direct {p2, v0, p1}, Lcom/hozon/widget/TextInputView$PasswordCharSequence;-><init>(Lcom/hozon/widget/TextInputView;Ljava/lang/CharSequence;)V

    return-object p2
.end method
