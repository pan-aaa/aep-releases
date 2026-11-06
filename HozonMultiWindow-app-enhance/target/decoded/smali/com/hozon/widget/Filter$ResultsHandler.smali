.class Lcom/hozon/widget/Filter$ResultsHandler;
.super Landroid/os/Handler;
.source "Filter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/Filter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ResultsHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/Filter;


# direct methods
.method private constructor <init>(Lcom/hozon/widget/Filter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 265
    iput-object p1, p0, Lcom/hozon/widget/Filter$ResultsHandler;->this$0:Lcom/hozon/widget/Filter;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/Filter;Lcom/hozon/widget/Filter$1;)V
    .locals 0

    .line 265
    invoke-direct {p0, p1}, Lcom/hozon/widget/Filter$ResultsHandler;-><init>(Lcom/hozon/widget/Filter;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msg"
        }
    .end annotation

    .line 278
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/hozon/widget/Filter$RequestArguments;

    .line 280
    iget-object v0, p0, Lcom/hozon/widget/Filter$ResultsHandler;->this$0:Lcom/hozon/widget/Filter;

    iget-object v1, p1, Lcom/hozon/widget/Filter$RequestArguments;->constraint:Ljava/lang/CharSequence;

    iget-object v2, p1, Lcom/hozon/widget/Filter$RequestArguments;->results:Lcom/hozon/widget/Filter$FilterResults;

    invoke-virtual {v0, v1, v2}, Lcom/hozon/widget/Filter;->publishResults(Ljava/lang/CharSequence;Lcom/hozon/widget/Filter$FilterResults;)V

    .line 281
    iget-object v0, p1, Lcom/hozon/widget/Filter$RequestArguments;->listener:Lcom/hozon/widget/Filter$FilterListener;

    if-eqz v0, :cond_1

    .line 282
    iget-object v0, p1, Lcom/hozon/widget/Filter$RequestArguments;->results:Lcom/hozon/widget/Filter$FilterResults;

    if-eqz v0, :cond_0

    iget v0, v0, Lcom/hozon/widget/Filter$FilterResults;->count:I

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    .line 283
    :goto_0
    iget-object p1, p1, Lcom/hozon/widget/Filter$RequestArguments;->listener:Lcom/hozon/widget/Filter$FilterListener;

    invoke-interface {p1, v0}, Lcom/hozon/widget/Filter$FilterListener;->onFilterComplete(I)V

    :cond_1
    return-void
.end method
