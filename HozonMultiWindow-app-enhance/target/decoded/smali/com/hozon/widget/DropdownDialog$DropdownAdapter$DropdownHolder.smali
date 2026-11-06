.class Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "DropdownDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/DropdownDialog$DropdownAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DropdownHolder"
.end annotation


# instance fields
.field private final mTvDropdown:Landroid/widget/TextView;

.field final synthetic this$1:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;


# direct methods
.method public constructor <init>(Lcom/hozon/widget/DropdownDialog$DropdownAdapter;Landroid/view/View;)V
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

    .line 467
    iput-object p1, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->this$1:Lcom/hozon/widget/DropdownDialog$DropdownAdapter;

    .line 468
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 469
    sget p1, Lcom/hozon/R$id;->tv_dropdown_item:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->mTvDropdown:Landroid/widget/TextView;

    return-void
.end method

.method static synthetic access$1100(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;)Landroid/widget/TextView;
    .locals 0

    .line 464
    iget-object p0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->mTvDropdown:Landroid/widget/TextView;

    return-object p0
.end method
