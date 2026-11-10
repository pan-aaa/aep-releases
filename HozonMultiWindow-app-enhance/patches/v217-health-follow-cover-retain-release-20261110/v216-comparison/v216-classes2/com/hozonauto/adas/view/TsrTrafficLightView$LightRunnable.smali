.class Lcom/hozonauto/adas/view/TsrTrafficLightView$LightRunnable;
.super Ljava/lang/Object;
.source "TsrTrafficLightView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/TsrTrafficLightView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LightRunnable"
.end annotation


# instance fields
.field private mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

.field final synthetic this$0:Lcom/hozonauto/adas/view/TsrTrafficLightView;


# direct methods
.method public constructor <init>(Lcom/hozonauto/adas/view/TsrTrafficLightView;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 3

    .line 71
    iput-object p1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView$LightRunnable;->this$0:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView$LightRunnable;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 77
    iget-object v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView$LightRunnable;->this$0:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView$LightRunnable;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v2, v1, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    iget v1, v1, Lcom/hozonauto/adas/AlarmBean;->instructValue1:I

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->setData(II)V

    return-void
.end method
