.class public final enum Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;
.super Ljava/lang/Enum;
.source "StringUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/utils/StringUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "UnitLangEnum"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

.field public static final enum EN:Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

.field public static final enum ZH:Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;


# instance fields
.field private nUnit:I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 23
    new-instance v0, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    const/4 v1, 0x0

    const-string v2, "EN"

    invoke-direct {v0, v2, v1, v1}, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;->EN:Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    new-instance v0, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    const/4 v2, 0x1

    const-string v3, "ZH"

    invoke-direct {v0, v3, v2, v2}, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;->ZH:Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    .line 21
    sget-object v4, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;->EN:Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    aput-object v4, v3, v1

    aput-object v0, v3, v2

    sput-object v3, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;->$VALUES:[Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 28
    iput p3, p0, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;->nUnit:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;
    .registers 2

    .line 21
    const-class v0, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;
    .registers 1

    .line 21
    sget-object v0, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;->$VALUES:[Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    invoke-virtual {v0}, [Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    return-object v0
.end method


# virtual methods
.method public getnUnit()I
    .registers 2

    .line 32
    iget v0, p0, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;->nUnit:I

    return v0
.end method
