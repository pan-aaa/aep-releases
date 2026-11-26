.class Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt$1;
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

    .line 58
    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt$1;->this$0:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 58
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt$1;->this$0:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$000(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    return-void
.end method
