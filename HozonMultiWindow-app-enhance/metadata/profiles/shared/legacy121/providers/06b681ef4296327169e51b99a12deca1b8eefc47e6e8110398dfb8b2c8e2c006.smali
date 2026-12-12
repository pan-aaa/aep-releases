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

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 151
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$108()I

    .line 152
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$002(Z)Z

    .line 153
    :try_start_7
    const-string v1, "sr_conn"

    const-string v2, "manager_stopped"

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$100()I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$200(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_13

    goto :goto_14

    :catchall_13
    move-exception v1

    .line 154
    :goto_14
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v1

    if-eqz v1, :cond_46

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz v1, :cond_46

    .line 155
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-static {v1, v2, v3, v3, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$500(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    .line 156
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const-string v2, "type_speedlimit"

    const-string v4, "sl1;c=u;e=u"

    invoke-static {v1, v2, v4, v0, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$600(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    .line 157
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const-string v2, "type_accarrow"

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v4, v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$600(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IZ)Z

    .line 159
    :cond_46
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$700(Z)V

    .line 160
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$800()Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    .line 161
    move v1, v0

    :goto_52
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$900()[Z

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_6e

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$900()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1000()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_52

    .line 162
    :cond_6e
    move v1, v0

    :goto_6f
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1200()[Z

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_7f

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1200()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_6f

    .line 163
    :cond_7f
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1300()V

    .line 164
    return-void
.end method
