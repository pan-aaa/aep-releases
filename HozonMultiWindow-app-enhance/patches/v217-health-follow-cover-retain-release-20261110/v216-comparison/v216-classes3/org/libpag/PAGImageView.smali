.class public Lorg/libpag/PAGImageView;
.super Landroid/view/View;
.source "SourceFile"

# interfaces
.implements Lorg/libpag/PAGAnimator$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/libpag/PAGImageView$PAGImageViewListener;
    }
.end annotation


# instance fields
.field private volatile A:I

.field private volatile B:I

.field C:Landroid/graphics/Paint;

.field private volatile D:Z

.field private volatile E:Z

.field private F:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private G:Z

.field private a:Lorg/libpag/PAGAnimator;

.field private b:F

.field private final c:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected volatile d:Lorg/libpag/c$a;

.field private final e:Ljava/lang/Object;

.field private volatile f:Landroid/graphics/Bitmap;

.field private volatile g:Landroid/graphics/Bitmap;

.field private volatile h:Landroid/hardware/HardwareBuffer;

.field private volatile i:Landroid/graphics/Bitmap;

.field private volatile j:Landroid/hardware/HardwareBuffer;

.field private k:Landroid/graphics/Matrix;

.field private final l:Ljava/util/concurrent/ConcurrentHashMap;

.field private m:Ljava/lang/String;

.field private n:Lorg/libpag/PAGComposition;

.field private o:I

.field private volatile p:Landroid/graphics/Matrix;

.field private q:F

.field private r:Z

.field private volatile s:Z

.field private t:I

.field private u:I

.field v:I

.field w:J

.field private final x:Ljava/util/ArrayList;

.field private volatile y:I

