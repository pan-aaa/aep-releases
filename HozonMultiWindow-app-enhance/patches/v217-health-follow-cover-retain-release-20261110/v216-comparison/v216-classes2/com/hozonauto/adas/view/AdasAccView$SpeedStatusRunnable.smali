.class Lcom/hozonauto/adas/view/AdasAccView$SpeedStatusRunnable;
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
    name = "SpeedStatusRunnable"
.end annotation


# instance fields
.field private bean:Lcom/hozonauto/adas/AlarmBean;

.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasAccView;


# direct methods
.method public constructor <init>(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 3

    .line 259
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView$SpeedStatusRunnable;->this$0:Lcom/hozonauto/adas/view/AdasAccView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 260
    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasAccView$SpeedStatusRunnable;->bean:Lcom/hozonauto/adas/AlarmBean;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 265
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView$SpeedStatusRunnable;->this$0:Lcom/hozonauto/adas/view/AdasAccView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasAccView$SpeedStatusRunnable;->bean:Lcom/hozonauto/adas/AlarmBean;

    invoke-static {v0, v1}, Lcom/hozonauto/adas/view/AdasAccView;->access$500(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method
