.class final enum Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;
.super Ljava/lang/Enum;
.source "MusicDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Action"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

.field public static final enum add:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

.field public static final enum remove:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

.field public static final enum restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

.field public static final enum retry:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

.field public static final enum scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;


# direct methods
.method private static synthetic $values()[Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;
    .locals 5

    .line 63
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->add:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->remove:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->retry:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 63
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    const-string v1, "scan"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    const-string v1, "add"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->add:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    const-string v1, "remove"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->remove:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    const-string v1, "retry"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->retry:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    const-string v1, "restore"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->$values()[Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 63
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;
    .locals 1

    .line 63
    const-class v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;
    .locals 1

    .line 63
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    invoke-virtual {v0}, [Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    return-object v0
.end method
