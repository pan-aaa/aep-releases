.class public final enum Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;
.super Ljava/lang/Enum;
.source "MusicDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Availability"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

.field public static final enum absent_or_hidden:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

.field public static final enum denied:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

.field public static final enum disabled:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

.field public static final enum failed:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

.field public static final enum unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

.field public static final enum visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;


# direct methods
.method private static synthetic $values()[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;
    .locals 6

    .line 37
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->disabled:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->absent_or_hidden:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->denied:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->failed:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    filled-new-array/range {v0 .. v5}, [Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 37
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    const-string v1, "visible"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    const-string v1, "disabled"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->disabled:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    const-string v1, "unavailable"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    const-string v1, "absent_or_hidden"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->absent_or_hidden:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    const-string v1, "denied"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->denied:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    const-string v1, "failed"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->failed:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->$values()[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;
    .locals 1

    .line 37
    const-class v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;
    .locals 1

    .line 37
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-virtual {v0}, [Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    return-object v0
.end method