.field private volatile z:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "pag"

    .line 1
    invoke-static {v0}, Lorg/extra/tools/a;->b(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 1
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 p1, 0x41f00000    # 30.0f

    .line 2
    iput p1, p0, Lorg/libpag/PAGImageView;->b:F

    .line 3
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4
    new-instance p1, Lorg/libpag/c$a;

    invoke-direct {p1}, Lorg/libpag/c$a;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    .line 5
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->e:Ljava/lang/Object;

    .line 12
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->l:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 p1, 0x2

    .line 125
    iput p1, p0, Lorg/libpag/PAGImageView;->o:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 172
    iput p1, p0, Lorg/libpag/PAGImageView;->q:F

    .line 203
    iput-boolean v0, p0, Lorg/libpag/PAGImageView;->r:Z

    .line 215
    iput-boolean v0, p0, Lorg/libpag/PAGImageView;->s:Z

    .line 234
    iput v0, p0, Lorg/libpag/PAGImageView;->u:I

    const/4 p1, -0x1

    .line 357
    iput p1, p0, Lorg/libpag/PAGImageView;->v:I

    const-wide/16 v1, 0x0

    .line 381
    iput-wide v1, p0, Lorg/libpag/PAGImageView;->w:J

    .line 406
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->x:Ljava/util/ArrayList;

    const/4 p1, 0x0

    .line 446
    iput-object p1, p0, Lorg/libpag/PAGImageView;->C:Landroid/graphics/Paint;

    .line 454
    iput-boolean v0, p0, Lorg/libpag/PAGImageView;->D:Z

    .line 456
    iput-boolean v0, p0, Lorg/libpag/PAGImageView;->E:Z

    .line 536
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->F:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 637
    iput-boolean v0, p0, Lorg/libpag/PAGImageView;->G:Z

    .line 638
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->e()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    .line 639
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 p1, 0x41f00000    # 30.0f

    .line 640
    iput p1, p0, Lorg/libpag/PAGImageView;->b:F

    .line 641
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 642
    new-instance p1, Lorg/libpag/c$a;

    invoke-direct {p1}, Lorg/libpag/c$a;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    .line 643
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->e:Ljava/lang/Object;

    .line 650
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->l:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 p1, 0x2

    .line 763
    iput p1, p0, Lorg/libpag/PAGImageView;->o:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 810
    iput p1, p0, Lorg/libpag/PAGImageView;->q:F

    .line 841
    iput-boolean p2, p0, Lorg/libpag/PAGImageView;->r:Z

    .line 853
    iput-boolean p2, p0, Lorg/libpag/PAGImageView;->s:Z

    .line 872
    iput p2, p0, Lorg/libpag/PAGImageView;->u:I

    const/4 p1, -0x1

    .line 995
    iput p1, p0, Lorg/libpag/PAGImageView;->v:I

    const-wide/16 v0, 0x0

    .line 1019
    iput-wide v0, p0, Lorg/libpag/PAGImageView;->w:J

    .line 1044
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->x:Ljava/util/ArrayList;

    const/4 p1, 0x0

    .line 1084
    iput-object p1, p0, Lorg/libpag/PAGImageView;->C:Landroid/graphics/Paint;

    .line 1092
    iput-boolean p2, p0, Lorg/libpag/PAGImageView;->D:Z

    .line 1094
    iput-boolean p2, p0, Lorg/libpag/PAGImageView;->E:Z

    .line 1174
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->F:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1275
    iput-boolean p2, p0, Lorg/libpag/PAGImageView;->G:Z

    .line 1276
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->e()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    .line 1277
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p1, 0x41f00000    # 30.0f

    .line 1278
    iput p1, p0, Lorg/libpag/PAGImageView;->b:F

    .line 1279
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1280
    new-instance p1, Lorg/libpag/c$a;

    invoke-direct {p1}, Lorg/libpag/c$a;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    .line 1281
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->e:Ljava/lang/Object;

    .line 1288
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->l:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 p1, 0x2

    .line 1401
    iput p1, p0, Lorg/libpag/PAGImageView;->o:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 1448
    iput p1, p0, Lorg/libpag/PAGImageView;->q:F

    .line 1479
    iput-boolean p2, p0, Lorg/libpag/PAGImageView;->r:Z

    .line 1491
    iput-boolean p2, p0, Lorg/libpag/PAGImageView;->s:Z

    .line 1510
    iput p2, p0, Lorg/libpag/PAGImageView;->u:I

    const/4 p1, -0x1

    .line 1633
    iput p1, p0, Lorg/libpag/PAGImageView;->v:I

    const-wide/16 v0, 0x0

    .line 1657
    iput-wide v0, p0, Lorg/libpag/PAGImageView;->w:J

    .line 1682
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->x:Ljava/util/ArrayList;

    const/4 p1, 0x0

    .line 1722
    iput-object p1, p0, Lorg/libpag/PAGImageView;->C:Landroid/graphics/Paint;

    .line 1730
    iput-boolean p2, p0, Lorg/libpag/PAGImageView;->D:Z

    .line 1732
    iput-boolean p2, p0, Lorg/libpag/PAGImageView;->E:Z

    .line 1812
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p3, 0x1

    invoke-direct {p1, p3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lorg/libpag/PAGImageView;->F:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1913
    iput-boolean p2, p0, Lorg/libpag/PAGImageView;->G:Z

    .line 1914
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->e()V

    return-void
.end method

.method private static native ContentVersion(Lorg/libpag/PAGComposition;)I
.end method

.method public static MaxDiskCache()J
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    invoke-static {}, Lorg/libpag/PAGDiskCache;->MaxDiskSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public static SetMaxDiskCache(J)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    invoke-static {p0, p1}, Lorg/libpag/PAGDiskCache;->SetMaxDiskSize(J)V

    return-void
.end method

.method private a(Ljava/lang/String;)Lorg/libpag/PAGComposition;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "assets://"

    .line 4
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const/16 v1, 0x9

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/libpag/PAGFile;->Load(Landroid/content/res/AssetManager;Ljava/lang/String;)Lorg/libpag/PAGFile;

    move-result-object p1

    goto :goto_23

    .line 7
    :cond_1f
    invoke-static {p1}, Lorg/libpag/PAGFile;->Load(Ljava/lang/String;)Lorg/libpag/PAGFile;

    move-result-object p1

    :goto_23
    return-object p1
.end method

.method private synthetic a(Ljava/lang/String;FLorg/libpag/PAGFile$LoadListener;)V
    .registers 4

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/libpag/PAGImageView;->setPath(Ljava/lang/String;F)Z

    if-eqz p3, :cond_c

    .line 3
    iget-object p1, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    check-cast p1, Lorg/libpag/PAGFile;

    invoke-interface {p3, p1}, Lorg/libpag/PAGFile$LoadListener;->onLoad(Lorg/libpag/PAGFile;)V

    :cond_c
    return-void
.end method

.method private a(Ljava/lang/String;Lorg/libpag/PAGComposition;F)V
    .registers 6

    .line 8
    iget-object v0, p0, Lorg/libpag/PAGImageView;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 9
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->e()V

    .line 10
    iput p3, p0, Lorg/libpag/PAGImageView;->b:F

    const/4 p3, 0x0

    .line 11
    iput-object p3, p0, Lorg/libpag/PAGImageView;->p:Landroid/graphics/Matrix;

    .line 12
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->i()V

    .line 13
    iput-object p1, p0, Lorg/libpag/PAGImageView;->m:Ljava/lang/String;

    .line 14
    iput-object p2, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    const/4 p1, 0x0

    .line 15
    iput p1, p0, Lorg/libpag/PAGImageView;->t:I

    .line 16
    iget-object p1, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    if-nez p2, :cond_21

    const-wide/16 p2, 0x0

    goto :goto_25

    :cond_21
    invoke-virtual {p2}, Lorg/libpag/PAGLayer;->getProgress()D

    move-result-wide p2

    :goto_25
    invoke-virtual {p1, p2, p3}, Lorg/libpag/PAGAnimator;->setProgress(D)V

    .line 17
    iget-object p1, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    if-nez p1, :cond_2f

    const-wide/16 p1, 0x0

    goto :goto_33

    :cond_2f
    invoke-virtual {p1}, Lorg/libpag/PAGLayer;->duration()J

    move-result-wide p1

    :goto_33
    iput-wide p1, p0, Lorg/libpag/PAGImageView;->w:J

    .line 18
    iget-boolean p3, p0, Lorg/libpag/PAGImageView;->G:Z

    if-eqz p3, :cond_3e

    .line 19
    iget-object p3, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {p3, p1, p2}, Lorg/libpag/PAGAnimator;->setDuration(J)V

    .line 21
    :cond_3e
    iget-object p1, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {p1}, Lorg/libpag/PAGAnimator;->update()V

    return-void
.end method

.method private a()Z
    .registers 3

    .line 22
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->b()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->a()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 23
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->c()I

    move-result v0

    iput v0, p0, Lorg/libpag/PAGImageView;->u:I

    .line 25
    :cond_18
    iget-object v0, p0, Lorg/libpag/PAGImageView;->l:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    iget v1, p0, Lorg/libpag/PAGImageView;->u:I

    if-ne v0, v1, :cond_24

    const/4 v0, 0x1

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    :goto_25
    return v0
.end method

.method private a(I)Z
    .registers 9

    .line 26
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->b()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_fa

    iget-object v0, p0, Lorg/libpag/PAGImageView;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_13

    goto/16 :goto_fa

    .line 29
    :cond_13
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->b()V

    .line 30
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->j()V

    .line 31
    iget-object v0, p0, Lorg/libpag/PAGImageView;->l:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    const/4 v2, 0x1

    if-eqz v0, :cond_2b

    .line 33
    iput-object v0, p0, Lorg/libpag/PAGImageView;->f:Landroid/graphics/Bitmap;

    return v2

    .line 36
    :cond_2b
    iget-object v0, p0, Lorg/libpag/PAGImageView;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_34

    return v1

    .line 39
    :cond_34
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->a()Z

    move-result v0

    if-nez v0, :cond_3d

    return v1

    .line 42
    :cond_3d
    iget-boolean v0, p0, Lorg/libpag/PAGImageView;->E:Z

    if-nez v0, :cond_4a

    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0, p1}, Lorg/libpag/c$a;->a(I)Z

    move-result v0

    if-nez v0, :cond_4a

    return v2

    .line 45
    :cond_4a
    iget-object v0, p0, Lorg/libpag/PAGImageView;->e:Ljava/lang/Object;

    monitor-enter v0

    .line 46
    :try_start_4d
    iget-object v3, p0, Lorg/libpag/PAGImageView;->g:Landroid/graphics/Bitmap;

    const/16 v4, 0x1a

    if-eqz v3, :cond_57

    iget-boolean v3, p0, Lorg/libpag/PAGImageView;->r:Z

    if-eqz v3, :cond_77

    .line 47
    :cond_57
    iget-object v3, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    iget v3, v3, Lorg/libpag/c$a;->a:I

    iget-object v5, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    iget v5, v5, Lorg/libpag/c$a;->b:I

    invoke-static {v3, v5, v1}, Lorg/libpag/a;->a(IIZ)Landroid/util/Pair;

    move-result-object v3

    .line 49
    iget-object v5, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-nez v5, :cond_69

    .line 50
    monitor-exit v0

    return v1

    .line 52
    :cond_69
    check-cast v5, Landroid/graphics/Bitmap;

    iput-object v5, p0, Lorg/libpag/PAGImageView;->g:Landroid/graphics/Bitmap;

    .line 53
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v5, v4, :cond_77

    .line 54
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Landroid/hardware/HardwareBuffer;

    iput-object v3, p0, Lorg/libpag/PAGImageView;->h:Landroid/hardware/HardwareBuffer;

    .line 57
    :cond_77
    iget-object v3, p0, Lorg/libpag/PAGImageView;->g:Landroid/graphics/Bitmap;

    if-nez v3, :cond_7d

    .line 58
    monitor-exit v0

    return v1

    .line 62
    :cond_7d
    iget-boolean v3, p0, Lorg/libpag/PAGImageView;->r:Z

    if-nez v3, :cond_c3

    .line 63
    iget-object v3, p0, Lorg/libpag/PAGImageView;->i:Landroid/graphics/Bitmap;

    if-nez v3, :cond_a7

    .line 64
    iget-object v3, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    iget v3, v3, Lorg/libpag/c$a;->a:I

    iget-object v5, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    iget v5, v5, Lorg/libpag/c$a;->b:I

    invoke-static {v3, v5, v1}, Lorg/libpag/a;->a(IIZ)Landroid/util/Pair;

    move-result-object v3

    .line 65
    iget-object v5, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-nez v5, :cond_97

    .line 66
    monitor-exit v0

    return v1

    .line 68
    :cond_97
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v5, v4, :cond_a1

    .line 69
    iget-object v4, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/HardwareBuffer;

    iput-object v4, p0, Lorg/libpag/PAGImageView;->j:Landroid/hardware/HardwareBuffer;

    .line 71
    :cond_a1
    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Landroid/graphics/Bitmap;

    iput-object v3, p0, Lorg/libpag/PAGImageView;->i:Landroid/graphics/Bitmap;

    .line 73
    :cond_a7
    iget-object v3, p0, Lorg/libpag/PAGImageView;->F:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_b4

    .line 74
    iget-object v3, p0, Lorg/libpag/PAGImageView;->g:Landroid/graphics/Bitmap;

    .line 75
    iget-object v4, p0, Lorg/libpag/PAGImageView;->h:Landroid/hardware/HardwareBuffer;

    goto :goto_b8

    .line 77
    :cond_b4
    iget-object v3, p0, Lorg/libpag/PAGImageView;->i:Landroid/graphics/Bitmap;

    .line 78
    iget-object v4, p0, Lorg/libpag/PAGImageView;->j:Landroid/hardware/HardwareBuffer;

    .line 80
    :goto_b8
    iget-object v5, p0, Lorg/libpag/PAGImageView;->F:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    xor-int/2addr v6, v2

    invoke-virtual {v5, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_c7

    .line 82
    :cond_c3
    iget-object v4, p0, Lorg/libpag/PAGImageView;->h:Landroid/hardware/HardwareBuffer;

    .line 83
    iget-object v3, p0, Lorg/libpag/PAGImageView;->g:Landroid/graphics/Bitmap;

    :goto_c7
    if-eqz v4, :cond_d3

    .line 86
    iget-object v5, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v5, p1, v4}, Lorg/libpag/c$a;->a(ILandroid/hardware/HardwareBuffer;)Z

    move-result v4

    if-nez v4, :cond_e0

    .line 87
    monitor-exit v0

    return v1

    .line 90
    :cond_d3
    iget-object v4, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v4, v3, p1}, Lorg/libpag/c$a;->a(Landroid/graphics/Bitmap;I)Z

    move-result v4

    if-nez v4, :cond_dd

    .line 91
    monitor-exit v0

    return v1

    .line 93
    :cond_dd
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->prepareToDraw()V

    .line 95
    :cond_e0
    iput-object v3, p0, Lorg/libpag/PAGImageView;->f:Landroid/graphics/Bitmap;

    .line 96
    monitor-exit v0
    :try_end_e3
    .catchall {:try_start_4d .. :try_end_e3} :catchall_f7

    .line 97
    iget-boolean v0, p0, Lorg/libpag/PAGImageView;->r:Z

    if-eqz v0, :cond_f6

    iget-object v0, p0, Lorg/libpag/PAGImageView;->f:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_f6

    .line 98
    iget-object v0, p0, Lorg/libpag/PAGImageView;->l:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v1, p0, Lorg/libpag/PAGImageView;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f6
    return v2

    :catchall_f7
    move-exception p1

    .line 99
    :try_start_f8
    monitor-exit v0
    :try_end_f9
    .catchall {:try_start_f8 .. :try_end_f9} :catchall_f7

    throw p1

    :cond_fa
    :goto_fa
    return v1
