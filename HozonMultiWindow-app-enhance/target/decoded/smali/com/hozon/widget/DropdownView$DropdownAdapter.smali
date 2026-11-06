.class Lcom/hozon/widget/DropdownView$DropdownAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "DropdownView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/DropdownView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DropdownAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/DropdownView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Lcom/hozon/widget/DropdownView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 430
    iput-object p1, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 477
    iget-object v0, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v0}, Lcom/hozon/widget/DropdownView;->access$300(Lcom/hozon/widget/DropdownView;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v0}, Lcom/hozon/widget/DropdownView;->access$300(Lcom/hozon/widget/DropdownView;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public synthetic lambda$onBindViewHolder$0$DropdownView$DropdownAdapter(Landroid/view/View;)V
    .locals 2

    .line 462
    iget-object v0, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v0}, Lcom/hozon/widget/DropdownView;->access$700(Lcom/hozon/widget/DropdownView;)Lcom/hozon/widget/DropdownView$OnItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 463
    iget-object v0, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v0}, Lcom/hozon/widget/DropdownView;->access$400(Lcom/hozon/widget/DropdownView;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 464
    iget-object v0, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v0}, Lcom/hozon/widget/DropdownView;->access$100(Lcom/hozon/widget/DropdownView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    iget-object v1, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    .line 465
    invoke-static {v1}, Lcom/hozon/widget/DropdownView;->access$400(Lcom/hozon/widget/DropdownView;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    .line 464
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->tv_dropdown_item:I

    .line 465
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 466
    iget-object v0, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/hozon/widget/DropdownView;->access$402(Lcom/hozon/widget/DropdownView;I)I

    .line 467
    sget v0, Lcom/hozon/R$id;->tv_dropdown_item:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 469
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v0}, Lcom/hozon/widget/DropdownView;->access$700(Lcom/hozon/widget/DropdownView;)Lcom/hozon/widget/DropdownView$OnItemClickListener;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/hozon/widget/DropdownView$OnItemClickListener;->onItemClick(Landroid/view/View;I)V

    .line 470
    iget-object p1, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-virtual {p1}, Lcom/hozon/widget/DropdownView;->dismiss()V

    :cond_1
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "dropdownHolder",
            "i"
        }
    .end annotation

    .line 430
    check-cast p1, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;

    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/DropdownView$DropdownAdapter;->onBindViewHolder(Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;I)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dropdownHolder",
            "i"
        }
    .end annotation

    .line 438
    iget-object v0, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v0}, Lcom/hozon/widget/DropdownView;->access$300(Lcom/hozon/widget/DropdownView;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozon/bean/DropdownBean;

    .line 439
    invoke-static {p1}, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;->access$500(Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;)Lcom/hozon/widget/MarqueeTextView;

    move-result-object v1

    iget-object v2, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v2}, Lcom/hozon/widget/DropdownView;->access$400(Lcom/hozon/widget/DropdownView;)I

    move-result v2

    const/4 v3, 0x0

    if-ne v2, p2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSelected(Z)V

    .line 440
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "en"

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 441
    invoke-static {p1}, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;->access$500(Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;)Lcom/hozon/widget/MarqueeTextView;

    move-result-object v1

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 443
    :cond_1
    invoke-static {p1}, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;->access$500(Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;)Lcom/hozon/widget/MarqueeTextView;

    move-result-object v1

    iget-object v2, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v2}, Lcom/hozon/widget/DropdownView;->access$600(Lcom/hozon/widget/DropdownView;)Landroid/content/Context;

    move-result-object v2

    sget v4, Lcom/hozon/R$color;->color_dropdown_item_text:I

    invoke-virtual {v2, v4}, Landroid/content/Context;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 444
    invoke-static {p1}, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;->access$500(Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;)Lcom/hozon/widget/MarqueeTextView;

    move-result-object v1

    invoke-virtual {v0}, Lcom/hozon/bean/DropdownBean;->getItemText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 445
    invoke-virtual {v0}, Lcom/hozon/bean/DropdownBean;->getContentDescription()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 446
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Lcom/hozon/bean/DropdownBean;->getContentDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 448
    :cond_2
    invoke-virtual {v0}, Lcom/hozon/bean/DropdownBean;->getItemIcon()I

    move-result v1

    if-eqz v1, :cond_3

    .line 449
    iget-object v1, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v1}, Lcom/hozon/widget/DropdownView;->access$600(Lcom/hozon/widget/DropdownView;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Lcom/hozon/bean/DropdownBean;->getItemIcon()I

    move-result v0

    invoke-static {v1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 451
    iget-object v1, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v1}, Lcom/hozon/widget/DropdownView;->access$600(Lcom/hozon/widget/DropdownView;)Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->color_dropdown_item_text:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    .line 452
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    .line 453
    iget-object v1, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v1}, Lcom/hozon/widget/DropdownView;->access$600(Lcom/hozon/widget/DropdownView;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->dropdown_icon_size:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    .line 454
    invoke-virtual {v0, v3, v3, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 455
    invoke-virtual {v0, v3, v3, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 456
    invoke-static {p1}, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;->access$500(Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;)Lcom/hozon/widget/MarqueeTextView;

    move-result-object v1

    iget-object v2, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v2}, Lcom/hozon/widget/DropdownView;->access$600(Lcom/hozon/widget/DropdownView;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcom/hozon/R$dimen;->dp_16:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    invoke-virtual {v1, v2, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 457
    invoke-static {p1}, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;->access$500(Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;)Lcom/hozon/widget/MarqueeTextView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 458
    invoke-static {p1}, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;->access$500(Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;)Lcom/hozon/widget/MarqueeTextView;

    move-result-object v0

    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 460
    :cond_3
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 461
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    new-instance p2, Lcom/hozon/widget/-$$Lambda$DropdownView$DropdownAdapter$g3txyCt5A8jpukmJYTQ4ExTwCSs;

    invoke-direct {p2, p0}, Lcom/hozon/widget/-$$Lambda$DropdownView$DropdownAdapter$g3txyCt5A8jpukmJYTQ4ExTwCSs;-><init>(Lcom/hozon/widget/DropdownView$DropdownAdapter;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "viewGroup",
            "i"
        }
    .end annotation

    .line 430
    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/DropdownView$DropdownAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "viewGroup",
            "i"
        }
    .end annotation

    .line 433
    new-instance p1, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;

    iget-object p2, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {p2}, Lcom/hozon/widget/DropdownView;->access$200(Lcom/hozon/widget/DropdownView;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/hozon/R$layout;->view_dropdown_item:I

    iget-object v1, p0, Lcom/hozon/widget/DropdownView$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownView;

    invoke-static {v1}, Lcom/hozon/widget/DropdownView;->access$100(Lcom/hozon/widget/DropdownView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/hozon/widget/DropdownView$DropdownAdapter$DropdownHolder;-><init>(Lcom/hozon/widget/DropdownView$DropdownAdapter;Landroid/view/View;)V

    return-object p1
.end method
