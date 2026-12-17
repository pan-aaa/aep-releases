.class Lcom/hozonauto/multiwindow/fresh/RibbonOption$1;
.super Ljava/lang/Object;
.source "RibbonOption.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/RibbonOption;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/RibbonOption;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/RibbonOption;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$1;->this$0:Lcom/hozonauto/multiwindow/fresh/RibbonOption;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 103
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$1;->this$0:Lcom/hozonauto/multiwindow/fresh/RibbonOption;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->export(Landroid/content/Context;)V

    return-void
.end method
