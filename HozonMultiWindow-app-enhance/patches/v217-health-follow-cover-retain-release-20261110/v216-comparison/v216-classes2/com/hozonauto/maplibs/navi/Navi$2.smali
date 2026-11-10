.class Lcom/hozonauto/maplibs/navi/Navi$2;
.super Ljava/lang/Object;
.source "Navi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navi/Navi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/maplibs/navi/Navi;


# direct methods
.method constructor <init>(Lcom/hozonauto/maplibs/navi/Navi;)V
    .registers 2

    .line 65
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/Navi$2;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 68
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi$2;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/Navi;->access$200(Lcom/hozonauto/maplibs/navi/Navi;)Landroid/content/ServiceConnection;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.hozonauto.launcher"

    const-string v3, "com.hozoauto.map.remote"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Landroid/content/ServiceConnection;->onServiceDisconnected(Landroid/content/ComponentName;)V

    return-void
.end method
