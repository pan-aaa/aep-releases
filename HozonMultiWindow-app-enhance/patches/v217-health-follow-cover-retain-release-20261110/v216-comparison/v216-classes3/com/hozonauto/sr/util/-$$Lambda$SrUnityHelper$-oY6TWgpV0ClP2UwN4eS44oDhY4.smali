.class public final synthetic Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final synthetic INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;

    invoke-direct {v0}, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;-><init>()V

    sput-object v0, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;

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

    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->lambda$handleUnityReceiveMessage$1()V

    return-void
.end method
