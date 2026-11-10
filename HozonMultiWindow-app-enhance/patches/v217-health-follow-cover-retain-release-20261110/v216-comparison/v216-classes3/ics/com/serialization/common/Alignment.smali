.class public final enum Lics/com/serialization/common/Alignment;
.super Ljava/lang/Enum;
.source "Alignment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lics/com/serialization/common/Alignment;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lics/com/serialization/common/Alignment;

.field public static final enum ALIGNMENT_16BIT:Lics/com/serialization/common/Alignment;

.field public static final enum ALIGNMENT_32BIT:Lics/com/serialization/common/Alignment;

.field public static final enum ALIGNMENT_64BIT:Lics/com/serialization/common/Alignment;

.field public static final enum ALIGNMENT_8BIT:Lics/com/serialization/common/Alignment;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 35
    new-instance v0, Lics/com/serialization/common/Alignment;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "ALIGNMENT_8BIT"

    invoke-direct {v0, v3, v1, v2}, Lics/com/serialization/common/Alignment;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lics/com/serialization/common/Alignment;->ALIGNMENT_8BIT:Lics/com/serialization/common/Alignment;

    .line 36
    new-instance v0, Lics/com/serialization/common/Alignment;

    const/4 v3, 0x2

    const-string v4, "ALIGNMENT_16BIT"

    invoke-direct {v0, v4, v2, v3}, Lics/com/serialization/common/Alignment;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lics/com/serialization/common/Alignment;->ALIGNMENT_16BIT:Lics/com/serialization/common/Alignment;

    .line 37
    new-instance v0, Lics/com/serialization/common/Alignment;

    const/4 v4, 0x4

    const-string v5, "ALIGNMENT_32BIT"

    invoke-direct {v0, v5, v3, v4}, Lics/com/serialization/common/Alignment;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lics/com/serialization/common/Alignment;->ALIGNMENT_32BIT:Lics/com/serialization/common/Alignment;

    .line 38
    new-instance v0, Lics/com/serialization/common/Alignment;

    const/4 v5, 0x3

    const-string v6, "ALIGNMENT_64BIT"

    const/16 v7, 0x8

    invoke-direct {v0, v6, v5, v7}, Lics/com/serialization/common/Alignment;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lics/com/serialization/common/Alignment;->ALIGNMENT_64BIT:Lics/com/serialization/common/Alignment;

    new-array v4, v4, [Lics/com/serialization/common/Alignment;

    .line 34
    sget-object v6, Lics/com/serialization/common/Alignment;->ALIGNMENT_8BIT:Lics/com/serialization/common/Alignment;

    aput-object v6, v4, v1

    sget-object v1, Lics/com/serialization/common/Alignment;->ALIGNMENT_16BIT:Lics/com/serialization/common/Alignment;

    aput-object v1, v4, v2

    sget-object v1, Lics/com/serialization/common/Alignment;->ALIGNMENT_32BIT:Lics/com/serialization/common/Alignment;

    aput-object v1, v4, v3

    aput-object v0, v4, v5

    sput-object v4, Lics/com/serialization/common/Alignment;->$VALUES:[Lics/com/serialization/common/Alignment;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 42
    iput p3, p0, Lics/com/serialization/common/Alignment;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lics/com/serialization/common/Alignment;
    .registers 2

    .line 34
    const-class v0, Lics/com/serialization/common/Alignment;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lics/com/serialization/common/Alignment;

    return-object p0
.end method

.method public static values()[Lics/com/serialization/common/Alignment;
    .registers 1

    .line 34
    sget-object v0, Lics/com/serialization/common/Alignment;->$VALUES:[Lics/com/serialization/common/Alignment;

    invoke-virtual {v0}, [Lics/com/serialization/common/Alignment;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lics/com/serialization/common/Alignment;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 2

    .line 46
    iget v0, p0, Lics/com/serialization/common/Alignment;->value:I

    return v0
.end method
