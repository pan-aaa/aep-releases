.class Lhozonauto/carlan/CarLan$2;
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

    .line 108
    iput-object p1, p0, Lhozonauto/carlan/CarLan$2;->this$0:Lhozonauto/carlan/CarLan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 111
    iget-object v0, p0, Lhozonauto/carlan/CarLan$2;->this$0:Lhozonauto/carlan/CarLan;

    invoke-static {v0}, Lhozonauto/carlan/CarLan;->access$100(Lhozonauto/carlan/CarLan;)Landroid/content/ServiceConnection;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.hozonauto.carlanservice"

    const-string v3, "com.hozonauto.carlanservice.CarLanService"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Landroid/content/ServiceConnection;->onServiceDisconnected(Landroid/content/ComponentName;)V

    return-void
.end method
