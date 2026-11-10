.class Lcom/hozonauto/maplibs/navi/Navi$1;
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

    .line 57
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/Navi$1;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "retry count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi$1;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v1}, Lcom/hozonauto/maplibs/navi/Navi;->access$000(Lcom/hozonauto/maplibs/navi/Navi;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NaVI.L"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi$1;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/Navi;->access$100(Lcom/hozonauto/maplibs/navi/Navi;)V

    return-void
.end method
