.class public final synthetic Lics/com/runtime/utils/-$$Lambda$FieldUtil$uYO-3LXJieAoD_58Ip-yPvj8a5U;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# static fields
.field public static final synthetic INSTANCE:Lics/com/runtime/utils/-$$Lambda$FieldUtil$uYO-3LXJieAoD_58Ip-yPvj8a5U;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    new-instance v0, Lics/com/runtime/utils/-$$Lambda$FieldUtil$uYO-3LXJieAoD_58Ip-yPvj8a5U;

    invoke-direct {v0}, Lics/com/runtime/utils/-$$Lambda$FieldUtil$uYO-3LXJieAoD_58Ip-yPvj8a5U;-><init>()V

    sput-object v0, Lics/com/runtime/utils/-$$Lambda$FieldUtil$uYO-3LXJieAoD_58Ip-yPvj8a5U;->INSTANCE:Lics/com/runtime/utils/-$$Lambda$FieldUtil$uYO-3LXJieAoD_58Ip-yPvj8a5U;

    return-void
.end method

.method private synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Ljava/lang/reflect/Field;

    invoke-static {p1}, Lics/com/runtime/utils/FieldUtil;->lambda$getOrderedField$0(Ljava/lang/reflect/Field;)I

    move-result p1

    return p1
.end method
