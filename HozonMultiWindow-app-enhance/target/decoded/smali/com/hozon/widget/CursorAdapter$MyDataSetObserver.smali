.class Lcom/hozon/widget/CursorAdapter$MyDataSetObserver;
.super Landroid/database/DataSetObserver;
.source "CursorAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/CursorAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyDataSetObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/CursorAdapter;


# direct methods
.method private constructor <init>(Lcom/hozon/widget/CursorAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 516
    iput-object p1, p0, Lcom/hozon/widget/CursorAdapter$MyDataSetObserver;->this$0:Lcom/hozon/widget/CursorAdapter;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/CursorAdapter;Lcom/hozon/widget/CursorAdapter$1;)V
    .locals 0

    .line 516
    invoke-direct {p0, p1}, Lcom/hozon/widget/CursorAdapter$MyDataSetObserver;-><init>(Lcom/hozon/widget/CursorAdapter;)V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 2

    .line 519
    iget-object v0, p0, Lcom/hozon/widget/CursorAdapter$MyDataSetObserver;->this$0:Lcom/hozon/widget/CursorAdapter;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/hozon/widget/CursorAdapter;->mDataValid:Z

    .line 520
    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public onInvalidated()V
    .locals 2

    .line 525
    iget-object v0, p0, Lcom/hozon/widget/CursorAdapter$MyDataSetObserver;->this$0:Lcom/hozon/widget/CursorAdapter;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozon/widget/CursorAdapter;->mDataValid:Z

    .line 526
    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetInvalidated()V

    return-void
.end method
