.class public final synthetic Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$036s65bc2fN9OgEOD70jtM9wKFc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Predicate;


# static fields
.field public static final synthetic INSTANCE:Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$036s65bc2fN9OgEOD70jtM9wKFc;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$036s65bc2fN9OgEOD70jtM9wKFc;

    invoke-direct {v0}, Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$036s65bc2fN9OgEOD70jtM9wKFc;-><init>()V

    sput-object v0, Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$036s65bc2fN9OgEOD70jtM9wKFc;->INSTANCE:Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$036s65bc2fN9OgEOD70jtM9wKFc;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$RestrictionsPerSpeedRange;

    invoke-static {p1}, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$Builder;->lambda$validateBaselineModeRestrictions$1(Landroid/car/drivingstate/CarUxRestrictionsConfiguration$RestrictionsPerSpeedRange;)Z

    move-result p1

    return p1
.end method
