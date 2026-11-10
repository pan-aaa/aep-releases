.class public final enum Lics/com/serialization/common/UnionTypeFieldSize;
.super Ljava/lang/Enum;
.source "UnionTypeFieldSize.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lics/com/serialization/common/UnionTypeFieldSize;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lics/com/serialization/common/UnionTypeFieldSize;

.field public static final enum UNION_TYPE_FIELD_SIZE_16BIT:Lics/com/serialization/common/UnionTypeFieldSize;

.field public static final enum UNION_TYPE_FIELD_SIZE_32BIT:Lics/com/serialization/common/UnionTypeFieldSize;

.field public static final enum UNION_TYPE_FIELD_SIZE_8BIT:Lics/com/serialization/common/UnionTypeFieldSize;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 31
    new-instance v0, Lics/com/serialization/common/UnionTypeFieldSize;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "UNION_TYPE_FIELD_SIZE_8BIT"

    invoke-direct {v0, v3, v1, v2}, Lics/com/serialization/common/UnionTypeFieldSize;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lics/com/serialization/common/UnionTypeFieldSize;->UNION_TYPE_FIELD_SIZE_8BIT:Lics/com/serialization/common/UnionTypeFieldSize;

    .line 32
    new-instance v0, Lics/com/serialization/common/UnionTypeFieldSize;

    const/4 v3, 0x2

    const-string v4, "UNION_TYPE_FIELD_SIZE_16BIT"

    invoke-direct {v0, v4, v2, v3}, Lics/com/serialization/common/UnionTypeFieldSize;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lics/com/serialization/common/UnionTypeFieldSize;->UNION_TYPE_FIELD_SIZE_16BIT:Lics/com/serialization/common/UnionTypeFieldSize;

    .line 33
    new-instance v0, Lics/com/serialization/common/UnionTypeFieldSize;

    const-string v4, "UNION_TYPE_FIELD_SIZE_32BIT"

    const/4 v5, 0x4

    invoke-direct {v0, v4, v3, v5}, Lics/com/serialization/common/UnionTypeFieldSize;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lics/com/serialization/common/UnionTypeFieldSize;->UNION_TYPE_FIELD_SIZE_32BIT:Lics/com/serialization/common/UnionTypeFieldSize;

    const/4 v4, 0x3

    new-array v4, v4, [Lics/com/serialization/common/UnionTypeFieldSize;

    .line 30
    sget-object v5, Lics/com/serialization/common/UnionTypeFieldSize;->UNION_TYPE_FIELD_SIZE_8BIT:Lics/com/serialization/common/UnionTypeFieldSize;

    aput-object v5, v4, v1

    sget-object v1, Lics/com/serialization/common/UnionTypeFieldSize;->UNION_TYPE_FIELD_SIZE_16BIT:Lics/com/serialization/common/UnionTypeFieldSize;

    aput-object v1, v4, v2

    aput-object v0, v4, v3

    sput-object v4, Lics/com/serialization/common/UnionTypeFieldSize;->$VALUES:[Lics/com/serialization/common/UnionTypeFieldSize;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 37
    iput p3, p0, Lics/com/serialization/common/UnionTypeFieldSize;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lics/com/serialization/common/UnionTypeFieldSize;
    .registers 2

    .line 30
    const-class v0, Lics/com/serialization/common/UnionTypeFieldSize;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lics/com/serialization/common/UnionTypeFieldSize;

    return-object p0
.end method

.method public static values()[Lics/com/serialization/common/UnionTypeFieldSize;
    .registers 1

    .line 30
    sget-object v0, Lics/com/serialization/common/UnionTypeFieldSize;->$VALUES:[Lics/com/serialization/common/UnionTypeFieldSize;

    invoke-virtual {v0}, [Lics/com/serialization/common/UnionTypeFieldSize;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lics/com/serialization/common/UnionTypeFieldSize;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 2

    .line 41
    iget v0, p0, Lics/com/serialization/common/UnionTypeFieldSize;->value:I

    return v0
.end method
