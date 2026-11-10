.class Lcom/hozonauto/adas/view/AdasAccView$AccStateRunnable;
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
    name = "AccStateRunnable"
.end annotation


# instance fields
.field private mStateValue:I

.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasAccView;


# direct methods
.method public constructor <init>(Lcom/hozonauto/adas/view/AdasAccView;I)V
    .registers 3

    .line 219
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView$AccStateRunnable;->this$0:Lcom/hozonauto/adas/view/AdasAccView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 220
    iput p2, p0, Lcom/hozonauto/adas/view/AdasAccView$AccStateRunnable;->mStateValue:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 225
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView$AccStateRunnable;->this$0:Lcom/hozonauto/adas/view/AdasAccView;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasAccView$AccStateRunnable;->mStateValue:I

    invoke-static {v0, v1}, Lcom/hozonauto/adas/view/AdasAccView;->access$200(Lcom/hozonauto/adas/view/AdasAccView;I)V

    return-void
.end method
