.class public final synthetic Landroid/car/vms/-$$Lambda$VmsClientManager$gQvIX4HpwUP0enZIjCLAFH_WyuM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Landroid/car/vms/VmsClientManager$VmsClientCallback;

.field private final synthetic f$1:Landroid/car/vms/VmsClient;

.field private final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Landroid/car/vms/VmsClientManager$VmsClientCallback;Landroid/car/vms/VmsClient;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/car/vms/-$$Lambda$VmsClientManager$gQvIX4HpwUP0enZIjCLAFH_WyuM;->f$0:Landroid/car/vms/VmsClientManager$VmsClientCallback;

    iput-object p2, p0, Landroid/car/vms/-$$Lambda$VmsClientManager$gQvIX4HpwUP0enZIjCLAFH_WyuM;->f$1:Landroid/car/vms/VmsClient;

    iput-boolean p3, p0, Landroid/car/vms/-$$Lambda$VmsClientManager$gQvIX4HpwUP0enZIjCLAFH_WyuM;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Landroid/car/vms/-$$Lambda$VmsClientManager$gQvIX4HpwUP0enZIjCLAFH_WyuM;->f$0:Landroid/car/vms/VmsClientManager$VmsClientCallback;

    iget-object v1, p0, Landroid/car/vms/-$$Lambda$VmsClientManager$gQvIX4HpwUP0enZIjCLAFH_WyuM;->f$1:Landroid/car/vms/VmsClient;

    iget-boolean v2, p0, Landroid/car/vms/-$$Lambda$VmsClientManager$gQvIX4HpwUP0enZIjCLAFH_WyuM;->f$2:Z

    invoke-static {v0, v1, v2}, Landroid/car/vms/VmsClientManager;->lambda$registerVmsClientCallback$0(Landroid/car/vms/VmsClientManager$VmsClientCallback;Landroid/car/vms/VmsClient;Z)V

    return-void
.end method
