.class Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;
.super Ljava/lang/Object;
.source "MusicCardPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 61
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    const-string v0, "dock_card_media_type_expand"

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 62
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V

    .line 63
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    .line 64
    :cond_0
    return-void
.end method
