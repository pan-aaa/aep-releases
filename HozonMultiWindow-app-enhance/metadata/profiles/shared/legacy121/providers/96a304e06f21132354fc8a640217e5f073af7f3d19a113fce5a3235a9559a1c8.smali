.class final Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;
.super Ljava/lang/Object;
.source "SteeringProbe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/collection/SteeringProbe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Property"
.end annotation


# instance fields
.field access:I

.field areaCount:I

.field attempts:J

.field config:Ljava/lang/String;

.field configRejections:J

.field error:Ljava/lang/String;

.field errors:J

.field events:J

.field final id:I

.field lastFailure:Ljava/lang/String;

.field mode:I

.field registration:Ljava/lang/String;

.field registrationFailures:J

.field type:Ljava/lang/String;


# direct methods
.method constructor <init>(I)V
    .registers 4

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const-string v0, "not_checked"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->config:Ljava/lang/String;

    const-string v0, "not_attempted"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->registration:Ljava/lang/String;

    const-string v0, "none"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->error:Ljava/lang/String;

    const-string v1, "unknown"

    iput-object v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->type:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->lastFailure:Ljava/lang/String;

    .line 44
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->access:I

    iput v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->mode:I

    iput v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->areaCount:I

    .line 46
    iput p1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->id:I

    return-void
.end method


# virtual methods
.method reset()V
    .registers 2

    .line 47
    const-string v0, "not_checked"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->config:Ljava/lang/String;

    const-string v0, "not_attempted"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->registration:Ljava/lang/String;

    const-string v0, "none"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->error:Ljava/lang/String;

    const-string v0, "unknown"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->type:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->access:I

    iput v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->mode:I

    iput v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->areaCount:I

    return-void
.end method
