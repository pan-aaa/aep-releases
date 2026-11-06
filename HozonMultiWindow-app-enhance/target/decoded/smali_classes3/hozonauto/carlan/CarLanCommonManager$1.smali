.class Lhozonauto/carlan/CarLanCommonManager$1;
.super Lhozonauto/carlan/ICommonCallback$Stub;
.source "CarLanCommonManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhozonauto/carlan/CarLanCommonManager;->registerListener(ILhozonauto/carlan/CarLanCommonManager$CarLanCommonListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhozonauto/carlan/CarLanCommonManager;


# direct methods
.method constructor <init>(Lhozonauto/carlan/CarLanCommonManager;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lhozonauto/carlan/CarLanCommonManager$1;->this$0:Lhozonauto/carlan/CarLanCommonManager;

    invoke-direct {p0}, Lhozonauto/carlan/ICommonCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageChanged(Lhozonauto/carlan/CommonMessage;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lhozonauto/carlan/CarLanCommonManager$1;->this$0:Lhozonauto/carlan/CarLanCommonManager;

    invoke-static {v0, p1}, Lhozonauto/carlan/CarLanCommonManager;->access$000(Lhozonauto/carlan/CarLanCommonManager;Lhozonauto/carlan/CommonMessage;)V

    return-void
.end method
