.class Lcom/hozon/widget/DropdownDialog$DropdownAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "DropdownDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/DropdownDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DropdownAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/DropdownDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Lcom/hozon/widget/DropdownDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 413
    iput-object p1, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 461
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v0}, Lcom/hozon/widget/DropdownDialog;->access$800(Lcom/hozon/widget/DropdownDialog;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v0}, Lcom/hozon/widget/DropdownDialog;->access$800(Lcom/hozon/widget/DropdownDialog;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0
    .param p1    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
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

    .line 413
    check-cast p1, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;

    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->onBindViewHolder(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;I)V
    .locals 6
    .param p1    # Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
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

    .line 422
    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v0}, Lcom/hozon/widget/DropdownDialog;->access$800(Lcom/hozon/widget/DropdownDialog;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozon/bean/DropdownBean;

    .line 423
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v1}, Lcom/hozon/widget/DropdownDialog;->access$900(Lcom/hozon/widget/DropdownDialog;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 424
    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->access$1100(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v3, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v3}, Lcom/hozon/widget/DropdownDialog;->access$200(Lcom/hozon/widget/DropdownDialog;)I

    move-result v3

    if-ne v3, p2, :cond_0

    iget-object v3, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v3}, Lcom/hozon/widget/DropdownDialog;->access$400(Lcom/hozon/widget/DropdownDialog;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v3}, Lcom/hozon/widget/DropdownDialog;->access$1000(Lcom/hozon/widget/DropdownDialog;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$drawable;->bg_item_dropdown_dialog:I

    invoke-static {v3, v4, v2}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 426
    :cond_1
    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->access$1100(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v3, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v3}, Lcom/hozon/widget/DropdownDialog;->access$1200(Lcom/hozon/widget/DropdownDialog;)I

    move-result v3

    const/4 v4, 0x0

    if-ne v3, p2, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setSelected(Z)V

    .line 427
    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->access$1100(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0}, Lcom/hozon/bean/DropdownBean;->getItemText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 428
    invoke-virtual {v0}, Lcom/hozon/bean/DropdownBean;->getItemIcon()I

    move-result v1

    if-eqz v1, :cond_4

    .line 429
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v1}, Lcom/hozon/widget/DropdownDialog;->access$1000(Lcom/hozon/widget/DropdownDialog;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v0}, Lcom/hozon/bean/DropdownBean;->getItemIcon()I

    move-result v3

    invoke-static {v1, v3, v2}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 430
    iget-object v3, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v3}, Lcom/hozon/widget/DropdownDialog;->access$1300(Lcom/hozon/widget/DropdownDialog;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 432
    iget-object v3, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v3}, Lcom/hozon/widget/DropdownDialog;->access$1000(Lcom/hozon/widget/DropdownDialog;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcom/hozon/R$color;->color_dropdown_item_text:I

    invoke-static {v3, v5, v2}, Landroidx/core/content/res/ResourcesCompat;->getColorStateList(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    .line 433
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    .line 435
    :cond_3
    iget-object v3, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v3}, Lcom/hozon/widget/DropdownDialog;->access$1400(Lcom/hozon/widget/DropdownDialog;)I

    move-result v3

    .line 437
    invoke-virtual {v1, v4, v4, v3, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 438
    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->access$1100(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v1, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 439
    iget-object v1, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v1}, Lcom/hozon/widget/DropdownDialog;->access$300(Lcom/hozon/widget/DropdownDialog;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->access$1100(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v0}, Lcom/hozon/bean/DropdownBean;->getItemText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->access$1100(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v2}, Lcom/hozon/widget/DropdownDialog;->access$1400(Lcom/hozon/widget/DropdownDialog;)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v0, v2

    sub-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    float-to-int v0, v1

    .line 440
    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->access$1100(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0, v4, v0, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 442
    :cond_4
    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->access$1100(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 443
    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->access$1100(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;)Landroid/widget/TextView;

    move-result-object p2

    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v0}, Lcom/hozon/widget/DropdownDialog;->access$1500(Lcom/hozon/widget/DropdownDialog;)Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 444
    invoke-static {p1}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;->access$1100(Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;)Landroid/widget/TextView;

    move-result-object p1

    new-instance p2, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$1;

    invoke-direct {p2, p0}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$1;-><init>(Lcom/hozon/widget/DropdownDialog$DropdownAdapter;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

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

    .line 413
    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;
    .locals 3
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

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

    .line 417
    new-instance p2, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;

    iget-object v0, p0, Lcom/hozon/widget/DropdownDialog$DropdownAdapter;->this$0:Lcom/hozon/widget/DropdownDialog;

    invoke-static {v0}, Lcom/hozon/widget/DropdownDialog;->access$700(Lcom/hozon/widget/DropdownDialog;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/hozon/R$layout;->view_dropdown_dialog_item:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Lcom/hozon/widget/DropdownDialog$DropdownAdapter$DropdownHolder;-><init>(Lcom/hozon/widget/DropdownDialog$DropdownAdapter;Landroid/view/View;)V

    return-object p2
.end method
