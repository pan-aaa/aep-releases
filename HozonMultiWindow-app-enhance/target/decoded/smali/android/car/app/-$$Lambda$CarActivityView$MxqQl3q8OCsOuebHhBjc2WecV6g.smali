.class public final synthetic Landroid/car/app/-$$Lambda$CarActivityView$MxqQl3q8OCsOuebHhBjc2WecV6g;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/car/Car$CarServiceLifecycleListener;


# instance fields
.field private final synthetic f$0:Landroid/car/app/CarActivityView;


# direct methods
.method public synthetic constructor <init>(Landroid/car/app/CarActivityView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/car/app/-$$Lambda$CarActivityView$MxqQl3q8OCsOuebHhBjc2WecV6g;->f$0:Landroid/car/app/CarActivityView;

    return-void
.end method


# virtual methods
.method public final onLifecycleChanged(Landroid/car/Car;Z)V
    .locals 1

    iget-object v0, p0, Landroid/car/app/-$$Lambda$CarActivityView$MxqQl3q8OCsOuebHhBjc2WecV6g;->f$0:Landroid/car/app/CarActivityView;

    invoke-virtual {v0, p1, p2}, Landroid/car/app/CarActivityView;->lambda$onAttachedToWindow$0$CarActivityView(Landroid/car/Car;Z)V

    return-void
.end method
