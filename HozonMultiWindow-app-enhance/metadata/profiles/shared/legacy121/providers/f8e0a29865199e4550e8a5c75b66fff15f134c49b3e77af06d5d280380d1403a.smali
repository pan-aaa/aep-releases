.class Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$2;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerStopped()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 73
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$208()I

    .line 74
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$002(Z)Z

    .line 75
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$300()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v1

    if-eqz v1, :cond_39

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$300()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz v1, :cond_39

    .line 76
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$300()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-static {v1, v2, v3, v3, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    .line 77
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$300()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const-string v2, "type_speedlimit"

    const-string v4, "sl1;c=u;e=u"

    invoke-static {v1, v2, v4, v0, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$500(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    .line 78
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$300()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const-string v2, "type_accarrow"

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v4, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$500(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    .line 80
    :cond_39
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$600(Z)V

    .line 81
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$700()Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    .line 82
    move v1, v0

    :goto_45
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$800()[Z

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_61

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$800()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$900()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1000()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 83
    :cond_61
    move v1, v0

    :goto_62
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()[Z

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_72

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_62

    .line 84
    :cond_72
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1200()V

    .line 85
    return-void
.end method
