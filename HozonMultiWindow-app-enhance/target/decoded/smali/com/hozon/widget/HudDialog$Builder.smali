.class public Lcom/hozon/widget/HudDialog$Builder;
.super Ljava/lang/Object;
.source "HudDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/HudDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private isFullscreenCenter:Z

.field private mContext:Landroid/content/Context;

.field private mHeight:I

.field private mHudType:I

.field private mIcon:Landroid/graphics/drawable/Drawable;

.field private mMessage:Ljava/lang/CharSequence;

.field private mOutsideTouchable:Z

.field private mTitle:Ljava/lang/CharSequence;

.field private mView:Landroid/view/View;

.field private mWidth:I

.field private mWindowTitle:Ljava/lang/CharSequence;

.field private mWindowType:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 400
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3e8

    .line 391
    iput v0, p0, Lcom/hozon/widget/HudDialog$Builder;->mWindowType:I

    const/4 v0, 0x0

    .line 392
    iput v0, p0, Lcom/hozon/widget/HudDialog$Builder;->mHudType:I

    .line 395
    iput-boolean v0, p0, Lcom/hozon/widget/HudDialog$Builder;->isFullscreenCenter:Z

    .line 396
    iput v0, p0, Lcom/hozon/widget/HudDialog$Builder;->mHeight:I

    .line 397
    iput v0, p0, Lcom/hozon/widget/HudDialog$Builder;->mWidth:I

    const/4 v0, 0x1

    .line 398
    iput-boolean v0, p0, Lcom/hozon/widget/HudDialog$Builder;->mOutsideTouchable:Z

    .line 401
    iput-object p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mContext:Landroid/content/Context;

    return-void
.end method

.method private setHeight(I)Lcom/hozon/widget/HudDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 504
    iput p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mHeight:I

    return-object p0
.end method

.method private setWidth(I)Lcom/hozon/widget/HudDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 495
    iput p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mWidth:I

    return-object p0
.end method


