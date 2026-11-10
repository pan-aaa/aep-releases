.class Lcom/hozonauto/commonbase/utils/XNMmkvUtils$1;
.super Ljava/lang/Object;
.source "XNMmkvUtils.java"

# interfaces
.implements Lcom/tencent/mmkv/MMKV$LibLoader;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/utils/XNMmkvUtils;Landroid/content/Context;)V
    .registers 3

    .line 28
    iput-object p2, p0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadLibrary(Ljava/lang/String;)V
    .registers 3

    .line 31
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils$1;->val$context:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/getkeepsafe/relinker/ReLinker;->loadLibrary(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
