.class Lcom/hozonauto/adas/view/AdasCcsView$LaneCCSShowRunnable;
.super Ljava/lang/Object;
.source "AdasCcsView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasCcsView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LaneCCSShowRunnable"
.end annotation


# instance fields
.field private alarmBean:Lcom/hozonauto/adas/AlarmBean;

.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasCcsView;


# direct methods
.method public constructor <init>(Lcom/hozonauto/adas/view/AdasCcsView;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 3

    .line 94
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView$LaneCCSShowRunnable;->this$0:Lcom/hozonauto/adas/view/AdasCcsView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasCcsView$LaneCCSShowRunnable;->alarmBean:Lcom/hozonauto/adas/AlarmBean;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 100
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView$LaneCCSShowRunnable;->this$0:Lcom/hozonauto/adas/view/AdasCcsView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasCcsView$LaneCCSShowRunnable;->alarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-static {v0, v1}, Lcom/hozonauto/adas/view/AdasCcsView;->access$000(Lcom/hozonauto/adas/view/AdasCcsView;Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method
