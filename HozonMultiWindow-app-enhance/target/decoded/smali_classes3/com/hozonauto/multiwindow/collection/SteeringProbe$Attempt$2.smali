.class Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt$2;
.super Ljava/lang/Object;
.source "SteeringProbe.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V
    .registers 2

    .line 59
    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt$2;->this$0:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 59
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt$2;->this$0:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    const-string v1, "connect_timeout"

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$100(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Ljava/lang/String;)V

    return-void
.end method
