.class public final synthetic Landroid/car/hardware/power/-$$Lambda$CarPowerManager$OcodOGJnKRrwqzJK2haZpw0lWow;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field private final synthetic f$0:Landroid/car/hardware/power/CarPowerManager;


# direct methods
.method public synthetic constructor <init>(Landroid/car/hardware/power/CarPowerManager;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/car/hardware/power/-$$Lambda$CarPowerManager$OcodOGJnKRrwqzJK2haZpw0lWow;->f$0:Landroid/car/hardware/power/CarPowerManager;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Landroid/car/hardware/power/-$$Lambda$CarPowerManager$OcodOGJnKRrwqzJK2haZpw0lWow;->f$0:Landroid/car/hardware/power/CarPowerManager;

    check-cast p1, Ljava/lang/Void;

    check-cast p2, Ljava/lang/Throwable;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/power/CarPowerManager;->lambda$updateFutureLocked$0$CarPowerManager(Ljava/lang/Void;Ljava/lang/Throwable;)V

    return-void
.end method
