.class Lcom/hozon/widget/CloseView$1;
.super Ljava/lang/Object;
.source "CloseView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/CloseView;->addActionListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/CloseView;


# direct methods
.method constructor <init>(Lcom/hozon/widget/CloseView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lcom/hozon/widget/CloseView$1;->this$0:Lcom/hozon/widget/CloseView;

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
            "view"
        }
    .end annotation

    .line 44
    iget-object p1, p0, Lcom/hozon/widget/CloseView$1;->this$0:Lcom/hozon/widget/CloseView;

    invoke-static {p1}, Lcom/hozon/widget/CloseView;->access$000(Lcom/hozon/widget/CloseView;)V

    return-void
.end method
