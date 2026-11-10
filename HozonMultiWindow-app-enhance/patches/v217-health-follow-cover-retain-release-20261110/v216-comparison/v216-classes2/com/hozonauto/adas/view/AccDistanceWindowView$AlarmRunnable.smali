.class Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;
.super Ljava/lang/Object;
.source "AccDistanceWindowView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AccDistanceWindowView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlarmRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AccDistanceWindowView;


# direct methods
.method private constructor <init>(Lcom/hozonauto/adas/view/AccDistanceWindowView;)V
    .registers 2

    .line 76
    iput-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;->this$0:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/adas/view/AccDistanceWindowView;Lcom/hozonauto/adas/view/AccDistanceWindowView$1;)V
    .registers 3

    .line 76
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;-><init>(Lcom/hozonauto/adas/view/AccDistanceWindowView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 80
    iget-object v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;->this$0:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AccDistanceWindowView;->updateViewBg()V

    return-void
.end method
