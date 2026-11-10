.class public final synthetic Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$1$xoz5oHhg7zUFoa24YhFLeowxnck;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final synthetic INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$1$xoz5oHhg7zUFoa24YhFLeowxnck;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$1$xoz5oHhg7zUFoa24YhFLeowxnck;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$1$xoz5oHhg7zUFoa24YhFLeowxnck;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$1$xoz5oHhg7zUFoa24YhFLeowxnck;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$1$xoz5oHhg7zUFoa24YhFLeowxnck;

    return-void
.end method

.method private synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;->lambda$onReceive$0()V

    return-void
.end method
