.class public final synthetic Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$ipCu660qVgsV_LYDMa91Voru8mQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/multiwindow/MainActivity;

.field private final synthetic f$1:Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/multiwindow/MainActivity;Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$ipCu660qVgsV_LYDMa91Voru8mQ;->f$0:Lcom/hozonauto/multiwindow/MainActivity;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$ipCu660qVgsV_LYDMa91Voru8mQ;->f$1:Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$ipCu660qVgsV_LYDMa91Voru8mQ;->f$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$ipCu660qVgsV_LYDMa91Voru8mQ;->f$1:Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/MainActivity;->lambda$refreshShortcutButton$4$MainActivity(Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;)V

    return-void
.end method
