.class Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$1;
.super Ljava/lang/Object;
.source "HzFixedTabLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->onLayout(ZIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 301
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 304
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$700(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$600(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)I

    move-result v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/hozonauto/widget/tablayout/HzPageChangeListener;->onPageSelected(IZ)V

    return-void
.end method
