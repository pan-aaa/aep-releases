.class Lcom/hozon/widget/AutoCompleteTextView$DropDownItemClickListener;
.super Ljava/lang/Object;
.source "AutoCompleteTextView.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/AutoCompleteTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DropDownItemClickListener"
.end annotation


# instance fields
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

    .line 1409
    iput-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView$DropDownItemClickListener;->this$0:Lcom/hozon/widget/AutoCompleteTextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/AutoCompleteTextView;Lcom/hozon/widget/AutoCompleteTextView$1;)V
    .locals 0

    .line 1409
    invoke-direct {p0, p1}, Lcom/hozon/widget/AutoCompleteTextView$DropDownItemClickListener;-><init>(Lcom/hozon/widget/AutoCompleteTextView;)V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "parent",
            "v",
            "position",
            "id"
        }
    .end annotation

    .line 1411
    iget-object p1, p0, Lcom/hozon/widget/AutoCompleteTextView$DropDownItemClickListener;->this$0:Lcom/hozon/widget/AutoCompleteTextView;

    invoke-static {p1, p2, p3, p4, p5}, Lcom/hozon/widget/AutoCompleteTextView;->access$600(Lcom/hozon/widget/AutoCompleteTextView;Landroid/view/View;IJ)V

    return-void
.end method
