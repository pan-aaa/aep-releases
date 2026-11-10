.class public final synthetic Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final synthetic INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;

    invoke-direct {v0}, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;-><init>()V

    sput-object v0, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;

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

    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->lambda$handleUnityReceiveMessage$0()V

    return-void
.end method
