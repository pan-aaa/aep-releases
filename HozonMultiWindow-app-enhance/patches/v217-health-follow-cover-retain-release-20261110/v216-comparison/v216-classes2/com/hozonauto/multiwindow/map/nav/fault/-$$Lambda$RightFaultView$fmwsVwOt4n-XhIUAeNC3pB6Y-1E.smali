.class public final synthetic Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$fmwsVwOt4n-XhIUAeNC3pB6Y-1E;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

.field private final synthetic f$1:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$fmwsVwOt4n-XhIUAeNC3pB6Y-1E;->f$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$fmwsVwOt4n-XhIUAeNC3pB6Y-1E;->f$1:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$fmwsVwOt4n-XhIUAeNC3pB6Y-1E;->f$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$fmwsVwOt4n-XhIUAeNC3pB6Y-1E;->f$1:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->lambda$updateCarCoverStatus$1$RightFaultView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method
