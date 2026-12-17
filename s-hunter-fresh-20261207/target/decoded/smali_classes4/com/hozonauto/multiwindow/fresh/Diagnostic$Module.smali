.class public final enum Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;
.super Ljava/lang/Enum;
.source "Diagnostic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/Diagnostic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Module"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

.field public static final enum lyrics:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

.field public static final enum music_source:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

.field public static final enum playback:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

.field public static final enum session_restore:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

.field public static final enum sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

.field public static final enum sr_ribbon:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;


# direct methods
.method private static synthetic $values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;
    .locals 6

    .line 31
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->music_source:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->playback:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->session_restore:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->lyrics:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_ribbon:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    filled-new-array/range {v0 .. v5}, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 31
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    const-string v1, "sr_naming"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    const-string v1, "music_source"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->music_source:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    const-string v1, "playback"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->playback:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    const-string v1, "session_restore"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->session_restore:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    const-string v1, "lyrics"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->lyrics:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    const-string v1, "sr_ribbon"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_ribbon:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->$values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;
    .locals 1

    .line 31
    const-class v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;
    .locals 1

    .line 31
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    invoke-virtual {v0}, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    return-object v0
.end method
