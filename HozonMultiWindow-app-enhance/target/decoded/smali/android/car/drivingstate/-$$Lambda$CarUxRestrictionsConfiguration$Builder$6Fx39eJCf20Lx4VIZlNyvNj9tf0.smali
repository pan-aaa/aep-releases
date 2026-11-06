.class public final synthetic Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$6Fx39eJCf20Lx4VIZlNyvNj9tf0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Function;


# static fields
.field public static final synthetic INSTANCE:Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$6Fx39eJCf20Lx4VIZlNyvNj9tf0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$6Fx39eJCf20Lx4VIZlNyvNj9tf0;

    invoke-direct {v0}, Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$6Fx39eJCf20Lx4VIZlNyvNj9tf0;-><init>()V

    sput-object v0, Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$6Fx39eJCf20Lx4VIZlNyvNj9tf0;->INSTANCE:Landroid/car/drivingstate/-$$Lambda$CarUxRestrictionsConfiguration$Builder$6Fx39eJCf20Lx4VIZlNyvNj9tf0;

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

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$Builder;->lambda$setUxRestrictions$0(Ljava/lang/String;)Landroid/car/drivingstate/CarUxRestrictionsConfiguration$RestrictionModeContainer;

    move-result-object p1

    return-object p1
.end method
