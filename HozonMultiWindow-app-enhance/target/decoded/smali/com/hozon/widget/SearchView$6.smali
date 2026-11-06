.class Lcom/hozon/widget/SearchView$6;
.super Ljava/lang/Object;
.source "SearchView.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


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

    .line 1093
    iput-object p1, p0, Lcom/hozon/widget/SearchView$6;->this$0:Lcom/hozon/widget/SearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "v",
            "keyCode",
            "event"
        }
    .end annotation

    .line 1096
    iget-object v0, p0, Lcom/hozon/widget/SearchView$6;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$1800(Lcom/hozon/widget/SearchView;)Lcom/hozon/utils/SearchableInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1106
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/SearchView$6;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$1400(Lcom/hozon/widget/SearchView;)Lcom/hozon/widget/SearchView$SearchAutoComplete;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozon/widget/SearchView$6;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$1400(Lcom/hozon/widget/SearchView;)Lcom/hozon/widget/SearchView$SearchAutoComplete;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozon/widget/AutoCompleteTextView;->getListSelection()I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1

    .line 1107
    iget-object v0, p0, Lcom/hozon/widget/SearchView$6;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0, p1, p2, p3}, Lcom/hozon/widget/SearchView;->access$1900(Lcom/hozon/widget/SearchView;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 1112
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/SearchView$6;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$1400(Lcom/hozon/widget/SearchView;)Lcom/hozon/widget/SearchView$SearchAutoComplete;

    move-result-object v0

    invoke-static {v0}, Lcom/hozon/widget/SearchView$SearchAutoComplete;->access$2000(Lcom/hozon/widget/SearchView$SearchAutoComplete;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p3}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1113
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    const/16 v0, 0x42

    if-eq p2, v0, :cond_2

    const/16 v0, 0xa0

    if-ne p2, v0, :cond_3

    .line 1115
    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->cancelLongPress()V

    .line 1118
    iget-object p1, p0, Lcom/hozon/widget/SearchView$6;->this$0:Lcom/hozon/widget/SearchView;

    const/4 p2, 0x0

    invoke-static {p1}, Lcom/hozon/widget/SearchView;->access$1400(Lcom/hozon/widget/SearchView;)Lcom/hozon/widget/SearchView$SearchAutoComplete;

    move-result-object p3

    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, v1, p2, p3}, Lcom/hozon/widget/SearchView;->access$2100(Lcom/hozon/widget/SearchView;ILjava/lang/String;Ljava/lang/String;)V

    return v2

    .line 1122
    :cond_3
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_4

    .line 1123
    iget-object p1, p0, Lcom/hozon/widget/SearchView$6;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {p1}, Lcom/hozon/widget/SearchView;->access$1800(Lcom/hozon/widget/SearchView;)Lcom/hozon/utils/SearchableInfo;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/hozon/utils/SearchableInfo;->findActionKey(I)Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 1124
    invoke-virtual {p1}, Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;->getQueryActionMsg()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_4

    .line 1125
    iget-object p3, p0, Lcom/hozon/widget/SearchView$6;->this$0:Lcom/hozon/widget/SearchView;

    invoke-virtual {p1}, Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;->getQueryActionMsg()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/hozon/widget/SearchView$6;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$1400(Lcom/hozon/widget/SearchView;)Lcom/hozon/widget/SearchView$SearchAutoComplete;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, p2, p1, v0}, Lcom/hozon/widget/SearchView;->access$2100(Lcom/hozon/widget/SearchView;ILjava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_4
    return v1
.end method
