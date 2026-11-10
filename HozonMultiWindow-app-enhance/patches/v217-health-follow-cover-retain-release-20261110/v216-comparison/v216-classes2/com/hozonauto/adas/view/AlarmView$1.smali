.class Lcom/hozonauto/adas/view/AlarmView$1;
.super Ljava/lang/Object;
.source "AlarmView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/adas/view/AlarmView;->delayedShowMapFull()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AlarmView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AlarmView;)V
    .registers 2

    .line 238
    iput-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$1;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 241
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView$1;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AlarmView;->access$200(Lcom/hozonauto/adas/view/AlarmView;)V

    return-void
.end method
