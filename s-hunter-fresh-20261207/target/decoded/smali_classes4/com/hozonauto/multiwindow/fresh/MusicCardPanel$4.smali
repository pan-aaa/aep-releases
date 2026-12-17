.class Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$4;
.super Ljava/lang/Object;
.source "MusicCardPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->bind(Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

.field final synthetic val$action:I


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 212
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$4;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    iput p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$4;->val$action:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 213
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$4;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$700(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    move-result-object p1

    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$4;->val$action:I

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->command(IJ)V

    return-void
.end method
