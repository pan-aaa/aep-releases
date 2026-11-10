.class public final synthetic Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$d6Z8E9LzJ9NJgJwmyHxb50w6GCs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

.field private final synthetic f$1:I

.field private final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$d6Z8E9LzJ9NJgJwmyHxb50w6GCs;->f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$d6Z8E9LzJ9NJgJwmyHxb50w6GCs;->f$1:I

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$d6Z8E9LzJ9NJgJwmyHxb50w6GCs;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$d6Z8E9LzJ9NJgJwmyHxb50w6GCs;->f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$d6Z8E9LzJ9NJgJwmyHxb50w6GCs;->f$1:I

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$d6Z8E9LzJ9NJgJwmyHxb50w6GCs;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->lambda$controlMediaPosition$14$MediaStatusManager(II)V

    return-void
.end method
