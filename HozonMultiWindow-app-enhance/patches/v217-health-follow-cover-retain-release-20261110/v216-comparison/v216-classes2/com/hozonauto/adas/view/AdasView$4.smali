.class Lcom/hozonauto/adas/view/AdasView$4;
.super Ljava/lang/Object;
.source "AdasView.java"

# interfaces
.implements Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasView;)V
    .registers 2

    .line 270
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFaultShow(Z)V
    .registers 2

    return-void
.end method

.method public onSRCardExpandStatusChanged(ZZ)V
    .registers 4

    .line 316
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0, p1, p2}, Lcom/hozonauto/adas/view/AdasView;->access$700(Lcom/hozonauto/adas/view/AdasView;ZZ)V

    return-void
.end method

.method public onTbtShow(Z)V
    .registers 4

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mCardShowListener onTbtShow:isShow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",mIsSmallCard="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v1}, Lcom/hozonauto/adas/view/AdasView;->access$200(Lcom/hozonauto/adas/view/AdasView;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_AdasView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasTsrLight:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 275
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v1

    if-eqz v1, :cond_65

    .line 276
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v1}, Lcom/hozonauto/adas/view/AdasView;->access$200(Lcom/hozonauto/adas/view/AdasView;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 277
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/hozonauto/adas/R$dimen;->px_21:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_91

    .line 279
    :cond_50
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz p1, :cond_5b

    sget p1, Lcom/hozonauto/adas/R$dimen;->px_98:I

    goto :goto_5d

    :cond_5b
    sget p1, Lcom/hozonauto/adas/R$dimen;->px_21:I

    :goto_5d
    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_91

    .line 282
    :cond_65
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v1}, Lcom/hozonauto/adas/view/AdasView;->access$600(Lcom/hozonauto/adas/view/AdasView;)Z

    move-result v1

    if-eqz v1, :cond_7d

    .line 283
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/hozonauto/adas/R$dimen;->px_30:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_91

    .line 285
    :cond_7d
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz p1, :cond_88

    sget p1, Lcom/hozonauto/adas/R$dimen;->px_72:I

    goto :goto_8a

    :cond_88
    sget p1, Lcom/hozonauto/adas/R$dimen;->px_30:I

    :goto_8a
    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 288
    :goto_91
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasTsrLight:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public onTrafficLightShow(ZZ)V
    .registers 5

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mCardShowListener onTrafficLightShow isNeedShow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",isSmallCard="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_AdasView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_2e

    .line 299
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasTsrLight:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    :cond_2e
    if-eqz p1, :cond_91

    .line 302
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasTsrLight:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    invoke-virtual {p1}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->isTsrLightShow()Z

    move-result p1

    if-eqz p1, :cond_91

    .line 303
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasTsrLight:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 304
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasTsrLight:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz p2, :cond_6a

    .line 306
    iget-object p2, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/hozonauto/adas/R$dimen;->px_21:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_86

    .line 308
    :cond_6a
    iget-object p2, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isTbtShow()Z

    move-result v0

    if-eqz v0, :cond_7d

    sget v0, Lcom/hozonauto/adas/R$dimen;->px_98:I

    goto :goto_7f

    :cond_7d
    sget v0, Lcom/hozonauto/adas/R$dimen;->px_21:I

    :goto_7f
    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 310
    :goto_86
    iget-object p2, p0, Lcom/hozonauto/adas/view/AdasView$4;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {p2}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasTsrLight:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_91
    return-void
.end method
