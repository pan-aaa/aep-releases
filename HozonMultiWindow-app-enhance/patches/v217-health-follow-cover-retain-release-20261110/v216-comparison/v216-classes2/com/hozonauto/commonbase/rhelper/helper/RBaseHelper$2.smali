.class Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper$2;
.super Ljava/lang/Object;
.source "RBaseHelper.java"

# interfaces
.implements Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager$ClipPathCreator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->initClip()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;)V
    .registers 2

    .line 611
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper$2;->this$0:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createClipPath(II)Landroid/graphics/Path;
    .registers 6

    .line 614
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 615
    new-instance v1, Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper$2;->this$0:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    invoke-static {p1}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->access$000(Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;)[F

    move-result-object p1

    sget-object p2, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, p1, p2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    return-object v0
.end method
