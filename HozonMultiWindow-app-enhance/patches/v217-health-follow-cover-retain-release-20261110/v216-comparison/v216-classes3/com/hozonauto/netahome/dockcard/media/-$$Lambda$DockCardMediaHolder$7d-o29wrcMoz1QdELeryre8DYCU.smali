.class public final synthetic Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$7d-o29wrcMoz1QdELeryre8DYCU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# static fields
.field public static final synthetic INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$7d-o29wrcMoz1QdELeryre8DYCU;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$7d-o29wrcMoz1QdELeryre8DYCU;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$7d-o29wrcMoz1QdELeryre8DYCU;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$7d-o29wrcMoz1QdELeryre8DYCU;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$7d-o29wrcMoz1QdELeryre8DYCU;

    return-void
.end method

.method private synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->lambda$initListener$1(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