# virtual methods
.method public create()Lcom/hozon/widget/HudDialog;
    .locals 3

    .line 537
    new-instance v0, Lcom/hozon/widget/HudDialog;

    iget-object v1, p0, Lcom/hozon/widget/HudDialog$Builder;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/hozon/widget/HudDialog;-><init>(Landroid/content/Context;Lcom/hozon/widget/HudDialog$1;)V

    .line 538
    iget v1, p0, Lcom/hozon/widget/HudDialog$Builder;->mHudType:I

    invoke-static {v0, v1}, Lcom/hozon/widget/HudDialog;->access$300(Lcom/hozon/widget/HudDialog;I)V

    .line 539
    iget-object v1, p0, Lcom/hozon/widget/HudDialog$Builder;->mView:Landroid/view/View;

    if-eqz v1, :cond_0

    .line 540
    invoke-static {v0, v1}, Lcom/hozon/widget/HudDialog;->access$400(Lcom/hozon/widget/HudDialog;Landroid/view/View;)Lcom/hozon/widget/HudDialog;

    .line 542
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/HudDialog$Builder;->mWindowTitle:Ljava/lang/CharSequence;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 543
    iget-object v1, p0, Lcom/hozon/widget/HudDialog$Builder;->mWindowTitle:Ljava/lang/CharSequence;

    invoke-static {v0, v1}, Lcom/hozon/widget/HudDialog;->access$500(Lcom/hozon/widget/HudDialog;Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog;

    .line 545
    :cond_1
    iget-object v1, p0, Lcom/hozon/widget/HudDialog$Builder;->mMessage:Ljava/lang/CharSequence;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 546
    iget-object v1, p0, Lcom/hozon/widget/HudDialog$Builder;->mMessage:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/hozon/widget/HudDialog;->setMessage(Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog;

    .line 548
    :cond_2
    iget-object v1, p0, Lcom/hozon/widget/HudDialog$Builder;->mIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_3

    .line 549
    invoke-virtual {v0, v1}, Lcom/hozon/widget/HudDialog;->setIcon(Landroid/graphics/drawable/Drawable;)Lcom/hozon/widget/HudDialog;

    .line 551
    :cond_3
    iget v1, p0, Lcom/hozon/widget/HudDialog$Builder;->mWidth:I

    if-eqz v1, :cond_4

    .line 552
    invoke-static {v0, v1}, Lcom/hozon/widget/HudDialog;->access$600(Lcom/hozon/widget/HudDialog;I)Lcom/hozon/widget/HudDialog;

    .line 554
    :cond_4
    iget v1, p0, Lcom/hozon/widget/HudDialog$Builder;->mHeight:I

    if-eqz v1, :cond_5

    .line 555
    invoke-static {v0, v1}, Lcom/hozon/widget/HudDialog;->access$700(Lcom/hozon/widget/HudDialog;I)Lcom/hozon/widget/HudDialog;

    .line 557
    :cond_5
    iget v1, p0, Lcom/hozon/widget/HudDialog$Builder;->mWindowType:I

    invoke-static {v0, v1}, Lcom/hozon/widget/HudDialog;->access$800(Lcom/hozon/widget/HudDialog;I)Lcom/hozon/widget/HudDialog;

    move-result-object v1

    iget-boolean v2, p0, Lcom/hozon/widget/HudDialog$Builder;->isFullscreenCenter:Z

    invoke-static {v1, v2}, Lcom/hozon/widget/HudDialog;->access$900(Lcom/hozon/widget/HudDialog;Z)Lcom/hozon/widget/HudDialog;

    move-result-object v1

    iget-boolean v2, p0, Lcom/hozon/widget/HudDialog$Builder;->mOutsideTouchable:Z

    invoke-virtual {v1, v2}, Lcom/hozon/widget/HudDialog;->setOutSideCancelable(Z)Lcom/hozon/widget/HudDialog;

    return-object v0
.end method

.method public setFullscreenCenter(Z)Lcom/hozon/widget/HudDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fullscreenCenter"
        }
    .end annotation

    .line 514
    iput-boolean p1, p0, Lcom/hozon/widget/HudDialog$Builder;->isFullscreenCenter:Z

    return-object p0
.end method

.method public setHudType(I)Lcom/hozon/widget/HudDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hudType"
        }
    .end annotation

    .line 471
    iput p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mHudType:I

    return-object p0
.end method

.method public setIcon(I)Lcom/hozon/widget/HudDialog$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 454
    iget-object v0, p0, Lcom/hozon/widget/HudDialog$Builder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mIcon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)Lcom/hozon/widget/HudDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "drawable"
        }
    .end annotation

    .line 463
    iput-object p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mIcon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setMessage(I)Lcom/hozon/widget/HudDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 418
    iget-object v0, p0, Lcom/hozon/widget/HudDialog$Builder;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mMessage:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .line 409
    iput-object p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mMessage:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setOutSideCancelable(Z)Lcom/hozon/widget/HudDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "outSideCancelable"
        }
    .end annotation

    .line 532
    iput-boolean p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mOutsideTouchable:Z

    return-object p0
.end method

.method public setTitle(I)Lcom/hozon/widget/HudDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 445
    iget-object v0, p0, Lcom/hozon/widget/HudDialog$Builder;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 436
    iput-object p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setView(I)Lcom/hozon/widget/HudDialog$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutRes"
        }
    .end annotation

    .line 479
    iget-object v0, p0, Lcom/hozon/widget/HudDialog$Builder;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mView:Landroid/view/View;

    return-object p0
.end method

.method public setView(Landroid/view/View;)Lcom/hozon/widget/HudDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 487
    iput-object p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mView:Landroid/view/View;

    return-object p0
.end method

.method public setWindowTitle(Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 427
    iput-object p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mWindowTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setWindowType(I)Lcom/hozon/widget/HudDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowType"
        }
    .end annotation

    .line 524
    iput p1, p0, Lcom/hozon/widget/HudDialog$Builder;->mWindowType:I

    return-object p0
.end method