.end method

.method private b()V
    .registers 6

    .line 1
    iget-boolean v0, p0, Lorg/libpag/PAGImageView;->s:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_9

    .line 3
    iput-boolean v2, p0, Lorg/libpag/PAGImageView;->s:Z

    move v2, v1

    .line 5
    :cond_9
    iget-object v0, p0, Lorg/libpag/PAGImageView;->m:Ljava/lang/String;

    if-nez v0, :cond_20

    iget-object v0, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    if-eqz v0, :cond_20

    .line 6
    invoke-static {v0}, Lorg/libpag/PAGImageView;->ContentVersion(Lorg/libpag/PAGComposition;)I

    move-result v0

    .line 7
    iget v3, p0, Lorg/libpag/PAGImageView;->v:I

    if-ltz v3, :cond_1c

    if-eq v3, v0, :cond_1c

    goto :goto_1d

    :cond_1c
    move v1, v2

    .line 10
    :goto_1d
    iput v0, p0, Lorg/libpag/PAGImageView;->v:I

    move v2, v1

    :cond_20
    if-eqz v2, :cond_44

    .line 13
    iget-object v0, p0, Lorg/libpag/PAGImageView;->l:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 14
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->a()Z

    move-result v0

    if-nez v0, :cond_44

    .line 15
    iget-object v0, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    if-nez v0, :cond_39

    .line 17
    iget-object v0, p0, Lorg/libpag/PAGImageView;->m:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/libpag/PAGImageView;->a(Ljava/lang/String;)Lorg/libpag/PAGComposition;

    move-result-object v0

    .line 19
    :cond_39
    iget-object v1, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    iget v2, p0, Lorg/libpag/PAGImageView;->y:I

    iget v3, p0, Lorg/libpag/PAGImageView;->z:I

    iget v4, p0, Lorg/libpag/PAGImageView;->b:F

    invoke-virtual {v1, v0, v2, v3, v4}, Lorg/libpag/c$a;->a(Lorg/libpag/PAGComposition;IIF)Z

    :cond_44
    return-void
