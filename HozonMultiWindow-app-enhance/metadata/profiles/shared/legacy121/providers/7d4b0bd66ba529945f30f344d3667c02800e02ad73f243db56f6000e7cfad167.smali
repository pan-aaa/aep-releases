.class final Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field final desktopGeneration:I

.field final number:I

.field final op:I

.field final status:Ljava/lang/String;

.field final type:Ljava/lang/String;

.field final value:Z


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 441
    const/4 v5, 0x0

    const/4 v6, -0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;-><init>(ILjava/lang/String;Ljava/lang/String;IZI)V

    .line 442
    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/lang/String;IZI)V
    .registers 7

    .line 443
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 444
    iput p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    iput-object p2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->status:Ljava/lang/String;

    iput p4, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    .line 445
    iput-boolean p5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->value:Z

    iput p6, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->desktopGeneration:I

    .line 446
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 448
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/16 v1, 0x65

    if-lt v0, v1, :cond_f

    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/16 v1, 0x69

    if-gt v0, v1, :cond_f

    .line 449
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2800(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)V

    .line 450
    :cond_f
    return-void
.end method
