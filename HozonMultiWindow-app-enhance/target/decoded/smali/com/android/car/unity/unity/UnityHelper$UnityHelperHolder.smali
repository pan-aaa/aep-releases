.class Lcom/android/car/unity/unity/UnityHelper$UnityHelperHolder;
.super Ljava/lang/Object;
.source "UnityHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/car/unity/unity/UnityHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UnityHelperHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/android/car/unity/unity/UnityHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    new-instance v0, Lcom/android/car/unity/unity/UnityHelper;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/car/unity/unity/UnityHelper;-><init>(Lcom/android/car/unity/unity/UnityHelper$1;)V

    sput-object v0, Lcom/android/car/unity/unity/UnityHelper$UnityHelperHolder;->sInstance:Lcom/android/car/unity/unity/UnityHelper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/android/car/unity/unity/UnityHelper;
    .locals 1

    .line 26
    sget-object v0, Lcom/android/car/unity/unity/UnityHelper$UnityHelperHolder;->sInstance:Lcom/android/car/unity/unity/UnityHelper;

    return-object v0
.end method
