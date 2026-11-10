.class public Lcom/hozonauto/widget/utils/ConfigChangedHelper;
.super Ljava/lang/Object;
.source "ConfigChangedHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/utils/ConfigChangedHelper$ConfigChangedListener;
    }
.end annotation


# static fields
.field private static mSingleton:Lcom/hozonauto/widget/utils/ConfigChangedHelper;


# instance fields
.field private final callBacks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/widget/utils/ConfigChangedHelper$ConfigChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final componentCallbacks:Landroid/content/ComponentCallbacks;

.field private fontScale:F

.field private isNightMode:Z

.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 18
    iput v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->fontScale:F

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->isNightMode:Z

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->callBacks:Ljava/util/ArrayList;

    .line 50
    new-instance v0, Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;-><init>(Lcom/hozonauto/widget/utils/ConfigChangedHelper;)V

    iput-object v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->componentCallbacks:Landroid/content/ComponentCallbacks;

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/utils/ConfigChangedHelper;)F
    .registers 1

    .line 15
    iget p0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->fontScale:F

    return p0
.end method

.method static synthetic access$002(Lcom/hozonauto/widget/utils/ConfigChangedHelper;F)F
    .registers 2

    .line 15
    iput p1, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->fontScale:F

    return p1
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/utils/ConfigChangedHelper;)Ljava/util/ArrayList;
    .registers 1

    .line 15
    iget-object p0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->callBacks:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/utils/ConfigChangedHelper;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->isNightMode:Z

    return p0
.end method

.method static synthetic access$202(Lcom/hozonauto/widget/utils/ConfigChangedHelper;Z)Z
    .registers 2

    .line 15
    iput-boolean p1, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->isNightMode:Z

    return p1
.end method

.method public static declared-synchronized get()Lcom/hozonauto/widget/utils/ConfigChangedHelper;
    .registers 2

    const-class v0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    monitor-enter v0

    .line 25
    :try_start_3
    sget-object v1, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->mSingleton:Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    if-nez v1, :cond_e

    .line 26
    new-instance v1, Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    invoke-direct {v1}, Lcom/hozonauto/widget/utils/ConfigChangedHelper;-><init>()V

    sput-object v1, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->mSingleton:Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    .line 28
    :cond_e
    sget-object v1, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->mSingleton:Lcom/hozonauto/widget/utils/ConfigChangedHelper;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public init(Landroid/content/Context;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 33
    iget v1, v0, Landroid/content/res/Configuration;->fontScale:F

    iput v1, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->fontScale:F

    .line 34
    iget v1, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    if-ne v1, v2, :cond_16

    const/4 v1, 0x1

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    :goto_17
    iput-boolean v1, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->isNightMode:Z

    .line 35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "init uiMode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " fontScale:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->fontScale:F

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConfigChangedHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    iput-object p1, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->mContext:Landroid/content/Context;

    .line 37
    iget-object v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->componentCallbacks:Landroid/content/ComponentCallbacks;

    invoke-virtual {p1, v0}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    return-void
.end method
