.class Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;
.super Ljava/lang/Object;
.source "OemPackageDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->snapshot(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;

.field final synthetic val$event:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

.field final synthetic val$expectedSigner:Ljava/lang/String;

.field final synthetic val$nativeKey:Ljava/lang/String;

.field final synthetic val$prefix:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 183
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;->val$event:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;->val$prefix:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;->val$nativeKey:Ljava/lang/String;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;->val$expectedSigner:Ljava/lang/String;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;->val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 183
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;->val$event:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;->val$prefix:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;->val$nativeKey:Ljava/lang/String;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;->val$expectedSigner:Ljava/lang/String;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;->val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;)V

    return-void
.end method
