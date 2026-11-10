.class Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$1;
.super Ljava/lang/Object;
.source "HzVerticalTabLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->onLayout(ZIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 215
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 218
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$700(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)I

    move-result v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/hozonauto/widget/tablayout/HzPageChangeListener;->onPageSelected(IZ)V

    return-void
.end method
