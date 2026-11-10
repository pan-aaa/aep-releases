.class Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;
.super Ljava/lang/Object;
.source "DockCardMediaHolder.java"

# interfaces
.implements Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;-><init>(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V
    .registers 2

    .line 121
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fontScaleChanged()V
    .registers 4

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fontScaleChanged fontScale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->fontScale:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DockCardMediaHolder"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$000(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyTv:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget v2, Lcom/hozonauto/netahome/dockcard/R$dimen;->body_huge:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$100(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/widget/TextView;I)V

    .line 126
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$000(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    sget v2, Lcom/hozonauto/netahome/dockcard/R$dimen;->body_huge:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$100(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/widget/TextView;I)V

    .line 127
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$200(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget v2, Lcom/hozonauto/netahome/dockcard/R$dimen;->body_large:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$100(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/widget/TextView;I)V

    .line 128
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$200(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget v2, Lcom/hozonauto/netahome/dockcard/R$dimen;->body_small:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$100(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/widget/TextView;I)V

    .line 129
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$200(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvProgress:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget v2, Lcom/hozonauto/netahome/dockcard/R$dimen;->body_small:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$100(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/widget/TextView;I)V

    .line 130
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$200(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvDuration:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget v2, Lcom/hozonauto/netahome/dockcard/R$dimen;->body_small:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$100(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/widget/TextView;I)V

    .line 132
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$300(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricView:Lcom/hozonauto/netahome/dockcard/view/LyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->updateFontSize()V

    return-void
.end method

.method public themeChanged()V
    .registers 1

    return-void
.end method
