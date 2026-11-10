.class Lcom/hozonauto/adas/view/NavRoadSpeedLimitView$RoadSpeedLimitShowRunnable;
.super Ljava/lang/Object;
.source "NavRoadSpeedLimitView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RoadSpeedLimitShowRunnable"
.end annotation


# instance fields
.field private alarmBean:Lcom/hozonauto/adas/AlarmBean;

.field final synthetic this$0:Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;


# direct methods
.method public constructor <init>(Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 3

    .line 46
    iput-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView$RoadSpeedLimitShowRunnable;->this$0:Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p2, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView$RoadSpeedLimitShowRunnable;->alarmBean:Lcom/hozonauto/adas/AlarmBean;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 56
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView$RoadSpeedLimitShowRunnable;->this$0:Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView$RoadSpeedLimitShowRunnable;->alarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-static {v0, v1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->access$000(Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method
