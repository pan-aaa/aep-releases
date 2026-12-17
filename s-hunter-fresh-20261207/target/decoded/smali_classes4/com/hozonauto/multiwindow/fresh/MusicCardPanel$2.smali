.class Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;
.super Ljava/lang/Object;
.source "MusicCardPanel.java"

# interfaces
.implements Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;-><init>(Landroid/content/Context;)V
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

    .line 94
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;)V
    .locals 9

    .line 96
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    iget-boolean v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->visible:Z

    if-eqz v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 97
    :goto_0
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$100(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v4, 0x8

    if-eqz v2, :cond_1

    move v5, v1

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 98
    if-eqz v2, :cond_5

    .line 99
    nop

    .line 100
    move v3, v1

    move v5, v3

    :goto_2
    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-static {v6}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$200(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)[Landroid/widget/TextView;

    move-result-object v6

    array-length v6, v6

    if-ge v3, v6, :cond_5

    .line 101
    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-static {v6}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$200(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)[Landroid/widget/TextView;

    move-result-object v6

    aget-object v6, v6, v3

    .line 102
    iget v7, p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->rows:I

    if-ge v3, v7, :cond_2

    move v7, v1

    goto :goto_3

    :cond_2
    move v7, v4

    :goto_3
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 103
    iget v7, p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->rows:I

    if-lt v3, v7, :cond_3

    goto :goto_4

    .line 104
    :cond_3
    iget-object v7, p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->text:Ljava/lang/CharSequence;

    const/16 v8, 0xa

    invoke-static {v7, v8, v5}, Landroid/text/TextUtils;->indexOf(Ljava/lang/CharSequence;CI)I

    move-result v7

    .line 105
    if-gez v7, :cond_4

    iget-object v7, p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->text:Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    .line 106
    :cond_4
    iget-object v8, p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->text:Ljava/lang/CharSequence;

    invoke-interface {v8, v5, v7}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    add-int/2addr v7, v0

    iget-object v5, p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->text:Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 100
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 110
    :cond_5
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$300(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$300(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)Landroid/view/View;

    move-result-object p1

    if-eqz v2, :cond_6

    const/4 v0, 0x4

    goto :goto_5

    :cond_6
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$400(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)I

    move-result v0

    :goto_5
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 111
    :cond_7
    return-void
.end method
