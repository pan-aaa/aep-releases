.class public final synthetic Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$RNsK75ZG8niyJfHJTEblg5A35QI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lme/jessyan/rxerrorhandler/handler/listener/ResponseErrorListener;


# static fields
.field public static final synthetic INSTANCE:Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$RNsK75ZG8niyJfHJTEblg5A35QI;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$RNsK75ZG8niyJfHJTEblg5A35QI;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$RNsK75ZG8niyJfHJTEblg5A35QI;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$RNsK75ZG8niyJfHJTEblg5A35QI;->INSTANCE:Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$RNsK75ZG8niyJfHJTEblg5A35QI;

    return-void
.end method

.method private synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleResponseError(Landroid/content/Context;Ljava/lang/Throwable;)V
    .registers 3

    invoke-static {p1, p2}, Lcom/hozonauto/multiwindow/MainActivity;->lambda$checkAndRequestPermission$9(Landroid/content/Context;Ljava/lang/Throwable;)V

    return-void
.end method
