.class public interface abstract Lcom/hozonauto/commonbase/http/GlobalHttpHandler;
.super Ljava/lang/Object;
.source "GlobalHttpHandler.java"


# static fields
.field public static final EMPTY:Lcom/hozonauto/commonbase/http/GlobalHttpHandler;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    new-instance v0, Lcom/hozonauto/commonbase/http/GlobalHttpHandler$1;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/GlobalHttpHandler$1;-><init>()V

    sput-object v0, Lcom/hozonauto/commonbase/http/GlobalHttpHandler;->EMPTY:Lcom/hozonauto/commonbase/http/GlobalHttpHandler;

    return-void
.end method


# virtual methods
.method public abstract onHttpRequestBefore(Lokhttp3/Interceptor$Chain;Lokhttp3/Request;)Lokhttp3/Request;
    .param p1    # Lokhttp3/Interceptor$Chain;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lokhttp3/Request;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end method

.method public abstract onHttpResultResponse(Ljava/lang/String;Lokhttp3/Interceptor$Chain;Lokhttp3/Response;)Lokhttp3/Response;
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lokhttp3/Interceptor$Chain;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lokhttp3/Response;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end method
