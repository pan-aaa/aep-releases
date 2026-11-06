.class Lcom/hozon/widget/SearchView$3;
.super Ljava/lang/Object;
.source "SearchView.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/SearchView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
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

    .line 344
    iput-object p1, p0, Lcom/hozon/widget/SearchView$3;->this$0:Lcom/hozon/widget/SearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "v",
            "hasFocus"
        }
    .end annotation

    .line 347
    iget-object p1, p0, Lcom/hozon/widget/SearchView$3;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {p1}, Lcom/hozon/widget/SearchView;->access$200(Lcom/hozon/widget/SearchView;)Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/hozon/widget/SearchView$3;->this$0:Lcom/hozon/widget/SearchView;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz p2, :cond_0

    sget v1, Lcom/hozon/R$drawable;->bg_input_focused:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/hozon/R$drawable;->bg_input_normal:I

    :goto_0
    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 348
    iget-object p1, p0, Lcom/hozon/widget/SearchView$3;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {p1}, Lcom/hozon/widget/SearchView;->access$300(Lcom/hozon/widget/SearchView;)Landroid/view/View$OnFocusChangeListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 349
    iget-object p1, p0, Lcom/hozon/widget/SearchView$3;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {p1}, Lcom/hozon/widget/SearchView;->access$300(Lcom/hozon/widget/SearchView;)Landroid/view/View$OnFocusChangeListener;

    move-result-object p1

    iget-object v0, p0, Lcom/hozon/widget/SearchView$3;->this$0:Lcom/hozon/widget/SearchView;

    invoke-interface {p1, v0, p2}, Landroid/view/View$OnFocusChangeListener;->onFocusChange(Landroid/view/View;Z)V

    :cond_1
    return-void
.end method
