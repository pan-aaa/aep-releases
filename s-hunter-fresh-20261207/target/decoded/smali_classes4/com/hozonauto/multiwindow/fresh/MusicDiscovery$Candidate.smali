.class public final Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;
.super Ljava/lang/Object;
.source "MusicDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Candidate"
.end annotation


# instance fields
.field public final availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

.field public final exported:Z

.field public final label:Ljava/lang/String;

.field public final origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

.field public final packageName:Ljava/lang/String;

.field public final permissionRequired:Z

.field public final service:Ljava/lang/String;

.field public final signers:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;ZZ)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->service:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    .line 37
    iput-object p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iput-object p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    iput-object p6, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    .line 38
    iput-boolean p7, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->exported:Z

    iput-boolean p8, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->permissionRequired:Z

    .line 39
    return-void
.end method


# virtual methods
.method public key()Ljava/lang/String;
    .locals 2

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->service:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
