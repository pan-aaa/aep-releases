.class Lhozonauto/carlan/CarLan$1;
.super Ljava/lang/Object;
.source "CarLan.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/CarLan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhozonauto/carlan/CarLan;


# direct methods
.method constructor <init>(Lhozonauto/carlan/CarLan;)V
    .registers 2

    .line 101
    iput-object p1, p0, Lhozonauto/carlan/CarLan$1;->this$0:Lhozonauto/carlan/CarLan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 104
    iget-object v0, p0, Lhozonauto/carlan/CarLan$1;->this$0:Lhozonauto/carlan/CarLan;

    invoke-static {v0}, Lhozonauto/carlan/CarLan;->access$000(Lhozonauto/carlan/CarLan;)V

    return-void
.end method
