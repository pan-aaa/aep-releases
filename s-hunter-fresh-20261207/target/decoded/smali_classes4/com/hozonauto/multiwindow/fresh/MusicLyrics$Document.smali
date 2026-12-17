.class final Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;
.super Ljava/lang/Object;
.source "MusicLyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Document"
.end annotation


# instance fields
.field final entries:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;",
            ">;"
        }
    .end annotation
.end field

.field identity:Ljava/lang/String;

.field final raw:Ljava/lang/String;

.field final result:I

.field final scrolling:Z

.field final synced:Z


# direct methods
.method constructor <init>(Ljava/util/ArrayList;ZZLjava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;",
            ">;ZZ",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 511
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 512
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    .line 513
    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    .line 514
    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->scrolling:Z

    .line 515
    if-nez p4, :cond_0

    const-string p4, ""

    :cond_0
    iput-object p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->raw:Ljava/lang/String;

    .line 516
    iput p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->result:I

    .line 517
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->raw:Ljava/lang/String;

    invoke-virtual {p5}, Ljava/lang/String;->hashCode()I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, "/"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->identity:Ljava/lang/String;

    .line 518
    return-void
.end method

.method static plain(Ljava/util/ArrayList;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;"
        }
    .end annotation

    .line 521
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v4, ""

    const/4 v5, 0x5

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;-><init>(Ljava/util/ArrayList;ZZLjava/lang/String;I)V

    return-object v0
.end method


# virtual methods
.method append(Ljava/lang/String;Z)V
    .locals 4

    .line 525
    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/16 v0, 0x40

    const/4 v1, 0x0

    if-lt p2, v0, :cond_0

    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 526
    :cond_0
    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;

    const-wide/16 v2, -0x1

    invoke-direct {v0, v2, v3, p1, v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;-><init>(JLjava/lang/String;Z)V

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 527
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 528
    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;->text:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 529
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/false/true"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->identity:Ljava/lang/String;

    .line 530
    return-void
.end method

.method indexAt(J)I
    .locals 7

    .line 533
    nop

    .line 534
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 535
    const/4 v1, 0x0

    const/4 v2, -0x1

    move v3, v1

    .line 536
    :goto_0
    if-gt v3, v0, :cond_1

    .line 537
    add-int v4, v3, v0

    ushr-int/lit8 v4, v4, 0x1

    .line 538
    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;

    iget-wide v5, v5, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;->timeMs:J

    cmp-long v5, v5, p1

    if-gtz v5, :cond_0

    .line 539
    nop

    .line 540
    add-int/lit8 v3, v4, 0x1

    move v2, v4

    goto :goto_1

    .line 542
    :cond_0
    add-int/lit8 v4, v4, -0x1

    move v0, v4

    .line 544
    :goto_1
    goto :goto_0

    .line 545
    :cond_1
    if-gez v2, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    return v1
.end method

.method render(JII)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;
    .locals 9

    .line 549
    const/4 v0, 0x5

    if-lt p4, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    :goto_0
    move v5, v0

    .line 550
    div-int/lit8 p4, v5, 0x2

    .line 551
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->indexAt(J)I

    move-result p3

    .line 552
    :cond_1
    const/4 p1, 0x0

    if-gez p3, :cond_2

    move p2, p1

    goto :goto_1

    :cond_2
    sub-int p2, p3, p4

    .line 553
    :goto_1
    new-instance v2, Landroid/text/SpannableStringBuilder;

    invoke-direct {v2}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 554
    nop

    .line 555
    move v4, p1

    :goto_2
    if-ge p1, v5, :cond_9

    .line 556
    if-eqz p1, :cond_3

    const/16 p4, 0xa

    invoke-virtual {v2, p4}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 557
    :cond_3
    add-int p4, p2, p1

    .line 558
    const-string v0, " "

    if-ltz p4, :cond_5

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p4, v1, :cond_4

    goto :goto_3

    :cond_4
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$1800(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_5
    :goto_3
    move-object v1, v0

    .line 559
    :goto_4
    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    .line 560
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_6

    goto :goto_5

    :cond_6
    move-object v0, v1

    :goto_5
    invoke-virtual {v2, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 561
    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    .line 562
    const/16 v1, 0x21

    if-ltz p3, :cond_8

    if-ne p4, p3, :cond_8

    iget-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge p4, v6, :cond_8

    .line 563
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v4, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;

    .line 564
    iget-boolean v4, p4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;->interlude:Z

    .line 565
    new-instance v6, Landroid/text/style/ForegroundColorSpan;

    iget-boolean p4, p4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;->interlude:Z

    if-eqz p4, :cond_7

    const/16 p4, 0xcd

    const/16 v7, 0x40

    const/16 v8, 0xff

    invoke-static {v8, p4, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result p4

    goto :goto_6

    :cond_7
    const/4 p4, -0x1

    :goto_6
    invoke-direct {v6, p4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v2, v6, v3, v0, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 567
    new-instance p4, Landroid/text/style/StyleSpan;

    const/4 v6, 0x1

    invoke-direct {p4, v6}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v2, p4, v3, v0, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 568
    goto :goto_7

    .line 569
    :cond_8
    new-instance p4, Landroid/text/style/ForegroundColorSpan;

    const/16 v6, 0xbe

    const/16 v7, 0xc8

    const/16 v8, 0xb4

    invoke-static {v8, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-direct {p4, v6}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v2, p4, v3, v0, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 555
    :goto_7
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_2

    .line 573
    :cond_9
    new-instance v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;

    const/4 v3, 0x1

    iget v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->result:I

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;-><init>(Ljava/lang/CharSequence;ZZII)V

    return-object v1
.end method
