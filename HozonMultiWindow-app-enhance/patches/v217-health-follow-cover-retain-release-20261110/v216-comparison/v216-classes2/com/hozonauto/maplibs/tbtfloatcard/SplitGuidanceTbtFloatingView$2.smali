.class Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$2;
.super Ljava/lang/Object;
.source "SplitGuidanceTbtFloatingView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;


# direct methods
.method constructor <init>(Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;)V
    .registers 2

    .line 150
    iput-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$2;->this$0:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 153
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$2;->this$0:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->getTbtDisplayDuration()J

    move-result-wide v0

    const-string v2, "\u70b9\u51fb\u5f39\u7a97\u5207\u56de\u5bfc\u822a"

    invoke-virtual {p1, v2, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->sendTbtFloatingClose(Ljava/lang/String;J)V

    .line 154
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$2;->this$0:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

    invoke-static {p1}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->access$100(Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;)V

    .line 155
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$2;->this$0:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/maplibs/utils/Utils;->startMap(Landroid/content/Context;)V

    return-void
.end method