.end method

.method private c()V
    .registers 4

    .line 1
    iget-boolean v0, p0, Lorg/libpag/PAGImageView;->D:Z

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-direct {p0}, Lorg/libpag/PAGImageView;->d()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 2
    :goto_13
    iget-boolean v1, p0, Lorg/libpag/PAGImageView;->G:Z

    if-ne v1, v0, :cond_18

    return-void

    .line 5
    :cond_18
    iput-boolean v0, p0, Lorg/libpag/PAGImageView;->G:Z

    if-eqz v0, :cond_32

    .line 7
    iget-object v0, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Lorg/libpag/PAGLayer;->duration()J

    move-result-wide v0

    goto :goto_27

    :cond_25
    iget-wide v0, p0, Lorg/libpag/PAGImageView;->w:J

    .line 8
    :goto_27
    iget-object v2, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {v2, v0, v1}, Lorg/libpag/PAGAnimator;->setDuration(J)V

    .line 9
    iget-object v0, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->update()V

    goto :goto_39

    .line 11
    :cond_32
    iget-object v0, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/libpag/PAGAnimator;->setDuration(J)V

    :goto_39
    return-void
.end method

.method private d()Z
    .registers 2

    .line 1
    iget v0, p0, Lorg/libpag/PAGImageView;->y:I

    if-lez v0, :cond_a

    iget v0, p0, Lorg/libpag/PAGImageView;->z:I

    if-lez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private e()V
    .registers 3

    .line 1
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lorg/libpag/PAGImageView;->C:Landroid/graphics/Paint;

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/libpag/PAGAnimator;->a(Landroid/content/Context;Lorg/libpag/PAGAnimator$Listener;)Lorg/libpag/PAGAnimator;

    move-result-object v0

    iput-object v0, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    return-void
