.class Lcom/hozon/widget/AutoCompleteTextView$1;
.super Ljava/lang/Object;
.source "AutoCompleteTextView.java"

# interfaces
.implements Lcom/hozon/widget/PopupWindow$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/AutoCompleteTextView;->setOnDismissListener(Lcom/hozon/widget/AutoCompleteTextView$OnDismissListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/AutoCompleteTextView;

.field final synthetic val$dismissListener:Lcom/hozon/widget/AutoCompleteTextView$OnDismissListener;


# direct methods
.method constructor <init>(Lcom/hozon/widget/AutoCompleteTextView;Lcom/hozon/widget/AutoCompleteTextView$OnDismissListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$dismissListener"
        }
    .end annotation

    .line 732
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView$1;->this$0:Lcom/hozon/widget/AutoCompleteTextView;

    iput-object p2, p0, Lcom/hozon/widget/AutoCompleteTextView$1;->val$dismissListener:Lcom/hozon/widget/AutoCompleteTextView$OnDismissListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .locals 1

    .line 734
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView$1;->val$dismissListener:Lcom/hozon/widget/AutoCompleteTextView$OnDismissListener;

    invoke-interface {v0}, Lcom/hozon/widget/AutoCompleteTextView$OnDismissListener;->onDismiss()V

    return-void
.end method
