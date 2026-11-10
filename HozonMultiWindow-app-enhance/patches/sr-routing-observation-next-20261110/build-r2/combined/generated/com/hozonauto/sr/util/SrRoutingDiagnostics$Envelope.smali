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

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iput-object p2, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->original:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    .line 244
    nop

    .line 245
    nop

    .line 250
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
    .catchall {:try_start_4 .. :try_end_f} :catchall_32

    :try_start_f
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 251
    const/4 v2, 0x1

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    if-eqz v0, :cond_34

    iget-object v4, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v5, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    iget v8, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->source:I

    const-wide/high16 v10, -0x8000000000000000L

    const-wide/high16 v12, -0x8000000000000000L

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x4

    invoke-static/range {v4 .. v13}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->access$100(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    move-result-object v0
    :try_end_2e
    .catchall {:try_start_f .. :try_end_2e} :catchall_30

    move-object v1, v0

    goto :goto_34

    .line 253
    :catchall_30
    move-exception v0

    goto :goto_34

    :catchall_32
    move-exception v0

    move-object v3, v1

    :cond_34
    :goto_34
    move-object v6, v1

    .line 254
    :try_start_35
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->original:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 255
    iget-object v4, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v5, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    const-wide/high16 v8, -0x8000000000000000L

    const-wide/high16 v10, -0x8000000000000000L

    const/4 v7, 0x5

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->access$200(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    :try_end_46
    .catchall {:try_start_35 .. :try_end_46} :catchall_5d

    .line 261
    if-eqz v2, :cond_5c

    .line 262
    if-nez v3, :cond_52

    :try_start_4a
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_5c

    :cond_52
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_59
    .catchall {:try_start_4a .. :try_end_59} :catchall_5a

    goto :goto_5c

    .line 264
    :catchall_5a
    move-exception v0

    .line 265
    goto :goto_81

    .line 264
    :cond_5c
    :goto_5c
    goto :goto_81

    .line 256
    :catchall_5d
    move-exception v0

    .line 257
    :try_start_5e
    iget-object v4, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v5, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    const-wide/high16 v8, -0x8000000000000000L

    const-wide/high16 v10, -0x8000000000000000L

    const/4 v7, 0x6

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->access$200(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V

    .line 258
    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->access$300(Ljava/lang/Throwable;)V
    :try_end_6d
    .catchall {:try_start_5e .. :try_end_6d} :catchall_82

    .line 261
    if-eqz v2, :cond_5c

    .line 262
    if-nez v3, :cond_79

    :try_start_71
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_5c

    :cond_79
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_80
    .catchall {:try_start_71 .. :try_end_80} :catchall_5a

    goto :goto_5c

    .line 266
    :goto_81
    return-void

    .line 260
    :catchall_82
    move-exception v0

    move-object v1, v0

    .line 261
    if-eqz v2, :cond_99

    .line 262
    if-nez v3, :cond_90

    :try_start_88
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_99

    :cond_90
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_97
    .catchall {:try_start_88 .. :try_end_97} :catchall_98

    goto :goto_99

    .line 264
    :catchall_98
    move-exception v0

    :cond_99
    :goto_99
    nop

    .line 265
    throw v1
.end method