.end method

.method private g()V
    .registers 6

    .line 1
    iget v0, p0, Lorg/libpag/PAGImageView;->o:I

    if-nez v0, :cond_5

    return-void

    .line 4
    :cond_5
    iget-object v1, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    iget v1, v1, Lorg/libpag/c$a;->a:I

    iget-object v2, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    iget v2, v2, Lorg/libpag/c$a;->b:I

    iget v3, p0, Lorg/libpag/PAGImageView;->y:I

    iget v4, p0, Lorg/libpag/PAGImageView;->z:I

    invoke-static {v0, v1, v2, v3, v4}, Lorg/libpag/c;->a(IIIII)Landroid/graphics/Matrix;

    move-result-object v0

    iput-object v0, p0, Lorg/libpag/PAGImageView;->p:Landroid/graphics/Matrix;

    return-void
.end method

.method private h()V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->b()Z

    move-result v0

    if-nez v0, :cond_13

    iget v0, p0, Lorg/libpag/PAGImageView;->u:I

    if-nez v0, :cond_13

    iget v0, p0, Lorg/libpag/PAGImageView;->y:I

    if-lez v0, :cond_13

    .line 2
    invoke-virtual {p0}, Lorg/libpag/PAGImageView;->f()V

    .line 4
    :cond_13
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->b()Z

    move-result v0

    iget-object v1, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v1}, Lorg/libpag/c$a;->a()Z

    move-result v1

    and-int/2addr v0, v1

    if-eqz v0, :cond_2a

    .line 5
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->c()I

    move-result v0

    iput v0, p0, Lorg/libpag/PAGImageView;->u:I

    :cond_2a
    return-void
.end method

.method private i()V
    .registers 5

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->e:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 2
    :try_start_4
    iput-object v1, p0, Lorg/libpag/PAGImageView;->f:Landroid/graphics/Bitmap;

    .line 3
    iput-object v1, p0, Lorg/libpag/PAGImageView;->g:Landroid/graphics/Bitmap;

    .line 4
    iput-object v1, p0, Lorg/libpag/PAGImageView;->i:Landroid/graphics/Bitmap;

    .line 5
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_26

    .line 6
    iget-object v2, p0, Lorg/libpag/PAGImageView;->h:Landroid/hardware/HardwareBuffer;

    if-eqz v2, :cond_1b

    .line 7
    iget-object v2, p0, Lorg/libpag/PAGImageView;->h:Landroid/hardware/HardwareBuffer;

    invoke-virtual {v2}, Landroid/hardware/HardwareBuffer;->close()V

    .line 8
    iput-object v1, p0, Lorg/libpag/PAGImageView;->h:Landroid/hardware/HardwareBuffer;

    .line 10
    :cond_1b
    iget-object v2, p0, Lorg/libpag/PAGImageView;->j:Landroid/hardware/HardwareBuffer;

    if-eqz v2, :cond_26

    .line 11
    iget-object v2, p0, Lorg/libpag/PAGImageView;->j:Landroid/hardware/HardwareBuffer;

    invoke-virtual {v2}, Landroid/hardware/HardwareBuffer;->close()V

    .line 12
    iput-object v1, p0, Lorg/libpag/PAGImageView;->j:Landroid/hardware/HardwareBuffer;

    .line 15
    :cond_26
    monitor-exit v0

    return-void

    :catchall_28
    move-exception v1

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_4 .. :try_end_2a} :catchall_28

    throw v1
.end method

.method private j()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->a()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 2
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->d()V

    :cond_b
    return-void
.end method

.method public static synthetic lambda$eSCKVrYZ8xsJYESQNLNZaksCvc0(Lorg/libpag/PAGImageView;Ljava/lang/String;FLorg/libpag/PAGFile$LoadListener;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lorg/libpag/PAGImageView;->a(Ljava/lang/String;FLorg/libpag/PAGFile$LoadListener;)V

    return-void
.end method


# virtual methods
.method public addListener(Lorg/libpag/PAGImageView$PAGImageViewListener;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->x:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public cacheAllFramesInMemory()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Lorg/libpag/PAGImageView;->r:Z

    return v0
.end method

.method public currentFrame()I
    .registers 2

    .line 1
    iget v0, p0, Lorg/libpag/PAGImageView;->t:I

    return v0
.end method

.method public currentImage()Landroid/graphics/Bitmap;
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->f:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method protected f()V
    .registers 7

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    monitor-enter v0

    .line 2
    :try_start_3
    iget-object v1, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v1}, Lorg/libpag/c$a;->b()Z

    move-result v1

    if-nez v1, :cond_38

    .line 3
    iget-object v1, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    if-nez v1, :cond_17

    .line 4
    iget-object v1, p0, Lorg/libpag/PAGImageView;->m:Ljava/lang/String;

    invoke-direct {p0, v1}, Lorg/libpag/PAGImageView;->a(Ljava/lang/String;)Lorg/libpag/PAGComposition;

    move-result-object v1

    iput-object v1, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    .line 6
    :cond_17
    iget-object v1, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    iget-object v2, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    iget v3, p0, Lorg/libpag/PAGImageView;->y:I

    iget v4, p0, Lorg/libpag/PAGImageView;->z:I

    iget v5, p0, Lorg/libpag/PAGImageView;->b:F

    invoke-virtual {v1, v2, v3, v4, v5}, Lorg/libpag/c$a;->a(Lorg/libpag/PAGComposition;IIF)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 7
    iget-object v1, p0, Lorg/libpag/PAGImageView;->m:Ljava/lang/String;

    if-eqz v1, :cond_2e

    const/4 v1, 0x0

    .line 8
    iput-object v1, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    .line 11
    :cond_2e
    iget-object v1, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v1}, Lorg/libpag/c$a;->b()Z

    move-result v1

    if-nez v1, :cond_38

    .line 12
    monitor-exit v0

    return-void

    .line 15
    :cond_38
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->g()V

    .line 16
    iget-object v1, p0, Lorg/libpag/PAGImageView;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 17
    monitor-exit v0

    return-void

    :catchall_43
    move-exception v1

    monitor-exit v0
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_43

    throw v1
