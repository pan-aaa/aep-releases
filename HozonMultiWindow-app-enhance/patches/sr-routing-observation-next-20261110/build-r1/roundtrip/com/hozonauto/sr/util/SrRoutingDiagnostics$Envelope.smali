.class final Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;
.super Ljava/lang/Object;
.source "SrRoutingDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/SrRoutingDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Envelope"
.end annotation


# instance fields
.field final original:Ljava/lang/Runnable;

.field final r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

.field final s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;


# direct methods
.method constructor <init>(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Ljava/lang/Runnable;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;)V
    .registers 4

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iput-object p2, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->original:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 234
    nop

    .line 235
    nop

    .line 240
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_4
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_2b

    :try_start_f
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 241
    const/4 v2, 0x1

    iget-object v4, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v5, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    iget v8, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->source:I

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x4

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->access$100(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIII)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    move-result-object v1
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_29

    goto :goto_2d

    .line 243
    :catchall_29
    move-exception v0

    goto :goto_2d

    :catchall_2b
    move-exception v0

    move-object v3, v1

    :goto_2d
    move-object v6, v1

    .line 244
    :try_start_2e
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->original:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 245
    iget-object v4, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v5, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    const-wide/high16 v8, -0x8000000000000000L

    const-wide/high16 v10, -0x8000000000000000L

    const/4 v7, 0x5

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->access$200(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    :try_end_3f
    .catchall {:try_start_2e .. :try_end_3f} :catchall_56

    .line 251
    if-eqz v2, :cond_55

    .line 252
    if-nez v3, :cond_4b

    :try_start_43
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_55

    :cond_4b
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_52
    .catchall {:try_start_43 .. :try_end_52} :catchall_53

    goto :goto_55

    .line 254
    :catchall_53
    move-exception v0

    .line 255
    goto :goto_7a

    .line 254
    :cond_55
    :goto_55
    goto :goto_7a

    .line 246
    :catchall_56
    move-exception v0

    .line 247
    :try_start_57
    iget-object v4, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v5, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    const-wide/high16 v8, -0x8000000000000000L

    const-wide/high16 v10, -0x8000000000000000L

    const/4 v7, 0x6

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->access$200(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V

    .line 248
    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->access$300(Ljava/lang/Throwable;)V
    :try_end_66
    .catchall {:try_start_57 .. :try_end_66} :catchall_7b

    .line 251
    if-eqz v2, :cond_55

    .line 252
    if-nez v3, :cond_72

    :try_start_6a
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_55

    :cond_72
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_79
    .catchall {:try_start_6a .. :try_end_79} :catchall_53

    goto :goto_55

    .line 256
    :goto_7a
    return-void

    .line 250
    :catchall_7b
    move-exception v0

    move-object v1, v0

    .line 251
    if-eqz v2, :cond_92

    .line 252
    if-nez v3, :cond_89

    :try_start_81
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_92

    :cond_89
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_90
    .catchall {:try_start_81 .. :try_end_90} :catchall_91

    goto :goto_92

    .line 254
    :catchall_91
    move-exception v0

    :cond_92
    :goto_92
    nop

    .line 255
    throw v1
.end method
