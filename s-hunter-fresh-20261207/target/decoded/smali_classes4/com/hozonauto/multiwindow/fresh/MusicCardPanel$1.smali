.class Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;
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

.field final synthetic val$manage:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;->val$manage:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 56
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$1;->val$manage:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
