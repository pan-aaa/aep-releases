.class Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;
.super Ljava/lang/Object;
.source "AutoCompleteTextView.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/AutoCompleteTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyWatcher"
.end annotation


# instance fields
.field private mOpenBefore:Z

.field final synthetic this$0:Lcom/hozon/widget/AutoCompleteTextView;


# direct methods
.method private constructor <init>(Lcom/hozon/widget/AutoCompleteTextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 884
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;->this$0:Lcom/hozon/widget/AutoCompleteTextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/AutoCompleteTextView;Lcom/hozon/widget/AutoCompleteTextView$1;)V
    .locals 0

    .line 884
    invoke-direct {p0, p1}, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;-><init>(Lcom/hozon/widget/AutoCompleteTextView;)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 897
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;->this$0:Lcom/hozon/widget/AutoCompleteTextView;

    invoke-static {p1}, Lcom/hozon/widget/AutoCompleteTextView;->access$500(Lcom/hozon/widget/AutoCompleteTextView;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 907
    :cond_0
    iget-boolean p1, p0, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;->mOpenBefore:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;->this$0:Lcom/hozon/widget/AutoCompleteTextView;

    invoke-virtual {p1}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 909
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;->this$0:Lcom/hozon/widget/AutoCompleteTextView;

    invoke-virtual {p1}, Lcom/hozon/widget/AutoCompleteTextView;->refreshAutoCompleteResults()V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "count",
            "after"
        }
    .end annotation

    .line 888
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;->this$0:Lcom/hozon/widget/AutoCompleteTextView;

    invoke-static {p1}, Lcom/hozon/widget/AutoCompleteTextView;->access$500(Lcom/hozon/widget/AutoCompleteTextView;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 892
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;->this$0:Lcom/hozon/widget/AutoCompleteTextView;

    invoke-virtual {p1}, Lcom/hozon/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozon/widget/AutoCompleteTextView$MyWatcher;->mOpenBefore:Z

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "before",
            "count"
        }
    .end annotation

    return-void
.end method
