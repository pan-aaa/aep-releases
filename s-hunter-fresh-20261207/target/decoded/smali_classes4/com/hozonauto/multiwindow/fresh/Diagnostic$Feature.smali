.class public final enum Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;
.super Ljava/lang/Enum;
.source "Diagnostic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/Diagnostic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Feature"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

.field public static final enum control:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

.field public static final enum diagnostic:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

.field public static final enum directory:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

.field public static final enum lyric_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

.field public static final enum naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

.field public static final enum restore:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

.field public static final enum ribbon:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;


# direct methods
.method private static synthetic $values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;
    .locals 7

    .line 31
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->directory:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->control:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->restore:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->lyric_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->diagnostic:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->ribbon:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    filled-new-array/range {v0 .. v6}, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 31
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    const-string v1, "naming"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    const-string v1, "directory"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->directory:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    const-string v1, "control"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->control:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    const-string v1, "restore"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->restore:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    const-string v1, "lyric_input"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->lyric_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    const-string v1, "diagnostic"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->diagnostic:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    const-string v1, "ribbon"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->ribbon:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->$values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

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

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;
    .locals 1

    .line 31
    const-class v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;
    .locals 1

    .line 31
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    invoke-virtual {v0}, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    return-object v0
.end method
