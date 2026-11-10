.class public final synthetic Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$xb4ZDjeHSY-izFhtA6RHQruoD2c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/multiwindow/MainActivity;

.field private final synthetic f$1:Landroid/car/hardware/CarPropertyValue;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/multiwindow/MainActivity;Landroid/car/hardware/CarPropertyValue;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$xb4ZDjeHSY-izFhtA6RHQruoD2c;->f$0:Lcom/hozonauto/multiwindow/MainActivity;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$xb4ZDjeHSY-izFhtA6RHQruoD2c;->f$1:Landroid/car/hardware/CarPropertyValue;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$xb4ZDjeHSY-izFhtA6RHQruoD2c;->f$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$xb4ZDjeHSY-izFhtA6RHQruoD2c;->f$1:Landroid/car/hardware/CarPropertyValue;

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/MainActivity;->lambda$onApaCanSignalHandler$0$MainActivity(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method
