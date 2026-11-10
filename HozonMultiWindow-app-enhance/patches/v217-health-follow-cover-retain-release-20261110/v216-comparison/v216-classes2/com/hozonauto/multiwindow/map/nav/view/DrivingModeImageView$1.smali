.class Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView$1;
.super Ljava/lang/Object;
.source "DrivingModeImageView.java"

# interfaces
.implements Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;)V
    .registers 2

    .line 40
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fontScaleChanged()V
    .registers 4

    .line 43
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060941

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method public themeChanged()V
    .registers 1

    return-void
.end method
