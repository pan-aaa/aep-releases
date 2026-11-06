.class Lcom/hozon/widget/TextInputLayout$4;
.super Ljava/lang/Object;
.source "TextInputLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/TextInputLayout;->setError(Ljava/lang/CharSequence;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/TextInputLayout;


# direct methods
.method constructor <init>(Lcom/hozon/widget/TextInputLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 176
    iput-object p1, p0, Lcom/hozon/widget/TextInputLayout$4;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 179
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$4;->this$0:Lcom/hozon/widget/TextInputLayout;

    invoke-virtual {p1}, Lcom/hozon/widget/TextInputLayout;->cleanErrorState()V

    .line 180
    iget-object p1, p0, Lcom/hozon/widget/TextInputLayout$4;->this$0:Lcom/hozon/widget/TextInputLayout;

    iget-object p1, p1, Lcom/hozon/widget/TextInputLayout;->mEditText:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
