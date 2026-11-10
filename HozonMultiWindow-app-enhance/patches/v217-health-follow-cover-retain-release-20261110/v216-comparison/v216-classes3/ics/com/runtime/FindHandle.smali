.class public Lics/com/runtime/FindHandle;
.super Ljava/lang/Object;
.source "FindHandle.java"


# instance fields
.field uuid:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lics/com/runtime/FindHandle;->uuid:Ljava/lang/String;

    return-void
.end method
