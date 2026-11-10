.class Lcom/hozonauto/adas/view/AdasCcsView$CCSStateRunnable;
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
    name = "CCSStateRunnable"
.end annotation


# instance fields
.field private mStateValue:I

.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasCcsView;


# direct methods
.method public constructor <init>(Lcom/hozonauto/adas/view/AdasCcsView;I)V
    .registers 3

    .line 207
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView$CCSStateRunnable;->this$0:Lcom/hozonauto/adas/view/AdasCcsView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 208
    iput p2, p0, Lcom/hozonauto/adas/view/AdasCcsView$CCSStateRunnable;->mStateValue:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 213
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView$CCSStateRunnable;->this$0:Lcom/hozonauto/adas/view/AdasCcsView;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasCcsView$CCSStateRunnable;->mStateValue:I

    invoke-static {v0, v1}, Lcom/hozonauto/adas/view/AdasCcsView;->access$300(Lcom/hozonauto/adas/view/AdasCcsView;I)V

    return-void
.end method
