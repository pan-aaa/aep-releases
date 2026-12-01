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

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 55
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$208()I

    .line 56
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$002(Z)Z

    .line 57
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$300(Z)V

    .line 58
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    .line 59
    move v1, v0

    :goto_13
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$500()[Z

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_2f

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$500()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$600()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$700()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 60
    :cond_2f
    move v1, v0

    :goto_30
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$800()[Z

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_40

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$800()[Z

    move-result-object v2

    aput-boolean v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    .line 61
    :cond_40
    return-void
.end method
