.class Lcom/hozon/widget/SearchView$5;
.super Ljava/lang/Object;
.source "SearchView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/SearchView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/SearchView;


# direct methods
.method constructor <init>(Lcom/hozon/widget/SearchView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 1044
    iput-object p1, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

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
            "v"
        }
    .end annotation

    .line 1047
    iget-object v0, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$600(Lcom/hozon/widget/SearchView;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 1048
    iget-object p1, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {p1}, Lcom/hozon/widget/SearchView;->access$700(Lcom/hozon/widget/SearchView;)V

    goto :goto_0

    .line 1049
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$800(Lcom/hozon/widget/SearchView;)Landroid/widget/ImageView;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 1050
    iget-object p1, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {p1}, Lcom/hozon/widget/SearchView;->access$900(Lcom/hozon/widget/SearchView;)V

    goto :goto_0

    .line 1051
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$1000(Lcom/hozon/widget/SearchView;)Landroid/widget/ImageView;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 1052
    iget-object p1, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {p1}, Lcom/hozon/widget/SearchView;->access$1100(Lcom/hozon/widget/SearchView;)V

    goto :goto_0

    .line 1053
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$1200(Lcom/hozon/widget/SearchView;)Landroid/widget/ImageView;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 1054
    iget-object p1, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {p1}, Lcom/hozon/widget/SearchView;->access$1300(Lcom/hozon/widget/SearchView;)V

    goto :goto_0

    .line 1055
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$1400(Lcom/hozon/widget/SearchView;)Lcom/hozon/widget/SearchView$SearchAutoComplete;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 1056
    iget-object p1, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {p1}, Lcom/hozon/widget/SearchView;->access$1500(Lcom/hozon/widget/SearchView;)V

    goto :goto_0

    .line 1057
    :cond_4
    iget-object v0, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$1600(Lcom/hozon/widget/SearchView;)Landroid/widget/ImageView;

    move-result-object v0

    if-ne p1, v0, :cond_5

    .line 1058
    iget-object v0, p0, Lcom/hozon/widget/SearchView$5;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0, p1}, Lcom/hozon/widget/SearchView;->access$1700(Lcom/hozon/widget/SearchView;Landroid/view/View;)V

    :cond_5
    :goto_0
    return-void
.end method
