.class Lcom/hozon/widget/Toggle$2;
.super Ljava/lang/Object;
.source "Toggle.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/Toggle;->setSelectedPosition(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/Toggle;

.field final synthetic val$selectedPosition:I


# direct methods
.method constructor <init>(Lcom/hozon/widget/Toggle;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$selectedPosition"
        }
    .end annotation

    .line 841
    iput-object p1, p0, Lcom/hozon/widget/Toggle$2;->this$0:Lcom/hozon/widget/Toggle;

    iput p2, p0, Lcom/hozon/widget/Toggle$2;->val$selectedPosition:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 844
    iget-object v0, p0, Lcom/hozon/widget/Toggle$2;->this$0:Lcom/hozon/widget/Toggle;

    iget v1, p0, Lcom/hozon/widget/Toggle$2;->val$selectedPosition:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/hozon/widget/Toggle;->access$000(Lcom/hozon/widget/Toggle;IIZ)V

    return-void
.end method
