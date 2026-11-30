.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ObserverRegistration"
.end annotation


# instance fields
.field final observer:Landroid/database/ContentObserver;

.field final resolver:Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Landroid/content/ContentResolver;Landroid/database/ContentObserver;)V
    .registers 3

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;->resolver:Landroid/content/ContentResolver;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;->observer:Landroid/database/ContentObserver;

    return-void
.end method


# virtual methods
.method close()V
    .registers 3

    .line 166
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;->resolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_7} :catch_8

    goto :goto_9

    :catch_8
    move-exception v0

    :goto_9
    return-void
.end method
