.class public final synthetic Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$gbsXifsIHMKI-NnFxHJ3qDGCWGg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;


# instance fields
.field private final synthetic f$0:I

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$gbsXifsIHMKI-NnFxHJ3qDGCWGg;->f$0:I

    iput p2, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$gbsXifsIHMKI-NnFxHJ3qDGCWGg;->f$1:I

    return-void
.end method


# virtual methods
.method public final onServiceConnected()V
    .registers 3

    iget v0, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$gbsXifsIHMKI-NnFxHJ3qDGCWGg;->f$0:I

    iget v1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$gbsXifsIHMKI-NnFxHJ3qDGCWGg;->f$1:I

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/MainActivity;->lambda$executeClickApaEntry$3(II)V

    return-void
.end method
