.class public final enum Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;
.super Ljava/lang/Enum;
.source "Diagnostic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/Diagnostic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Result"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

.field public static final enum failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

.field public static final enum observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

.field public static final enum queued:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

.field public static final enum requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

.field public static final enum saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

.field public static final enum skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

.field public static final enum unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

.field public static final enum unsupported:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;


# direct methods
.method private static synthetic $values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;
    .locals 8

    .line 26
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->queued:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unsupported:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    filled-new-array/range {v0 .. v7}, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 26
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const-string v1, "requested"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const-string v1, "queued"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->queued:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const-string v1, "observed"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const-string v1, "saved"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const-string v1, "failed"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const-string v1, "skipped"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const-string v1, "unknown"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const-string v1, "unsupported"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unsupported:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->$values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;
    .locals 1

    .line 26
    const-class v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;
    .locals 1

    .line 26
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    invoke-virtual {v0}, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    return-object v0
.end method
