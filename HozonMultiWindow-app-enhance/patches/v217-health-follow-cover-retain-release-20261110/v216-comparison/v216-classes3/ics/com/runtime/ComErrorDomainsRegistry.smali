.class public Lics/com/runtime/ComErrorDomainsRegistry;
.super Ljava/lang/Object;
.source "ComErrorDomainsRegistry.java"


# static fields
.field private static knownDomains:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lics/com/runtime/ErrorDomain;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lics/com/runtime/ComErrorDomainsRegistry;->knownDomains:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDomain(Ljava/lang/Long;)Lics/com/runtime/ErrorDomain;
    .registers 4

    .line 43
    sget-object v0, Lics/com/runtime/ComErrorDomainsRegistry;->knownDomains:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 44
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 45
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lics/com/runtime/ErrorDomain;

    return-object p0

    :cond_27
    const/4 p0, 0x0

    return-object p0
.end method

.method public static registerDomain(Ljava/lang/Long;Lics/com/runtime/ErrorDomain;)V
    .registers 3

    .line 39
    sget-object v0, Lics/com/runtime/ComErrorDomainsRegistry;->knownDomains:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
