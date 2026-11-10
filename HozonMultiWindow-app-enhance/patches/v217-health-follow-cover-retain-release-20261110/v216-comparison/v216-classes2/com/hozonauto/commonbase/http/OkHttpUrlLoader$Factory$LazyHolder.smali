.class Lcom/hozonauto/commonbase/http/OkHttpUrlLoader$Factory$LazyHolder;
.super Ljava/lang/Object;
.source "OkHttpUrlLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/http/OkHttpUrlLoader$Factory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LazyHolder"
.end annotation


# static fields
.field private static final mInstance:Lokhttp3/OkHttpClient;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 86
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    sput-object v0, Lcom/hozonauto/commonbase/http/OkHttpUrlLoader$Factory$LazyHolder;->mInstance:Lokhttp3/OkHttpClient;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lokhttp3/OkHttpClient;
    .registers 1

    .line 85
    sget-object v0, Lcom/hozonauto/commonbase/http/OkHttpUrlLoader$Factory$LazyHolder;->mInstance:Lokhttp3/OkHttpClient;

    return-object v0
.end method
