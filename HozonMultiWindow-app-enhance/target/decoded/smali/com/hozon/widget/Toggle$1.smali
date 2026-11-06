.class Lcom/hozon/widget/Toggle$1;
.super Ljava/lang/Object;
.source "Toggle.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/Toggle;->delayInitItem()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/Toggle;


# direct methods
.method constructor <init>(Lcom/hozon/widget/Toggle;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 383
    iput-object p1, p0, Lcom/hozon/widget/Toggle$1;->this$0:Lcom/hozon/widget/Toggle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 386
    iget-object v0, p0, Lcom/hozon/widget/Toggle$1;->this$0:Lcom/hozon/widget/Toggle;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getMeasuredWidth()I

    move-result v0

    .line 387
    iget-object v1, p0, Lcom/hozon/widget/Toggle$1;->this$0:Lcom/hozon/widget/Toggle;

    invoke-virtual {v1, v0}, Lcom/hozon/widget/Toggle;->setToggleWidth(I)V

    return-void
.end method
