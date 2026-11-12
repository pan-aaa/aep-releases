.class final Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CandidateState"
.end annotation


# instance fields
.field final values:[I


# direct methods
.method constructor <init>([I)V
    .registers 2

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;->values:[I

    return-void
.end method


# virtual methods
.method fields()Ljava/lang/String;
    .registers 2

    .line 230
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;->values:[I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->fields([I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