.end method

.method protected finalize()V
    .registers 1

    .line 1
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public flush()Z
    .registers 5

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->b()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_18

    .line 2
    invoke-virtual {p0}, Lorg/libpag/PAGImageView;->f()V

    .line 3
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->b()Z

    move-result v0

    if-nez v0, :cond_18

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return v1

    .line 8
    :cond_18
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->a()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 9
    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->c()I

    move-result v0

    iput v0, p0, Lorg/libpag/PAGImageView;->u:I

    .line 11
    :cond_28
    iget-object v0, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->progress()D

    move-result-wide v2

    iget v0, p0, Lorg/libpag/PAGImageView;->u:I

    invoke-static {v2, v3, v0}, Lorg/libpag/c;->a(DI)I

    move-result v0

    iput v0, p0, Lorg/libpag/PAGImageView;->t:I

    .line 12
    invoke-direct {p0, v0}, Lorg/libpag/PAGImageView;->a(I)Z

    move-result v0

    if-nez v0, :cond_3f

    .line 13
    iput-boolean v1, p0, Lorg/libpag/PAGImageView;->E:Z

    return v1

    .line 17
    :cond_3f
    iput-boolean v1, p0, Lorg/libpag/PAGImageView;->E:Z

    .line 18
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    const/4 v0, 0x1

    return v0
.end method

.method public getComposition()Lorg/libpag/PAGComposition;
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->m:Ljava/lang/String;

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    goto :goto_8

    :cond_6
    iget-object v0, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    :goto_8
    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->m:Ljava/lang/String;

    return-object v0
.end method

.method public isPlaying()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->isRunning()Z

    move-result v0

    return v0
.end method

.method public matrix()Landroid/graphics/Matrix;
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->p:Landroid/graphics/Matrix;

    return-object v0
.end method

.method public numFrames()I
    .registers 2

    .line 1
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->h()V

    .line 2
    iget v0, p0, Lorg/libpag/PAGImageView;->u:I

    return v0
.end method

