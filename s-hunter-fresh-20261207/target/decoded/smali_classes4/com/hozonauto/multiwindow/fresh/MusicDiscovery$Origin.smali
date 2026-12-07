.class public final enum Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;
.super Ljava/lang/Enum;
.source "MusicDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Origin"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

.field public static final enum browser:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

.field public static final enum media3:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

.field public static final enum research:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;


# direct methods
.method private static synthetic $values()[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;
    .locals 3

    .line 27
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->research:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->media3:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->browser:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    filled-new-array {v0, v1, v2}, [Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 27
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    const-string v1, "research"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->research:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    const-string v1, "media3"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->media3:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    const-string v1, "browser"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->browser:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->$values()[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;
    .locals 1

    .line 27
    const-class v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;
    .locals 1

    .line 27
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    invoke-virtual {v0}, [Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    return-object v0
.end method
