.class Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;
.super Ljava/lang/Object;
.source "AdasAccView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasAccView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AccMaxRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasAccView;


# direct methods
.method private constructor <init>(Lcom/hozonauto/adas/view/AdasAccView;)V
    .registers 2

    .line 236
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;->this$0:Lcom/hozonauto/adas/view/AdasAccView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/view/AdasAccView$1;)V
    .registers 3

    .line 236
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;-><init>(Lcom/hozonauto/adas/view/AdasAccView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 240
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;->this$0:Lcom/hozonauto/adas/view/AdasAccView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasAccView;->access$400(Lcom/hozonauto/adas/view/AdasAccView;)V

    return-void
.end method
