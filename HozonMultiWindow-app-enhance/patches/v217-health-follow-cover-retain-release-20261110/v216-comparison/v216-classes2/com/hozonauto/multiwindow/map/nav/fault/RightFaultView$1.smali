.class Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;
.super Ljava/lang/Object;
.source "RightFaultView.java"

# interfaces
.implements Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->onCreateView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)V
    .registers 2

    .line 83
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fontScaleChanged()V
    .registers 9

    .line 86
    invoke-static {}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->getInstance()Lcom/hozonauto/commonbase/utils/FontScaleManager;

    move-result-object v0

    const/4 v1, 0x4

    new-array v2, v1, [Landroid/widget/TextView;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    .line 87
    invoke-static {v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    const/4 v7, 0x3

    aput-object v3, v2, v7

    const v3, 0x7f06095d

    .line 86
    invoke-virtual {v0, v3, v2}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->setTextSize(I[Landroid/widget/TextView;)V

    .line 88
    invoke-static {}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->getInstance()Lcom/hozonauto/commonbase/utils/FontScaleManager;

    move-result-object v0

    new-array v1, v1, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    .line 89
    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    aput-object v2, v1, v4

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    aput-object v2, v1, v5

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    aput-object v2, v1, v6

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    aput-object v2, v1, v7

    const v2, 0x7f06095b

    .line 88
    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->setTextSize(I[Landroid/widget/TextView;)V

    return-void
.end method

.method public themeChanged()V
    .registers 1

    return-void
.end method
