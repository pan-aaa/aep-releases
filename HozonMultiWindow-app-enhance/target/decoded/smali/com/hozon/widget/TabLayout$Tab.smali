.class public final Lcom/hozon/widget/TabLayout$Tab;
.super Ljava/lang/Object;
.source "TabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/TabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Tab"
.end annotation


# static fields
.field public static final INVALID_POSITION:I = -0x1


# instance fields
.field private mContentDesc:Ljava/lang/CharSequence;

.field private mCustomView:Landroid/view/View;

.field private mIcon:Landroid/graphics/drawable/Drawable;

.field mParent:Lcom/hozon/widget/TabLayout;

.field private mPosition:I

.field private mTag:Ljava/lang/Object;

.field private mText:Ljava/lang/CharSequence;

.field public mView:Lcom/hozon/widget/TabLayout$TabView;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1326
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 1316
    iput v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mPosition:I

    return-void
.end method


# virtual methods
.method public getContentDescription()Ljava/lang/CharSequence;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 1575
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mContentDesc:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getCustomView()Landroid/view/View;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 1359
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mCustomView:Landroid/view/View;

    return-object v0
.end method

.method public getIcon()Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 1418
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mIcon:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getIconView()Landroid/widget/ImageView;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 1369
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mView:Lcom/hozon/widget/TabLayout$TabView;

    invoke-static {v0}, Lcom/hozon/widget/TabLayout$TabView;->access$100(Lcom/hozon/widget/TabLayout$TabView;)Landroid/widget/ImageView;

    move-result-object v0

    return-object v0
.end method

.method public getPosition()I
    .locals 1

    .line 1428
    iget v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mPosition:I

    return v0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 1335
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mTag:Ljava/lang/Object;

    return-object v0
.end method

.method public getText()Ljava/lang/CharSequence;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 1442
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mText:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getTextView()Landroid/widget/TextView;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 1364
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mView:Lcom/hozon/widget/TabLayout$TabView;

    invoke-static {v0}, Lcom/hozon/widget/TabLayout$TabView;->access$000(Lcom/hozon/widget/TabLayout$TabView;)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method public getView()Lcom/hozon/widget/TabLayout$TabView;
    .locals 1

    .line 1323
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mView:Lcom/hozon/widget/TabLayout$TabView;

    return-object v0
.end method

.method public isSelected()Z
    .locals 2

    .line 1526
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mParent:Lcom/hozon/widget/TabLayout;

    if-eqz v0, :cond_1

    .line 1529
    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout;->getSelectedTabPosition()I

    move-result v0

    iget v1, p0, Lcom/hozon/widget/TabLayout$Tab;->mPosition:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 1527
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Tab not attached to a TabLayout"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method reset()V
    .locals 2

    const/4 v0, 0x0

    .line 1585
    iput-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mParent:Lcom/hozon/widget/TabLayout;

    .line 1586
    iput-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mView:Lcom/hozon/widget/TabLayout$TabView;

    .line 1587
    iput-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mTag:Ljava/lang/Object;

    .line 1588
    iput-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mIcon:Landroid/graphics/drawable/Drawable;

    .line 1589
    iput-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mText:Ljava/lang/CharSequence;

    .line 1590
    iput-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mContentDesc:Ljava/lang/CharSequence;

    const/4 v1, -0x1

    .line 1591
    iput v1, p0, Lcom/hozon/widget/TabLayout$Tab;->mPosition:I

    .line 1592
    iput-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mCustomView:Landroid/view/View;

    return-void
.end method