.method public onAnimationCancel(Lorg/libpag/PAGAnimator;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/libpag/PAGImageView;->x:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1e

    .line 4
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/libpag/PAGImageView$PAGImageViewListener;

    .line 5
    invoke-interface {v0, p0}, Lorg/libpag/PAGImageView$PAGImageViewListener;->onAnimationCancel(Lorg/libpag/PAGImageView;)V

    goto :goto_d

    :cond_1d
    return-void

    :catchall_1e
    move-exception p1

    .line 6
    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p1
.end method

.method public onAnimationEnd(Lorg/libpag/PAGAnimator;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/libpag/PAGImageView;->x:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1e

    .line 4
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/libpag/PAGImageView$PAGImageViewListener;

    .line 5
    invoke-interface {v0, p0}, Lorg/libpag/PAGImageView$PAGImageViewListener;->onAnimationEnd(Lorg/libpag/PAGImageView;)V

    goto :goto_d

    :cond_1d
    return-void

    :catchall_1e
    move-exception p1

    .line 6
    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p1
.end method

.method public onAnimationRepeat(Lorg/libpag/PAGAnimator;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/libpag/PAGImageView;->x:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1e

    .line 4
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/libpag/PAGImageView$PAGImageViewListener;

    .line 5
    invoke-interface {v0, p0}, Lorg/libpag/PAGImageView$PAGImageViewListener;->onAnimationRepeat(Lorg/libpag/PAGImageView;)V

    goto :goto_d

    :cond_1d
    return-void

    :catchall_1e
    move-exception p1

    .line 6
    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p1
.end method

.method public onAnimationStart(Lorg/libpag/PAGAnimator;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/libpag/PAGImageView;->x:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1e

    .line 4
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/libpag/PAGImageView$PAGImageViewListener;

    .line 5
    invoke-interface {v0, p0}, Lorg/libpag/PAGImageView$PAGImageViewListener;->onAnimationStart(Lorg/libpag/PAGImageView;)V

    goto :goto_d

    :cond_1d
    return-void

    :catchall_1e
    move-exception p1

    .line 6
    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p1
.end method

.method public onAnimationUpdate(Lorg/libpag/PAGAnimator;)V
    .registers 4

    .line 1
    iget-boolean v0, p0, Lorg/libpag/PAGImageView;->D:Z

    if-nez v0, :cond_5

    return-void

    .line 4
    :cond_5
    iget-boolean v0, p0, Lorg/libpag/PAGImageView;->G:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lorg/libpag/PAGImageView;->n:Lorg/libpag/PAGComposition;

    if-eqz v0, :cond_14

    .line 5
    invoke-virtual {v0}, Lorg/libpag/PAGLayer;->duration()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/libpag/PAGAnimator;->setDuration(J)V

    .line 7
    :cond_14
    invoke-virtual {p0}, Lorg/libpag/PAGImageView;->flush()Z

    .line 9
    monitor-enter p0

    .line 10
    :try_start_18
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/libpag/PAGImageView;->x:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 11
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_35

    .line 12
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/libpag/PAGImageView$PAGImageViewListener;

    .line 13
    invoke-interface {v0, p0}, Lorg/libpag/PAGImageView$PAGImageViewListener;->onAnimationUpdate(Lorg/libpag/PAGImageView;)V

    goto :goto_24

    :cond_34
    return-void

    :catchall_35
    move-exception p1

    .line 14
    :try_start_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    throw p1
.end method

.method protected onAttachedToWindow()V
    .registers 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lorg/libpag/PAGImageView;->D:Z

    .line 2
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 3
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->c()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lorg/libpag/PAGImageView;->D:Z

    .line 2
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 3
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->c()V

    .line 4
    iget-object v1, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v1}, Lorg/libpag/c$a;->e()V

    .line 5
    iget-object v1, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {v1}, Lorg/libpag/PAGAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 6
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->i()V

    .line 8
    :cond_19
    iget-object v1, p0, Lorg/libpag/PAGImageView;->l:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    const/4 v1, -0x1

    .line 9
    iput v1, p0, Lorg/libpag/PAGImageView;->v:I

    .line 10
    iput-boolean v0, p0, Lorg/libpag/PAGImageView;->s:Z

    .line 11
    iget-object v1, p0, Lorg/libpag/PAGImageView;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_3e

    iget-object v0, p0, Lorg/libpag/PAGImageView;->f:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lorg/libpag/PAGImageView;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_3e

    .line 2
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getSaveCount()I

    move-result v0

    .line 4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 5
    iget-object v1, p0, Lorg/libpag/PAGImageView;->k:Landroid/graphics/Matrix;

    if-eqz v1, :cond_25

    .line 6
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 8
    :cond_25
    iget-object v1, p0, Lorg/libpag/PAGImageView;->p:Landroid/graphics/Matrix;

    if-eqz v1, :cond_2e

    .line 9
    iget-object v1, p0, Lorg/libpag/PAGImageView;->p:Landroid/graphics/Matrix;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 12
    :cond_2e
    :try_start_2e
    iget-object v1, p0, Lorg/libpag/PAGImageView;->f:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lorg/libpag/PAGImageView;->C:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_36} :catch_37

    goto :goto_3b

    :catch_37
    move-exception v1

    .line 14
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 16
    :goto_3b
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_3e
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 2
    iget-object p3, p0, Lorg/libpag/PAGImageView;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p4, 0x1

    invoke-virtual {p3, p4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 3
    iget-object p3, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {p3}, Lorg/libpag/c$a;->e()V

    .line 4
    iput p1, p0, Lorg/libpag/PAGImageView;->A:I

    .line 5
    iput p2, p0, Lorg/libpag/PAGImageView;->B:I

    .line 6
    iget p3, p0, Lorg/libpag/PAGImageView;->q:F

    int-to-float p1, p1

    mul-float/2addr p3, p1

    float-to-int p1, p3

    iput p1, p0, Lorg/libpag/PAGImageView;->y:I

    .line 7
    iget p1, p0, Lorg/libpag/PAGImageView;->q:F

    int-to-float p2, p2

    mul-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lorg/libpag/PAGImageView;->z:I

    .line 8
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->i()V

    .line 9
    iput-boolean p4, p0, Lorg/libpag/PAGImageView;->E:Z

    .line 10
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->c()V

    return-void
.end method

.method public onVisibilityAggregated(Z)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onVisibilityAggregated(Z)V

    .line 2
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->c()V

    return-void
.end method

.method public pause()V
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->cancel()V

    return-void
.end method

.method public play()V
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->a()V

    return-void
.end method

.method public removeListener(Lorg/libpag/PAGImageView$PAGImageViewListener;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->x:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 3
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public renderScale()F
    .registers 2

    .line 1
    iget v0, p0, Lorg/libpag/PAGImageView;->q:F

    return v0
.end method

.method public repeatCount()I
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->repeatCount()I

    move-result v0

    return v0
.end method

.method public scaleMode()I
    .registers 2

    .line 1
    iget v0, p0, Lorg/libpag/PAGImageView;->o:I

    return v0
.end method

.method public setCacheAllFramesInMemory(Z)V
    .registers 3

    .line 1
    iget-boolean v0, p0, Lorg/libpag/PAGImageView;->r:Z

    if-eq p1, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    iput-boolean v0, p0, Lorg/libpag/PAGImageView;->s:Z

    .line 2
    iput-boolean p1, p0, Lorg/libpag/PAGImageView;->r:Z

    return-void
.end method

.method public setComposition(Lorg/libpag/PAGComposition;)V
    .registers 3

    const/high16 v0, 0x41f00000    # 30.0f

    .line 1
    invoke-virtual {p0, p1, v0}, Lorg/libpag/PAGImageView;->setComposition(Lorg/libpag/PAGComposition;F)V

    return-void
.end method

.method public setComposition(Lorg/libpag/PAGComposition;F)V
    .registers 4

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0, p1, p2}, Lorg/libpag/PAGImageView;->a(Ljava/lang/String;Lorg/libpag/PAGComposition;F)V

    return-void
.end method

.method public setCurrentFrame(I)V
    .registers 6

    .line 1
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->h()V

    .line 2
    iget v0, p0, Lorg/libpag/PAGImageView;->u:I

    if-eqz v0, :cond_27

    iget-object v0, p0, Lorg/libpag/PAGImageView;->d:Lorg/libpag/c$a;

    invoke-virtual {v0}, Lorg/libpag/c$a;->b()Z

    move-result v0

    if-eqz v0, :cond_27

    if-gez p1, :cond_12

    goto :goto_27

    .line 5
    :cond_12
    iget v0, p0, Lorg/libpag/PAGImageView;->u:I

    if-lt p1, v0, :cond_17

    return-void

    .line 8
    :cond_17
    iput p1, p0, Lorg/libpag/PAGImageView;->t:I

    .line 9
    iget-object v1, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-static {p1, v0}, Lorg/libpag/c;->a(II)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lorg/libpag/PAGAnimator;->setProgress(D)V

    .line 10
    iget-object p1, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {p1}, Lorg/libpag/PAGAnimator;->update()V

    :cond_27
    :goto_27
    return-void
.end method

.method public setMatrix(Landroid/graphics/Matrix;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lorg/libpag/PAGImageView;->p:Landroid/graphics/Matrix;

    const/4 p1, 0x0

    .line 2
    iput p1, p0, Lorg/libpag/PAGImageView;->o:I

    .line 3
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->d()Z

    move-result p1

    if-eqz p1, :cond_e

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    :cond_e
    return-void
.end method

.method public setPath(Ljava/lang/String;)Z
    .registers 3

    const/high16 v0, 0x41f00000    # 30.0f

    .line 1
    invoke-virtual {p0, p1, v0}, Lorg/libpag/PAGImageView;->setPath(Ljava/lang/String;F)Z

    move-result p1

    return p1
.end method

.method public setPath(Ljava/lang/String;F)Z
    .registers 4

    .line 2
    invoke-direct {p0, p1}, Lorg/libpag/PAGImageView;->a(Ljava/lang/String;)Lorg/libpag/PAGComposition;

    move-result-object v0

    .line 3
    invoke-direct {p0, p1, v0, p2}, Lorg/libpag/PAGImageView;->a(Ljava/lang/String;Lorg/libpag/PAGComposition;F)V

    if-eqz v0, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    return p1
.end method

.method public setPathAsync(Ljava/lang/String;FLorg/libpag/PAGFile$LoadListener;)V
    .registers 5

    .line 2
    new-instance v0, Lorg/libpag/-$$Lambda$PAGImageView$eSCKVrYZ8xsJYESQNLNZaksCvc0;

    invoke-direct {v0, p0, p1, p2, p3}, Lorg/libpag/-$$Lambda$PAGImageView$eSCKVrYZ8xsJYESQNLNZaksCvc0;-><init>(Lorg/libpag/PAGImageView;Ljava/lang/String;FLorg/libpag/PAGFile$LoadListener;)V

    invoke-static {v0}, Lorg/libpag/NativeTask;->Run(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setPathAsync(Ljava/lang/String;Lorg/libpag/PAGFile$LoadListener;)V
    .registers 4

    const/high16 v0, 0x41f00000    # 30.0f

    .line 1
    invoke-virtual {p0, p1, v0, p2}, Lorg/libpag/PAGImageView;->setPathAsync(Ljava/lang/String;FLorg/libpag/PAGFile$LoadListener;)V

    return-void
.end method

.method public setRenderScale(F)V
    .registers 4

    .line 1
    iget v0, p0, Lorg/libpag/PAGImageView;->q:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-ltz v0, :cond_12

    cmpl-float v0, p1, v1

    if-lez v0, :cond_13

    :cond_12
    move p1, v1

    .line 7
    :cond_13
    iput p1, p0, Lorg/libpag/PAGImageView;->q:F

    .line 8
    iget v0, p0, Lorg/libpag/PAGImageView;->A:I

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    iput v0, p0, Lorg/libpag/PAGImageView;->y:I

    .line 9
    iget v0, p0, Lorg/libpag/PAGImageView;->B:I

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    iput v0, p0, Lorg/libpag/PAGImageView;->z:I

    .line 10
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->g()V

    cmpg-float v0, p1, v1

    if-gez v0, :cond_35

    .line 12
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lorg/libpag/PAGImageView;->k:Landroid/graphics/Matrix;

    div-float/2addr v1, p1

    .line 13
    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    :cond_35
    return-void
.end method

.method public setRepeatCount(I)V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGImageView;->a:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGAnimator;->setRepeatCount(I)V

    return-void
.end method

.method public setScaleMode(I)V
    .registers 3

    .line 1
    iget v0, p0, Lorg/libpag/PAGImageView;->o:I

    if-ne p1, v0, :cond_5

    return-void

    .line 4
    :cond_5
    iput p1, p0, Lorg/libpag/PAGImageView;->o:I

    .line 5
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->d()Z

    move-result p1

    if-eqz p1, :cond_14

    .line 6
    invoke-direct {p0}, Lorg/libpag/PAGImageView;->g()V

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    goto :goto_17

    :cond_14
    const/4 p1, 0x0

    .line 9
    iput-object p1, p0, Lorg/libpag/PAGImageView;->p:Landroid/graphics/Matrix;

    :goto_17
    return-void
.end method
