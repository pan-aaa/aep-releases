.class public final enum Lics/com/serialization/common/LengthFieldSize;
.super Ljava/lang/Enum;
.source "LengthFieldSize.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lics/com/serialization/common/LengthFieldSize;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lics/com/serialization/common/LengthFieldSize;

.field public static final enum LENGTH_FIELD_SIZE_0BIT:Lics/com/serialization/common/LengthFieldSize;

.field public static final enum LENGTH_FIELD_SIZE_16BIT:Lics/com/serialization/common/LengthFieldSize;

.field public static final enum LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

.field public static final enum LENGTH_FIELD_SIZE_8BIT:Lics/com/serialization/common/LengthFieldSize;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 31
    new-instance v0, Lics/com/serialization/common/LengthFieldSize;

    const/4 v1, 0x0

    const-string v2, "LENGTH_FIELD_SIZE_0BIT"

    invoke-direct {v0, v2, v1, v1}, Lics/com/serialization/common/LengthFieldSize;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_0BIT:Lics/com/serialization/common/LengthFieldSize;

    .line 32
    new-instance v0, Lics/com/serialization/common/LengthFieldSize;

    const/4 v2, 0x1

    const-string v3, "LENGTH_FIELD_SIZE_8BIT"

    invoke-direct {v0, v3, v2, v2}, Lics/com/serialization/common/LengthFieldSize;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_8BIT:Lics/com/serialization/common/LengthFieldSize;

    .line 33
    new-instance v0, Lics/com/serialization/common/LengthFieldSize;

    const/4 v3, 0x2

    const-string v4, "LENGTH_FIELD_SIZE_16BIT"

    invoke-direct {v0, v4, v3, v3}, Lics/com/serialization/common/LengthFieldSize;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_16BIT:Lics/com/serialization/common/LengthFieldSize;

    .line 34
    new-instance v0, Lics/com/serialization/common/LengthFieldSize;

    const/4 v4, 0x4

    const/4 v5, 0x3

    const-string v6, "LENGTH_FIELD_SIZE_32BIT"

    invoke-direct {v0, v6, v5, v4}, Lics/com/serialization/common/LengthFieldSize;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    new-array v4, v4, [Lics/com/serialization/common/LengthFieldSize;

    .line 30
    sget-object v6, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_0BIT:Lics/com/serialization/common/LengthFieldSize;

    aput-object v6, v4, v1

    sget-object v1, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_8BIT:Lics/com/serialization/common/LengthFieldSize;

    aput-object v1, v4, v2

    sget-object v1, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_16BIT:Lics/com/serialization/common/LengthFieldSize;

    aput-object v1, v4, v3

    aput-object v0, v4, v5

    sput-object v4, Lics/com/serialization/common/LengthFieldSize;->$VALUES:[Lics/com/serialization/common/LengthFieldSize;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 38
    iput p3, p0, Lics/com/serialization/common/LengthFieldSize;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lics/com/serialization/common/LengthFieldSize;
    .registers 2

    .line 30
    const-class v0, Lics/com/serialization/common/LengthFieldSize;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lics/com/serialization/common/LengthFieldSize;

    return-object p0
.end method

.method public static values()[Lics/com/serialization/common/LengthFieldSize;
    .registers 1

    .line 30
    sget-object v0, Lics/com/serialization/common/LengthFieldSize;->$VALUES:[Lics/com/serialization/common/LengthFieldSize;

    invoke-virtual {v0}, [Lics/com/serialization/common/LengthFieldSize;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lics/com/serialization/common/LengthFieldSize;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 2

    .line 42
    iget v0, p0, Lics/com/serialization/common/LengthFieldSize;->value:I

    return v0
.end method
