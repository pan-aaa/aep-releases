.class Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;
.super Ljava/lang/Object;
.source "AlarmView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AlarmView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlarmRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AlarmView;


# direct methods
.method private constructor <init>(Lcom/hozonauto/adas/view/AlarmView;)V
    .registers 2

    .line 140
    iput-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/adas/view/AlarmView;Lcom/hozonauto/adas/view/AlarmView$1;)V
    .registers 3

    .line 140
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;-><init>(Lcom/hozonauto/adas/view/AlarmView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 144
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AlarmView;->access$100(Lcom/hozonauto/adas/view/AlarmView;)V

    return-void
.end method
