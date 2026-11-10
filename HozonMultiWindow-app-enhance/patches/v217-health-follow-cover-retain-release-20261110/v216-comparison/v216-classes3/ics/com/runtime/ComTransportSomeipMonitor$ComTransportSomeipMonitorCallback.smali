.class public Lics/com/runtime/ComTransportSomeipMonitor$ComTransportSomeipMonitorCallback;
.super Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitorCallback$Stub;
.source "ComTransportSomeipMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lics/com/runtime/ComTransportSomeipMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ComTransportSomeipMonitorCallback"
.end annotation


# instance fields
.field private m_callback:Lics/com/runtime/FindHandleCallback;

.field final synthetic this$0:Lics/com/runtime/ComTransportSomeipMonitor;


# direct methods
.method public constructor <init>(Lics/com/runtime/ComTransportSomeipMonitor;Lics/com/runtime/FindHandleCallback;)V
    .registers 3

    .line 72
    iput-object p1, p0, Lics/com/runtime/ComTransportSomeipMonitor$ComTransportSomeipMonitorCallback;->this$0:Lics/com/runtime/ComTransportSomeipMonitor;

    invoke-direct {p0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitorCallback$Stub;-><init>()V

    const/4 p1, 0x0

    .line 70
    iput-object p1, p0, Lics/com/runtime/ComTransportSomeipMonitor$ComTransportSomeipMonitorCallback;->m_callback:Lics/com/runtime/FindHandleCallback;

    .line 73
    iput-object p2, p0, Lics/com/runtime/ComTransportSomeipMonitor$ComTransportSomeipMonitorCallback;->m_callback:Lics/com/runtime/FindHandleCallback;

    return-void
.end method


# virtual methods
.method public onChanged(Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 78
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    .line 79
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 80
    iget-object p2, p0, Lics/com/runtime/ComTransportSomeipMonitor$ComTransportSomeipMonitorCallback;->m_callback:Lics/com/runtime/FindHandleCallback;

    if-eqz p2, :cond_11

    .line 81
    invoke-interface {p2, p1}, Lics/com/runtime/FindHandleCallback;->onChanged([Ljava/lang/String;)V

    goto :goto_1a

    .line 83
    :cond_11
    invoke-static {}, Lics/com/runtime/ComTransportSomeipMonitor;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, " ComTransportSomeipMonitor onChanged() no callback!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1a
    return-void
.end method
