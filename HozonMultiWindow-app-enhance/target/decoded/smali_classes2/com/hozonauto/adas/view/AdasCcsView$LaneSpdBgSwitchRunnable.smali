.class Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;
.super Ljava/lang/Object;
.source "AdasCcsView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasCcsView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LaneSpdBgSwitchRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasCcsView;


# direct methods
.method private constructor <init>(Lcom/hozonauto/adas/view/AdasCcsView;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;->this$0:Lcom/hozonauto/adas/view/AdasCcsView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/adas/view/AdasCcsView;Lcom/hozonauto/adas/view/AdasCcsView$1;)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;-><init>(Lcom/hozonauto/adas/view/AdasCcsView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;->this$0:Lcom/hozonauto/adas/view/AdasCcsView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasCcsView;->access$100(Lcom/hozonauto/adas/view/AdasCcsView;)V

    return-void
.end method
