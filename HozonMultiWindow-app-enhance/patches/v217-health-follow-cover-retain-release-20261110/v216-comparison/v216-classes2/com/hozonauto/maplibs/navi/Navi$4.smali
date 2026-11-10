.class Lcom/hozonauto/maplibs/navi/Navi$4;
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

    .line 110
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/Navi$4;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 113
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi$4;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/Navi;->access$800(Lcom/hozonauto/maplibs/navi/Navi;)Landroid/content/ServiceConnection;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi$4;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v1}, Lcom/hozonauto/maplibs/navi/Navi;->access$900(Lcom/hozonauto/maplibs/navi/Navi;)Landroid/content/ComponentName;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/ServiceConnection;->onServiceDisconnected(Landroid/content/ComponentName;)V

    return-void
.end method
