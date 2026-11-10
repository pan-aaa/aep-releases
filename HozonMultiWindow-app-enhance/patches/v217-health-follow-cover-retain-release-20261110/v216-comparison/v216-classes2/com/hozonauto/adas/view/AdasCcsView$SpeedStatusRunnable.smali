.class Lcom/hozonauto/adas/view/AdasCcsView$SpeedStatusRunnable;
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
    name = "SpeedStatusRunnable"
.end annotation


# instance fields
.field private bean:Lcom/hozonauto/adas/AlarmBean;

.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasCcsView;


# direct methods
.method public constructor <init>(Lcom/hozonauto/adas/view/AdasCcsView;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 3

    .line 221
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView$SpeedStatusRunnable;->this$0:Lcom/hozonauto/adas/view/AdasCcsView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 222
    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasCcsView$SpeedStatusRunnable;->bean:Lcom/hozonauto/adas/AlarmBean;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 227
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView$SpeedStatusRunnable;->this$0:Lcom/hozonauto/adas/view/AdasCcsView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasCcsView$SpeedStatusRunnable;->bean:Lcom/hozonauto/adas/AlarmBean;

    invoke-static {v0, v1}, Lcom/hozonauto/adas/view/AdasCcsView;->access$400(Lcom/hozonauto/adas/view/AdasCcsView;Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method
