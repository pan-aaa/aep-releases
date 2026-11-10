.class Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;
.super Ljava/lang/Object;
.source "AdasNnpView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasNnpView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PilotNnpStateRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasNnpView;


# direct methods
.method private constructor <init>(Lcom/hozonauto/adas/view/AdasNnpView;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;->this$0:Lcom/hozonauto/adas/view/AdasNnpView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/adas/view/AdasNnpView;Lcom/hozonauto/adas/view/AdasNnpView$1;)V
    .registers 3

    .line 94
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;-><init>(Lcom/hozonauto/adas/view/AdasNnpView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 97
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;->this$0:Lcom/hozonauto/adas/view/AdasNnpView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasNnpView;->access$100(Lcom/hozonauto/adas/view/AdasNnpView;)V

    return-void
.end method
