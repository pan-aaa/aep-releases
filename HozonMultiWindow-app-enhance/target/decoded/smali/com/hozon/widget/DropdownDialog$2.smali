.class Lcom/hozon/widget/DropdownDialog$2;
.super Ljava/lang/Object;
.source "DropdownDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/DropdownDialog;->create(Lcom/hozon/widget/DropdownDialog$OnItemClickListener;)Lcom/hozon/widget/DropdownDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/DropdownDialog;


# direct methods
.method constructor <init>(Lcom/hozon/widget/DropdownDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 208
    iput-object p1, p0, Lcom/hozon/widget/DropdownDialog$2;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 211
    iget-object p1, p0, Lcom/hozon/widget/DropdownDialog$2;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog;->access$100(Lcom/hozon/widget/DropdownDialog;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 212
    iget-object p1, p0, Lcom/hozon/widget/DropdownDialog$2;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-virtual {p1}, Lcom/hozon/widget/DropdownDialog;->dismiss()V

    :cond_0
    return-void
.end method
