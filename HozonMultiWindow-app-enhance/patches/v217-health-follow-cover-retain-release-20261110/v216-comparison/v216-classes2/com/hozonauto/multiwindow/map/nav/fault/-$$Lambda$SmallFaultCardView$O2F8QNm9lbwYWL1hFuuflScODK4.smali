.class public final synthetic Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$SmallFaultCardView$O2F8QNm9lbwYWL1hFuuflScODK4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

.field private final synthetic f$1:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$SmallFaultCardView$O2F8QNm9lbwYWL1hFuuflScODK4;->f$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$SmallFaultCardView$O2F8QNm9lbwYWL1hFuuflScODK4;->f$1:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$SmallFaultCardView$O2F8QNm9lbwYWL1hFuuflScODK4;->f$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$SmallFaultCardView$O2F8QNm9lbwYWL1hFuuflScODK4;->f$1:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->lambda$updateCarSeatStatus$2$SmallFaultCardView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method