.method public select()V
    .locals 2

    .line 1506
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mParent:Lcom/hozon/widget/TabLayout;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 1509
    invoke-virtual {v0, p0, v1}, Lcom/hozon/widget/TabLayout;->selectTab(Lcom/hozon/widget/TabLayout$Tab;Z)V

    return-void

    .line 1507
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Tab not attached to a TabLayout"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public select(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dispatch"
        }
    .end annotation

    .line 1516
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mParent:Lcom/hozon/widget/TabLayout;

    if-eqz v0, :cond_0

    .line 1519
    invoke-virtual {v0, p0, p1}, Lcom/hozon/widget/TabLayout;->selectTab(Lcom/hozon/widget/TabLayout$Tab;Z)V

    return-void

    .line 1517
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Tab not attached to a TabLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setContentDescription(I)Lcom/hozon/widget/TabLayout$Tab;
    .locals 1
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 1544
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mParent:Lcom/hozon/widget/TabLayout;

    if-eqz v0, :cond_0

    .line 1547
    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/TabLayout$Tab;->setContentDescription(Ljava/lang/CharSequence;)Lcom/hozon/widget/TabLayout$Tab;

    move-result-object p1

    return-object p1

    .line 1545
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Tab not attached to a TabLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setContentDescription(Ljava/lang/CharSequence;)Lcom/hozon/widget/TabLayout$Tab;
    .locals 0
    .param p1    # Ljava/lang/CharSequence;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentDesc"
        }
    .end annotation

    .line 1561
    iput-object p1, p0, Lcom/hozon/widget/TabLayout$Tab;->mContentDesc:Ljava/lang/CharSequence;

    .line 1562
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout$Tab;->updateView()V

    return-object p0
.end method

.method public setCustomView(I)Lcom/hozon/widget/TabLayout$Tab;
    .locals 3
    .param p1    # I
        .annotation build Landroidx/annotation/LayoutRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 1407
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mView:Lcom/hozon/widget/TabLayout$TabView;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 1408
    iget-object v1, p0, Lcom/hozon/widget/TabLayout$Tab;->mView:Lcom/hozon/widget/TabLayout$TabView;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/TabLayout$Tab;->setCustomView(Landroid/view/View;)Lcom/hozon/widget/TabLayout$Tab;

    move-result-object p1

    return-object p1
.end method

.method public setCustomView(Landroid/view/View;)Lcom/hozon/widget/TabLayout$Tab;
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 1387
    iput-object p1, p0, Lcom/hozon/widget/TabLayout$Tab;->mCustomView:Landroid/view/View;

    .line 1388
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout$Tab;->updateView()V

    return-object p0
.end method

.method public setIcon(I)Lcom/hozon/widget/TabLayout$Tab;
    .locals 1
    .param p1    # I
        .annotation build Landroidx/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 1466
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mParent:Lcom/hozon/widget/TabLayout;

    if-eqz v0, :cond_0

    .line 1469
    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/TabLayout$Tab;->setIcon(Landroid/graphics/drawable/Drawable;)Lcom/hozon/widget/TabLayout$Tab;

    move-result-object p1

    return-object p1

    .line 1467
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Tab not attached to a TabLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)Lcom/hozon/widget/TabLayout$Tab;
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "icon"
        }
    .end annotation

    .line 1453
    iput-object p1, p0, Lcom/hozon/widget/TabLayout$Tab;->mIcon:Landroid/graphics/drawable/Drawable;

    .line 1454
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout$Tab;->updateView()V

    return-object p0
.end method

.method setPosition(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 1432
    iput p1, p0, Lcom/hozon/widget/TabLayout$Tab;->mPosition:I

    return-void
.end method

.method public setTag(Ljava/lang/Object;)Lcom/hozon/widget/TabLayout$Tab;
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "tag"
        }
    .end annotation

    .line 1346
    iput-object p1, p0, Lcom/hozon/widget/TabLayout$Tab;->mTag:Ljava/lang/Object;

    return-object p0
.end method

.method public setText(I)Lcom/hozon/widget/TabLayout$Tab;
    .locals 1
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 1496
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mParent:Lcom/hozon/widget/TabLayout;

    if-eqz v0, :cond_0

    .line 1499
    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/TabLayout$Tab;->setText(Ljava/lang/CharSequence;)Lcom/hozon/widget/TabLayout$Tab;

    move-result-object p1

    return-object p1

    .line 1497
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Tab not attached to a TabLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setText(Ljava/lang/CharSequence;)Lcom/hozon/widget/TabLayout$Tab;
    .locals 0
    .param p1    # Ljava/lang/CharSequence;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 1481
    iput-object p1, p0, Lcom/hozon/widget/TabLayout$Tab;->mText:Ljava/lang/CharSequence;

    .line 1482
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout$Tab;->updateView()V

    return-object p0
.end method

.method updateView()V
    .locals 1

    .line 1579
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Tab;->mView:Lcom/hozon/widget/TabLayout$TabView;

    if-eqz v0, :cond_0

    .line 1580
    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout$TabView;->update()V

    :cond_0
    return-void
.end method
