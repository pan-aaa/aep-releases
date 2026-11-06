.class Lcom/hozon/widget/SearchView$2;
.super Ljava/lang/Object;
.source "SearchView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/SearchView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/SearchView;


# direct methods
.method constructor <init>(Lcom/hozon/widget/SearchView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 196
    iput-object p1, p0, Lcom/hozon/widget/SearchView$2;->this$0:Lcom/hozon/widget/SearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 198
    iget-object v0, p0, Lcom/hozon/widget/SearchView$2;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$100(Lcom/hozon/widget/SearchView;)Lcom/hozon/widget/CursorAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/SearchView$2;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$100(Lcom/hozon/widget/SearchView;)Lcom/hozon/widget/CursorAdapter;

    move-result-object v0

    instance-of v0, v0, Lcom/hozon/widget/SuggestionsAdapter;

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lcom/hozon/widget/SearchView$2;->this$0:Lcom/hozon/widget/SearchView;

    invoke-static {v0}, Lcom/hozon/widget/SearchView;->access$100(Lcom/hozon/widget/SearchView;)Lcom/hozon/widget/CursorAdapter;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozon/widget/CursorAdapter;->changeCursor(Landroid/database/Cursor;)V

    :cond_0
    return-void
.end method
