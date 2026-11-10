.class Lcom/hozonauto/adas/view/AdasAccView$LaneAccShowRunnable;
.super Ljava/lang/Object;
.source "AdasAccView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasAccView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LaneAccShowRunnable"
.end annotation


# instance fields
.field private alarmBean:Lcom/hozonauto/adas/AlarmBean;

.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasAccView;


# direct methods
.method public constructor <init>(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 3

    .line 103
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView$LaneAccShowRunnable;->this$0:Lcom/hozonauto/adas/view/AdasAccView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasAccView$LaneAccShowRunnable;->alarmBean:Lcom/hozonauto/adas/AlarmBean;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 109
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView$LaneAccShowRunnable;->this$0:Lcom/hozonauto/adas/view/AdasAccView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasAccView$LaneAccShowRunnable;->alarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-static {v0, v1}, Lcom/hozonauto/adas/view/AdasAccView;->access$000(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method
