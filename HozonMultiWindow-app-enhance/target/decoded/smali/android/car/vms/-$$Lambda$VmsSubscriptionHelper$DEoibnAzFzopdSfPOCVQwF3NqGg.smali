.class public final synthetic Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$DEoibnAzFzopdSfPOCVQwF3NqGg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Function;


# static fields
.field public static final synthetic INSTANCE:Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$DEoibnAzFzopdSfPOCVQwF3NqGg;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$DEoibnAzFzopdSfPOCVQwF3NqGg;

    invoke-direct {v0}, Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$DEoibnAzFzopdSfPOCVQwF3NqGg;-><init>()V

    sput-object v0, Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$DEoibnAzFzopdSfPOCVQwF3NqGg;->INSTANCE:Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$DEoibnAzFzopdSfPOCVQwF3NqGg;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/car/vms/VmsLayer;

    invoke-static {p1}, Landroid/car/vms/VmsSubscriptionHelper;->lambda$subscribe$0(Landroid/car/vms/VmsLayer;)Landroid/util/SparseBooleanArray;

    move-result-object p1

    return-object p1
.end method
