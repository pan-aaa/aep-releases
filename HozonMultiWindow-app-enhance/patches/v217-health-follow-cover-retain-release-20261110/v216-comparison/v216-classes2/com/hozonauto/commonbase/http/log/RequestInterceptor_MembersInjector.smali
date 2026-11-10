.class public final Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;
.super Ljava/lang/Object;
.source "RequestInterceptor_MembersInjector.java"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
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
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->mHandlerProvider:Ljavax/inject/Provider;

    .line 23
    iput-object p2, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->mPrinterProvider:Ljavax/inject/Provider;

    .line 24
    iput-object p3, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->printLevelProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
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
            "Ldagger/MembersInjector<",
            "Lcom/hozonauto/commonbase/http/log/RequestInterceptor;",
            ">;"
        }
    .end annotation

    .line 30
    new-instance v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectMHandler(Lcom/hozonauto/commonbase/http/log/RequestInterceptor;Lcom/hozonauto/commonbase/http/GlobalHttpHandler;)V
    .registers 2

    .line 40
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->mHandler:Lcom/hozonauto/commonbase/http/GlobalHttpHandler;

    return-void
.end method

.method public static injectMPrinter(Lcom/hozonauto/commonbase/http/log/RequestInterceptor;Lcom/hozonauto/commonbase/http/log/FormatPrinter;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->mPrinter:Lcom/hozonauto/commonbase/http/log/FormatPrinter;

    return-void
.end method

.method public static injectPrintLevel(Lcom/hozonauto/commonbase/http/log/RequestInterceptor;Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;)V
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->printLevel:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/hozonauto/commonbase/http/log/RequestInterceptor;)V
    .registers 3

    .line 34
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->mHandlerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/GlobalHttpHandler;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->injectMHandler(Lcom/hozonauto/commonbase/http/log/RequestInterceptor;Lcom/hozonauto/commonbase/http/GlobalHttpHandler;)V

    .line 35
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->mPrinterProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/log/FormatPrinter;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->injectMPrinter(Lcom/hozonauto/commonbase/http/log/RequestInterceptor;Lcom/hozonauto/commonbase/http/log/FormatPrinter;)V

    .line 36
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->printLevelProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->injectPrintLevel(Lcom/hozonauto/commonbase/http/log/RequestInterceptor;Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .registers 2

    .line 8
    check-cast p1, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;

    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor_MembersInjector;->injectMembers(Lcom/hozonauto/commonbase/http/log/RequestInterceptor;)V

    return-void
.end method
