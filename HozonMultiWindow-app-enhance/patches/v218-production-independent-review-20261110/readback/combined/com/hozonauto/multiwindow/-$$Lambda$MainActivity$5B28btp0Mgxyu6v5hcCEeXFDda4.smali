.class public final synthetic Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$5B28btp0Mgxyu6v5hcCEeXFDda4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/multiwindow/MainActivity;

.field private final synthetic f$1:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/multiwindow/MainActivity;Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$5B28btp0Mgxyu6v5hcCEeXFDda4;->f$0:Lcom/hozonauto/multiwindow/MainActivity;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$5B28btp0Mgxyu6v5hcCEeXFDda4;->f$1:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    return-void
.end method


# virtual methods
.method public final changed(Z)V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$5B28btp0Mgxyu6v5hcCEeXFDda4;->f$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$5B28btp0Mgxyu6v5hcCEeXFDda4;->f$1:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-virtual {v0, v1, p1}, Lcom/hozonauto/multiwindow/MainActivity;->lambda$initRightFaultView$8$MainActivity(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Z)V

    return-void
.end method
