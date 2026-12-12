.class Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->realState(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$event:I

.field final synthetic val$observedGeneration:I

.field final synthetic val$raw:I


# direct methods
.method constructor <init>(III)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 370
    iput p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$observedGeneration:I

    iput p2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$event:I

    iput p3, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$raw:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 371
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$000()Z

    move-result v0

    if-eqz v0, :cond_cf

    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$observedGeneration:I

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$100()I

    move-result v1

    if-eq v0, v1, :cond_10

    goto/16 :goto_cf

    .line 372
    :cond_10
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$event:I

    const/16 v1, 0x3e8

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v0, v1, :cond_1c

    move v0, v4

    goto :goto_3d

    :cond_1c
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$event:I

    const/16 v1, 0x7d0

    if-ne v0, v1, :cond_24

    move v0, v5

    goto :goto_3d

    :cond_24
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$event:I

    const/16 v1, 0xbb8

    if-ne v0, v1, :cond_2c

    move v0, v2

    goto :goto_3d

    :cond_2c
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$event:I

    const/16 v1, 0xfa0

    if-ne v0, v1, :cond_34

    move v0, v3

    goto :goto_3d

    :cond_34
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$event:I

    const/16 v1, 0xfa2

    if-ne v0, v1, :cond_3c

    const/4 v0, 0x4

    goto :goto_3d

    :cond_3c
    const/4 v0, -0x1

    .line 373
    :goto_3d
    if-gez v0, :cond_40

    return-void

    .line 374
    :cond_40
    if-nez v0, :cond_44

    const/4 v3, 0x7

    goto :goto_50

    :cond_44
    if-ne v0, v5, :cond_48

    const/4 v3, 0x5

    goto :goto_50

    :cond_48
    if-ne v0, v2, :cond_4c

    const/4 v3, 0x6

    goto :goto_50

    :cond_4c
    if-ne v0, v3, :cond_4f

    goto :goto_50

    :cond_4f
    move v3, v5

    .line 375
    :goto_50
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$900()[Z

    move-result-object v1

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1000()[Z

    move-result-object v2

    aget-boolean v2, v2, v0

    if-eqz v2, :cond_70

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2500()[I

    move-result-object v2

    aget v2, v2, v0

    iget v6, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$raw:I

    if-ne v2, v6, :cond_70

    iget v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$raw:I

    if-ltz v2, :cond_70

    iget v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$raw:I

    if-gt v2, v3, :cond_70

    move v2, v5

    goto :goto_71

    :cond_70
    move v2, v4

    :goto_71
    aput-boolean v2, v1, v0

    .line 376
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$900()[Z

    move-result-object v1

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_89

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()[Z

    move-result-object v1

    aput-boolean v5, v1, v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2600()[I

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$raw:I

    aput v2, v1, v0

    .line 377
    :cond_89
    iget v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$raw:I

    if-ltz v1, :cond_91

    iget v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$8;->val$raw:I

    if-le v1, v3, :cond_ce

    .line 378
    :cond_91
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()[Z

    move-result-object v1

    aput-boolean v4, v1, v0

    .line 379
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$800()Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ce

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 380
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$800()Ljava/util/LinkedHashMap;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    .line 381
    iget-object v3, v3, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2700(Ljava/lang/String;)I

    move-result v3

    if-ne v3, v0, :cond_cd

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$800()Ljava/util/LinkedHashMap;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    :cond_cd
    goto :goto_a8

    .line 384
    :cond_ce
    return-void

    .line 371
    :cond_cf
    :goto_cf
    return-void
.end method
