.class Lcom/hozonauto/widget/list/SeekbarListItemView$2;
.super Ljava/lang/Object;
.source "SeekbarListItemView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/list/SeekbarListItemView;->setRightIconClickListener(Landroid/view/View$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/list/SeekbarListItemView;

.field final synthetic val$listener:Landroid/view/View$OnClickListener;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/list/SeekbarListItemView;Landroid/view/View$OnClickListener;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$listener"
        }
    .end annotation

    .line 249
    iput-object p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView$2;->this$0:Lcom/hozonauto/widget/list/SeekbarListItemView;

    iput-object p2, p0, Lcom/hozonauto/widget/list/SeekbarListItemView$2;->val$listener:Landroid/view/View$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 252
    iget-object p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView$2;->val$listener:Landroid/view/View$OnClickListener;

    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView$2;->this$0:Lcom/hozonauto/widget/list/SeekbarListItemView;

    invoke-static {v0}, Lcom/hozonauto/widget/list/SeekbarListItemView;->access$100(Lcom/hozonauto/widget/list/SeekbarListItemView;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method
