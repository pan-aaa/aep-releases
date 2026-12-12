.class public final Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;
.super Ljava/lang/Object;
.source "ShortcutButtonIcons.java"


# static fields
.field private static final BUTTONS:[Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/ref/WeakReference<",
            "*>;"
        }
    .end annotation
.end field

.field private static lastFailureMs:J

.field private static owner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 13
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/ref/WeakReference;

    sput-object v0, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->BUTTONS:[Ljava/lang/ref/WeakReference;

    .line 14
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->owner:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bind(Landroid/app/Activity;Landroid/widget/ImageView;I)V
    .registers 4

    .line 20
    invoke-static {}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_2d

    if-eqz p0, :cond_2d

    if-eqz p1, :cond_2d

    invoke-static {p2}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->validSlot(I)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_2d

    .line 21
    :cond_11
    sget-object v0, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_23

    .line 22
    invoke-static {}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->clear()V

    .line 23
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->owner:Ljava/lang/ref/WeakReference;

    .line 25
    :cond_23
    sget-object p0, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->BUTTONS:[Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    aput-object v0, p0, p2

    .line 26
    return-void

    .line 20
    :cond_2d
    :goto_2d
    return-void
.end method

.method private static clear()V
    .registers 3

    .line 52
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->BUTTONS:[Ljava/lang/ref/WeakReference;

    array-length v1, v1

    if-ge v0, v1, :cond_e

    sget-object v1, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->BUTTONS:[Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 53
    :cond_e
    sget-object v0, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 54
    return-void
.end method

.method private static mainThread()Z
    .registers 2

    .line 57
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public static release(Landroid/app/Activity;)V
    .registers 2

    .line 48
    invoke-static {}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_11

    sget-object v0, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_11

    invoke-static {}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->clear()V

    .line 49
    :cond_11
    return-void
.end method

.method public static setIcon(II)V
    .registers 8

    .line 30
    invoke-static {}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_69

    invoke-static {p0}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->validSlot(I)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_69

    .line 31
    :cond_d
    sget-object v0, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 32
    if-eqz v0, :cond_65

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_65

    .line 33
    :cond_1e
    sget-object v0, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->BUTTONS:[Ljava/lang/ref/WeakReference;

    aget-object p0, v0, p0

    .line 34
    if-nez p0, :cond_26

    const/4 p0, 0x0

    goto :goto_2c

    :cond_26
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    .line 35
    :goto_2c
    if-nez p0, :cond_2f

    return-void

    .line 37
    :cond_2f
    :try_start_2f
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_32
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_32} :catch_33

    .line 44
    goto :goto_64

    .line 38
    :catch_33
    move-exception p0

    .line 39
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 40
    sget-wide v2, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->lastFailureMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long p1, v2, v4

    if-ltz p1, :cond_64

    .line 41
    sput-wide v0, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->lastFailureMs:J

    .line 42
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "icon_update:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShortcutButtonIcons"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    :cond_64
    :goto_64
    return-void

    .line 32
    :cond_65
    :goto_65
    invoke-static {}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->clear()V

    return-void

    .line 30
    :cond_69
    :goto_69
    return-void
.end method

.method private static validSlot(I)Z
    .registers 2

    .line 56
    if-ltz p0, :cond_9

    sget-object v0, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->BUTTONS:[Ljava/lang/ref/WeakReference;

    array-length v0, v0

    if-ge p0, v0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return p0
.end method
