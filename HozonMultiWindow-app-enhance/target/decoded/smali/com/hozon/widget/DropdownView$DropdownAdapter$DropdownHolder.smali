.class Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "DropdownView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/DropdownView$DropdownAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DropdownHolder"
.end annotation


# instance fields
.field private mTvDropdown:Lcom/hozon/widget/MarqueeTextView;

.field final synthetic this$1:Lcom/hozon/widget/DropdownView$DropdownAdapter;


# direct methods
.method public constructor <init>(Lcom/hozon/widget/DropdownView$DropdownAdapter;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$1",
            "itemView"
        }
    .end annotation

    .line 484
    iput-object p1, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;->this$1:Lcom/hozon/widget/DropdownView$DropdownAdapter;

    .line 485
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 486
    sget p1, Lcom/hozon/R$id;->tv_dropdown_item:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozon/widget/MarqueeTextView;

    iput-object p1, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;->mTvDropdown:Lcom/hozon/widget/MarqueeTextView;

    return-void
.end method

.method static synthetic access$500(Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;)Lcom/hozon/widget/MarqueeTextView;
    .locals 0

    .line 481
    iget-object p0, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;->mTvDropdown:Lcom/hozon/widget/MarqueeTextView;

    return-object p0
.end method
