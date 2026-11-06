.class Lcom/hozon/widget/AppMenu$PagerAdapterObserver;
.super Landroid/database/DataSetObserver;
.source "AppMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/AppMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PagerAdapterObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/AppMenu;


# direct methods
.method constructor <init>(Lcom/hozon/widget/AppMenu;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 328
    iput-object p1, p0, Lcom/hozon/widget/AppMenu$PagerAdapterObserver;->this$0:Lcom/hozon/widget/AppMenu;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 333
    iget-object v0, p0, Lcom/hozon/widget/AppMenu$PagerAdapterObserver;->this$0:Lcom/hozon/widget/AppMenu;

    invoke-virtual {v0}, Lcom/hozon/widget/AppMenu;->populateFromPagerAdapter()V

    return-void
.end method

.method public onInvalidated()V
    .locals 1

    .line 338
    iget-object v0, p0, Lcom/hozon/widget/AppMenu$PagerAdapterObserver;->this$0:Lcom/hozon/widget/AppMenu;

    invoke-virtual {v0}, Lcom/hozon/widget/AppMenu;->populateFromPagerAdapter()V

    return-void
.end method
