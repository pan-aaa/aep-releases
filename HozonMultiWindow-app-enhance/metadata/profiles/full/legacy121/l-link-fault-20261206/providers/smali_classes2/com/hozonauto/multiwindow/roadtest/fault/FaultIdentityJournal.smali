.class public final Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;
.super Ljava/lang/Object;
.source "FaultIdentityJournal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;
    }
.end annotation


# static fields
.field private static final BOOLEAN_NAMES:[Ljava/lang/String;

.field private static final SEAT_NAMES:[Ljava/lang/String;


# instance fields
.field private final active:[Z

.field private failed:Z

.field private generation:J

.field private last:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

.field private final onsets:[J


# direct methods
.method static constructor <clinit>()V
    .locals 39

    .line 9
    const-string v37, "wheel:rb:sensor"

    const-string v38, "wheel:rb:not-learn"

    const-string v1, "door:lf"

    const-string v2, "door:rf"

    const-string v3, "door:lb"

    const-string v4, "door:rb"

    const-string v5, "cover:front"

    const-string v6, "cover:back"

    const-string v7, "wheel:lf:pressure-abnormal"

    const-string v8, "wheel:lf:temperature-abnormal"

    const-string v9, "wheel:lf:low-battery"

    const-string v10, "wheel:lf:leak"

    const-string v11, "wheel:lf:pressure-invalid"

    const-string v12, "wheel:lf:temperature-invalid"

    const-string v13, "wheel:lf:sensor"

    const-string v14, "wheel:lf:not-learn"

    const-string v15, "wheel:rf:pressure-abnormal"

    const-string v16, "wheel:rf:temperature-abnormal"

    const-string v17, "wheel:rf:low-battery"

    const-string v18, "wheel:rf:leak"

    const-string v19, "wheel:rf:pressure-invalid"

    const-string v20, "wheel:rf:temperature-invalid"

    const-string v21, "wheel:rf:sensor"

    const-string v22, "wheel:rf:not-learn"

    const-string v23, "wheel:lb:pressure-abnormal"

    const-string v24, "wheel:lb:temperature-abnormal"

    const-string v25, "wheel:lb:low-battery"

    const-string v26, "wheel:lb:leak"

    const-string v27, "wheel:lb:pressure-invalid"

    const-string v28, "wheel:lb:temperature-invalid"

    const-string v29, "wheel:lb:sensor"

    const-string v30, "wheel:lb:not-learn"

    const-string v31, "wheel:rb:pressure-abnormal"

    const-string v32, "wheel:rb:temperature-abnormal"

    const-string v33, "wheel:rb:low-battery"

    const-string v34, "wheel:rb:leak"

    const-string v35, "wheel:rb:pressure-invalid"

    const-string v36, "wheel:rb:temperature-invalid"

    filled-new-array/range {v1 .. v38}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->BOOLEAN_NAMES:[Ljava/lang/String;

    .line 20
    const-string v0, "belt:rear-middle"

    const-string v1, "belt:rear-right"

    const-string v2, "belt:front-left"

    const-string v3, "belt:front-right"

    const-string v4, "belt:rear-left"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->SEAT_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const/16 v0, 0x2b

    new-array v1, v0, [Z

    iput-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->active:[Z

    .line 31
    new-array v0, v0, [J

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->onsets:[J

    return-void
.end method


# virtual methods
.method public declared-synchronized capture([Z[I)Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    monitor-enter p0

    .line 36
    :try_start_7
    iget-boolean v3, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->failed:Z

    if-nez v3, :cond_f7

    if-eqz v0, :cond_f7

    array-length v3, v0

    const/16 v4, 0x26

    if-ne v3, v4, :cond_f7

    if-eqz v2, :cond_f7

    array-length v3, v2

    const/4 v5, 0x5

    if-eq v3, v5, :cond_1a

    goto/16 :goto_f7

    .line 38
    :cond_1a
    const/16 v3, 0x2b

    new-array v6, v3, [Z

    .line 39
    const/4 v7, 0x0

    invoke-static {v0, v7, v6, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 40
    move v0, v7

    :goto_23
    const/4 v8, 0x1

    if-ge v0, v5, :cond_38

    add-int/lit8 v9, v0, 0x26

    aget v10, v2, v0

    if-eq v10, v8, :cond_33

    aget v10, v2, v0

    const/4 v11, 0x2

    if-ne v10, v11, :cond_32

    goto :goto_33

    :cond_32
    move v8, v7

    :cond_33
    :goto_33
    aput-boolean v8, v6, v9

    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    .line 41
    :cond_38
    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->last:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    if-nez v0, :cond_3e

    move v0, v8

    goto :goto_3f

    :cond_3e
    move v0, v7

    .line 42
    :goto_3f
    move v2, v7

    :goto_40
    if-ge v2, v3, :cond_51

    aget-boolean v5, v6, v2

    iget-object v9, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->active:[Z

    aget-boolean v9, v9, v2

    if-eq v5, v9, :cond_4c

    move v5, v8

    goto :goto_4d

    :cond_4c
    move v5, v7

    :goto_4d
    or-int/2addr v0, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_40

    .line 43
    :cond_51
    if-nez v0, :cond_57

    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->last:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;
    :try_end_55
    .catchall {:try_start_7 .. :try_end_55} :catchall_106

    monitor-exit p0

    return-object v0

    .line 44
    :cond_57
    :try_start_57
    iget-wide v9, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->generation:J

    const-wide v11, 0x7fffffffffffffffL

    cmp-long v0, v9, v11

    if-nez v0, :cond_75

    iput-boolean v8, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->failed:Z

    new-instance v13, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    iget-wide v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->generation:J

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v17

    const/16 v18, 0x0

    const/4 v14, 0x0

    move-wide v15, v2

    invoke-direct/range {v13 .. v18}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;-><init>(ZJLjava/util/Set;Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$1;)V
    :try_end_73
    .catchall {:try_start_57 .. :try_end_73} :catchall_106

    monitor-exit p0

    return-object v13

    .line 45
    :cond_75
    :try_start_75
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 46
    move v2, v7

    :goto_7b
    const-wide/16 v9, 0x1

    if-ge v2, v3, :cond_dd

    .line 47
    aget-boolean v5, v6, v2

    if-eqz v5, :cond_ab

    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->active:[Z

    aget-boolean v5, v5, v2

    if-nez v5, :cond_ab

    .line 48
    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->onsets:[J

    aget-wide v13, v5, v2

    cmp-long v5, v13, v11

    if-nez v5, :cond_a4

    iput-boolean v8, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->failed:Z

    new-instance v13, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    iget-wide v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->generation:J

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v17

    const/16 v18, 0x0

    const/4 v14, 0x0

    move-wide v15, v2

    invoke-direct/range {v13 .. v18}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;-><init>(ZJLjava/util/Set;Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$1;)V
    :try_end_a2
    .catchall {:try_start_75 .. :try_end_a2} :catchall_106

    monitor-exit p0

    return-object v13

    .line 49
    :cond_a4
    :try_start_a4
    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->onsets:[J

    aget-wide v13, v5, v2

    add-long/2addr v13, v9

    aput-wide v13, v5, v2

    .line 51
    :cond_ab
    aget-boolean v5, v6, v2

    if-eqz v5, :cond_da

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-ge v2, v4, :cond_bb

    sget-object v9, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->BOOLEAN_NAMES:[Ljava/lang/String;

    aget-object v9, v9, v2

    goto :goto_c1

    :cond_bb
    sget-object v9, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->SEAT_NAMES:[Ljava/lang/String;

    add-int/lit8 v10, v2, -0x26

    aget-object v9, v9, v10

    :goto_c1
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, "@"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v9, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->onsets:[J

    aget-wide v9, v9, v2

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 46
    :cond_da
    add-int/lit8 v2, v2, 0x1

    goto :goto_7b

    .line 53
    :cond_dd
    iget-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->active:[Z

    invoke-static {v6, v7, v2, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 54
    iget-wide v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->generation:J

    add-long/2addr v2, v9

    iput-wide v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->generation:J

    .line 55
    new-instance v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    iget-wide v4, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->generation:J

    const/4 v7, 0x0

    const/4 v3, 0x1

    move-object v6, v0

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;-><init>(ZJLjava/util/Set;Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$1;)V

    iput-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->last:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    .line 56
    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->last:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;
    :try_end_f5
    .catchall {:try_start_a4 .. :try_end_f5} :catchall_106

    monitor-exit p0

    return-object v0

    .line 37
    :cond_f7
    :goto_f7
    :try_start_f7
    new-instance v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    iget-wide v4, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;->generation:J

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;-><init>(ZJLjava/util/Set;Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$1;)V
    :try_end_104
    .catchall {:try_start_f7 .. :try_end_104} :catchall_106

    monitor-exit p0

    return-object v2

    .line 35
    :catchall_106
    move-exception v0

    :try_start_107
    monitor-exit p0
    :try_end_108
    .catchall {:try_start_107 .. :try_end_108} :catchall_106

    throw v0
.end method
