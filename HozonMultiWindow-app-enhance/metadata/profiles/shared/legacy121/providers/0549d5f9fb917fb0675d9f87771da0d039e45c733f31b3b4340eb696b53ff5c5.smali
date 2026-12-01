.class Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->observedProperty(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$available:Z

.field final synthetic val$id:I

.field final synthetic val$observedGeneration:I

.field final synthetic val$sample:I

.field final synthetic val$state:I


# direct methods
.method constructor <init>(IIZII)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 237
    iput p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$observedGeneration:I

    iput p2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$available:Z

    iput p4, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$sample:I

    iput p5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 238
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$000()Z

    move-result v0

    if-eqz v0, :cond_14b

    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$observedGeneration:I

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$200()I

    move-result v1

    if-eq v0, v1, :cond_10

    goto/16 :goto_14b

    .line 239
    :cond_10
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    const-string v1, "type_acc"

    const-string v2, "type_cc"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ltz v0, :cond_118

    .line 240
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$500()[Z

    move-result-object v0

    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    aget-boolean v0, v0, v5

    .line 243
    iget-boolean v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$available:Z

    if-eqz v5, :cond_75

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$700()[Z

    move-result-object v5

    iget v6, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    aget-boolean v5, v5, v6

    if-eqz v5, :cond_75

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2000()[I

    move-result-object v5

    iget v6, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    aget v5, v5, v6

    iget v6, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$sample:I

    if-eq v5, v6, :cond_75

    .line 244
    new-instance v5, Ljava/util/ArrayList;

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Ljava/util/LinkedHashMap;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_75

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 245
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Ljava/util/LinkedHashMap;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    iget-object v7, v7, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    invoke-static {v7}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2100(Ljava/lang/String;)I

    move-result v7

    iget v8, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    if-ne v7, v8, :cond_74

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Ljava/util/LinkedHashMap;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    :cond_74
    goto :goto_4d

    .line 248
    :cond_75
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$600()[Z

    move-result-object v5

    iget v6, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$available:Z

    aput-boolean v7, v5, v6

    .line 249
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1900()[I

    move-result-object v5

    iget v6, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    iget v7, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$sample:I

    aput v7, v5, v6

    .line 250
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$500()[Z

    move-result-object v5

    iget v6, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$available:Z

    if-eqz v7, :cond_aa

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$700()[Z

    move-result-object v7

    iget v8, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    aget-boolean v7, v7, v8

    if-eqz v7, :cond_aa

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2000()[I

    move-result-object v7

    iget v8, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    aget v7, v7, v8

    iget v8, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$sample:I

    if-ne v7, v8, :cond_aa

    goto :goto_ab

    :cond_aa
    move v3, v4

    :goto_ab
    aput-boolean v3, v5, v6

    .line 251
    if-eqz v0, :cond_f0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$500()[Z

    move-result-object v3

    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    aget-boolean v3, v3, v5

    if-nez v3, :cond_f0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1200()Z

    move-result v3

    if-eqz v3, :cond_f0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v3

    if-eqz v3, :cond_f0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v3

    iget-object v3, v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz v3, :cond_f0

    .line 252
    const-string v3, "type_nnp"

    const-string v5, "type_adas"

    const-string v6, "type_pilot"

    filled-new-array {v1, v6, v3, v2, v5}, [Ljava/lang/String;

    move-result-object v1

    .line 253
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    iget v3, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    aget-object v1, v1, v3

    const/4 v3, 0x0

    const/4 v5, 0x5

    invoke-static {v2, v5, v1, v3, v4}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2200(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_f0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1400(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 257
    :cond_f0
    if-nez v0, :cond_117

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$500()[Z

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$state:I

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_117

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1200()Z

    move-result v0

    if-eqz v0, :cond_117

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    if-eqz v0, :cond_117

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz v0, :cond_117

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1300(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 258
    :cond_117
    goto :goto_14a

    .line 259
    :cond_118
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$id:I

    const v5, 0x21400836

    if-ne v0, v5, :cond_120

    move v3, v4

    .line 260
    :cond_120
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$800()[Z

    move-result-object v0

    iget-boolean v4, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$available:Z

    aput-boolean v4, v0, v3

    .line 261
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$9;->val$available:Z

    if-nez v0, :cond_14a

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Ljava/util/LinkedHashMap;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v3, :cond_138

    goto :goto_139

    :cond_138
    move-object v1, v2

    :goto_139
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":4"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    :cond_14a
    :goto_14a
    return-void

    .line 238
    :cond_14b
    :goto_14b
    return-void
.end method
