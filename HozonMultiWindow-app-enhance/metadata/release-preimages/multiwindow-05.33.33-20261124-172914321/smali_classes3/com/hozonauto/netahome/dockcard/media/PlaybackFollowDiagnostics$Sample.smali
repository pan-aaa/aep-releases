.class final Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;
.super Ljava/lang/Object;
.source "PlaybackFollowDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sample"
.end annotation


# instance fields
.field actions:J

.field attempt:J

.field await:J

.field browser:J

.field card:J

.field connection:J

.field desktop:J

.field duration:J

.field errors:J

.field event:J

.field flags:I

.field gate:I

.field input:J

.field kind:I

.field lane:J

.field mask:I

.field now:J

.field observation:J

.field origin:I

.field phase:I

.field position:J

.field present:I

.field publication:J

.field route:I

.field sample:J

.field selection:J

.field source:I

.field sourceSlot:I

.field speedBits:I

.field suppressed:J

.field track:J

.field update:J


# direct methods
.method constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method fields()Ljava/lang/String;
    .registers 4

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " lane_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->lane:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " event_seq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->event:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " phase="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->phase:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " input_seq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->input:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " publication_seq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->publication:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " browser_lane="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->browser:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sample_seq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->sample:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " state_present="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->present:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " state_enum="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->kind:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " position_ms="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->position:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " update_ms="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->update:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " speed_bits="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->speedBits:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " actions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->actions:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sample_now_ms="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->now:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " duration_ms="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->duration:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " await_update_ms="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->await:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->gate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " failure_mask="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->flags:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " route="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->route:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " input_source="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->source:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " desktop_epoch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->desktop:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " card_epoch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->card:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " observation_epoch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->observation:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " intent_origin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->origin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " track_epoch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->track:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " phase_attempt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->attempt:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " phase_suppressed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->suppressed:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " diagnostic_errors="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->errors:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method sameKind(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;)Z
    .registers 6

    .line 48
    if-eqz p1, :cond_78

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->present:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->present:I

    if-ne v0, v1, :cond_78

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->kind:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->kind:I

    if-ne v0, v1, :cond_78

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->gate:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->gate:I

    if-ne v0, v1, :cond_78

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->flags:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->flags:I

    if-ne v0, v1, :cond_78

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->route:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->route:I

    if-ne v0, v1, :cond_78

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->source:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->source:I

    if-ne v0, v1, :cond_78

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->origin:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->origin:I

    if-ne v0, v1, :cond_78

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    if-ne v0, v1, :cond_78

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->desktop:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->desktop:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_78

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->card:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->card:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_78

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->observation:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->observation:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_78

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->sourceSlot:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->sourceSlot:I

    if-ne v0, v1, :cond_78

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->selection:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->selection:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_78

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->connection:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->connection:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_78

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->actions:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->actions:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_78

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->speedBits:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->speedBits:I

    if-ne v0, v1, :cond_78

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->track:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->track:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_78

    const/4 p1, 0x1

    goto :goto_79

    :cond_78
    const/4 p1, 0x0

    :goto_79
    return p1
.end method
