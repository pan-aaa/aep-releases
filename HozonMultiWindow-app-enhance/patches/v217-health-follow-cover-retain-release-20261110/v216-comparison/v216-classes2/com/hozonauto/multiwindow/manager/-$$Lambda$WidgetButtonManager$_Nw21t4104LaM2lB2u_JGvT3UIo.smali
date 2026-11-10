.class public final synthetic Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$_Nw21t4104LaM2lB2u_JGvT3UIo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$_Nw21t4104LaM2lB2u_JGvT3UIo;->f$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    iput p2, p0, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$_Nw21t4104LaM2lB2u_JGvT3UIo;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$_Nw21t4104LaM2lB2u_JGvT3UIo;->f$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    iget v1, p0, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$_Nw21t4104LaM2lB2u_JGvT3UIo;->f$1:I

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->lambda$refreshBtnStatus$6$WidgetButtonManager(I)V

    return-void
.end method
