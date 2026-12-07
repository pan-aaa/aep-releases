.class public final enum Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;
.super Ljava/lang/Enum;
.source "Diagnostic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/Diagnostic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Event"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum branch_change:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum branch_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum candidate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum capability_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum card_attach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum card_detach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum card_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum directory_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum discovery_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum discovery_start:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum drop_summary:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum identity_check:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum indicator_bind:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum lyric_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum manager_close:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum member_add:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum member_remove:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum oem_projection:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum preference_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum preference_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum stale_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

.field public static final enum startup:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;


# direct methods
.method private static synthetic $values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;
    .locals 26

    .line 19
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->startup:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->preference_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_attach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_detach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->branch_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->branch_change:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->preference_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->indicator_bind:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_start:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v12, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v13, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->candidate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->capability_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v15, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->oem_projection:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->lyric_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v17, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->drop_summary:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v18, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v19, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->member_add:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v20, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->member_remove:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v21, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v22, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->identity_check:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v23, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v24, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_close:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v25, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->stale_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    filled-new-array/range {v1 .. v25}, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 20
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "startup"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->startup:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "preference_read"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->preference_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "card_attach"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_attach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "card_detach"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_detach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "card_visible"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "branch_input"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->branch_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    .line 21
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "branch_change"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->branch_change:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "click"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "preference_write"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->preference_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "indicator_bind"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->indicator_bind:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "discovery_start"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_start:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    .line 22
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "discovery_end"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "candidate"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->candidate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "capability_gate"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->capability_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "oem_projection"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->oem_projection:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "lyric_input"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->lyric_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "drop_summary"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->drop_summary:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    .line 23
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "directory_read"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "member_add"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->member_add:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "member_remove"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->member_remove:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "directory_write"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "identity_check"

    const/16 v2, 0x15

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->identity_check:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    .line 24
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "manager_open"

    const/16 v2, 0x16

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "manager_close"

    const/16 v2, 0x17

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_close:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    const-string v1, "stale_result"

    const/16 v2, 0x18

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->stale_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    .line 19
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->$values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;
    .locals 1

    .line 19
    const-class v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;
    .locals 1

    .line 19
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->$VALUES:[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    invoke-virtual {v0}, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    return-object v0
.end method
