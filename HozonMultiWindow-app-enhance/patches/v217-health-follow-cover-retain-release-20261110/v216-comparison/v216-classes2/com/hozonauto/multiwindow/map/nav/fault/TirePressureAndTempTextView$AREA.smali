.class public final enum Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;
.super Ljava/lang/Enum;
.source "TirePressureAndTempTextView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AREA"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

.field public static final enum BOTTOM_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

.field public static final enum BOTTOM_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

.field public static final enum TOP_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

.field public static final enum TOP_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 38
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    const/4 v1, 0x0

    const-string v2, "TOP_LEFT"

    invoke-direct {v0, v2, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    .line 39
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    const/4 v2, 0x1

    const-string v3, "TOP_RIGHT"

    invoke-direct {v0, v3, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    .line 40
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    const/4 v3, 0x2

    const-string v4, "BOTTOM_LEFT"

    invoke-direct {v0, v4, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->BOTTOM_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    .line 41
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    const/4 v4, 0x3

    const-string v5, "BOTTOM_RIGHT"

    invoke-direct {v0, v5, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->BOTTOM_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    const/4 v5, 0x4

    new-array v5, v5, [Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    .line 37
    sget-object v6, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    aput-object v6, v5, v1

    sget-object v1, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    aput-object v1, v5, v2

    sget-object v1, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->BOTTOM_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    aput-object v1, v5, v3

    aput-object v0, v5, v4

    sput-object v5, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->$VALUES:[Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;
    .registers 2

    .line 37
    const-class v0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;
    .registers 1

    .line 37
    sget-object v0, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->$VALUES:[Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v0}, [Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    return-object v0
.end method
