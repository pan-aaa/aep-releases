.class Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;
.super Ljava/lang/Object;
.source "AutoCompleteTextView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/AutoCompleteTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PassThroughClickListener"
.end annotation


# instance fields
.field private mWrapped:Landroid/view/View$OnClickListener;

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

    .line 1461
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;->this$0:Lcom/hozon/widget/AutoCompleteTextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/AutoCompleteTextView;Lcom/hozon/widget/AutoCompleteTextView$1;)V
    .locals 0

    .line 1461
    invoke-direct {p0, p1}, Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;-><init>(Lcom/hozon/widget/AutoCompleteTextView;)V

    return-void
.end method

.method static synthetic access$302(Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 1461
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;->mWrapped:Landroid/view/View$OnClickListener;

    return-object p1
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

    .line 1467
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;->this$0:Lcom/hozon/widget/AutoCompleteTextView;

    invoke-static {v0}, Lcom/hozon/widget/AutoCompleteTextView;->access$700(Lcom/hozon/widget/AutoCompleteTextView;)V

    .line 1469
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView$PassThroughClickListener;->mWrapped:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method
