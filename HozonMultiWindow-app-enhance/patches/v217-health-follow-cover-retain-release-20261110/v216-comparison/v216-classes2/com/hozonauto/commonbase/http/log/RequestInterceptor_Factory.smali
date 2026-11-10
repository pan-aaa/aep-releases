.class public final Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;
.super Ljava/lang/Object;
.source "RequestInterceptor_Factory.java"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/hozonauto/commonbase/http/log/RequestInterceptor;",
        ">;"
    }
.end annotation


# instance fields
.field private final mHandlerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/GlobalHttpHandler;",
            ">;"
        }
    .end annotation
.end field

.field private final mPrinterProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/log/FormatPrinter;",
            ">;"
        }
    .end annotation
.end field

.field private final printLevelProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/GlobalHttpHandler;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/log/FormatPrinter;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;->mHandlerProvider:Ljavax/inject/Provider;

    .line 23
    iput-object p2, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;->mPrinterProvider:Ljavax/inject/Provider;

    .line 24
    iput-object p3, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;->printLevelProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/GlobalHttpHandler;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/log/FormatPrinter;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;",
            ">;)",
            "Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;"
        }
    .end annotation

    .line 39
    new-instance v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance()Lcom/hozonauto/commonbase/http/log/RequestInterceptor;
    .registers 1

    .line 43
    new-instance v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;-><init>()V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/hozonauto/commonbase/http/log/RequestInterceptor;
    .registers 3

    .line 29
    new-instance v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;-><init>()V

    .line 30
    iget-object v1, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;->mHandlerProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/http/GlobalHttpHandler;

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->injectMHandler(Lcom/hozonauto/commonbase/http/log/RequestInterceptor;Lcom/hozonauto/commonbase/http/GlobalHttpHandler;)V

    .line 31
    iget-object v1, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;->mPrinterProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/http/log/FormatPrinter;

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->injectMPrinter(Lcom/hozonauto/commonbase/http/log/RequestInterceptor;Lcom/hozonauto/commonbase/http/log/FormatPrinter;)V

    .line 32
    iget-object v1, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;->printLevelProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->injectPrintLevel(Lcom/hozonauto/commonbase/http/log/RequestInterceptor;Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .registers 2

    .line 8
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_Factory;->get()Lcom/hozonauto/commonbase/http/log/RequestInterceptor;

    move-result-object v0

    return-object v0
.end method
