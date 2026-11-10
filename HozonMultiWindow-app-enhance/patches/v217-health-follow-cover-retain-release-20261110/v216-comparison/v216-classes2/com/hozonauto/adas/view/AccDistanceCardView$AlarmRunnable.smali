.class Lcom/hozonauto/adas/view/AccDistanceCardView$AlarmRunnable;
.super Ljava/lang/Object;
.source "AccDistanceCardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AccDistanceCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlarmRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AccDistanceCardView;


# direct methods
.method private constructor <init>(Lcom/hozonauto/adas/view/AccDistanceCardView;)V
    .registers 2

    .line 71
    iput-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceCardView$AlarmRunnable;->this$0:Lcom/hozonauto/adas/view/AccDistanceCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/adas/view/AccDistanceCardView;Lcom/hozonauto/adas/view/AccDistanceCardView$1;)V
    .registers 3

    .line 71
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AccDistanceCardView$AlarmRunnable;-><init>(Lcom/hozonauto/adas/view/AccDistanceCardView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/hozonauto/adas/view/AccDistanceCardView$AlarmRunnable;->this$0:Lcom/hozonauto/adas/view/AccDistanceCardView;

    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AccDistanceCardView;->updateViewBg()V

    return-void
.end method
