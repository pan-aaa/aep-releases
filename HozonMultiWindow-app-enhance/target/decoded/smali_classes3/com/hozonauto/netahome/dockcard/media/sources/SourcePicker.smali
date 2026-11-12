.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;
.super Ljava/lang/Object;
.source "SourcePicker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;
    }
.end annotation


# static fields
.field private static active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;


# instance fields
.field private final adapter:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

.field private final anchor:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final dialog:Landroid/app/AlertDialog;

.field private disposed:Z

.field private generation:I

.field private final helper:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;",
            ">;"
        }
    .end annotation
.end field

.field private final lease:Ljava/lang/Object;

.field private final list:Landroid/widget/ListView;

.field private final main:Landroid/os/Handler;

.field private scan:Ljava/lang/Thread;

.field private final status:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Ljava/lang/Object;Landroid/view/View;)V
    .registers 10

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->main:Landroid/os/Handler;

    .line 38
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$1;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->adapter:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->items:Ljava/util/ArrayList;

    .line 44
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->helper:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->anchor:Ljava/lang/ref/WeakReference;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->lease:Ljava/lang/Object;

    .line 45
    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne p1, v0, :cond_45

    move p1, v2

    goto :goto_46

    :cond_45
    move p1, v3

    .line 46
    :goto_46
    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    if-eqz p1, :cond_52

    const p1, 0x10302d1

    goto :goto_55

    :cond_52
    const p1, 0x10302d2

    :goto_55
    invoke-direct {v0, v4, p1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->context:Landroid/content/Context;

    .line 47
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x14

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dp(I)I

    move-result v6

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dp(I)I

    move-result v0

    invoke-direct {p0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dp(I)I

    move-result v5

    invoke-virtual {p1, v4, v6, v0, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 48
    new-instance v0, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->context:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->status:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->status:Landroid/widget/TextView;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->status:Landroid/widget/TextView;

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v3, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->status:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 49
    new-instance v0, Landroid/widget/ListView;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->context:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->list:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->list:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->adapter:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setItemsCanFocus(Z)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->list:Landroid/widget/ListView;

    invoke-direct {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 50
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->list:Landroid/widget/ListView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x168

    invoke-direct {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dp(I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->context:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u97f3\u6e90\u7ba1\u7406"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u5b8c\u6210"

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dialog:Landroid/app/AlertDialog;

    .line 52
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dialog:Landroid/app/AlertDialog;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 53
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 54
    if-eqz p1, :cond_10b

    const/16 v0, 0x3eb

    invoke-virtual {p1, v0}, Landroid/view/Window;->setType(I)V

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object p2

    iput-object p2, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 55
    :cond_10b
    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)V
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dispose()V

    return-void
.end method

.method static synthetic access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/os/Handler;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->helper:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I
    .registers 2

    .line 28
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/lang/Object;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->lease:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->anchor:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$302(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;Ljava/lang/Thread;)Ljava/lang/Thread;
    .registers 2

    .line 28
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->scan:Ljava/lang/Thread;

    return-object p1
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Z
    .registers 1

    .line 28
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->disposed:Z

    return p0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)I
    .registers 1

    .line 28
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->generation:I

    return p0
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)V
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->load()V

    return-void
.end method

.method static synthetic access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/util/ArrayList;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->items:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$800(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/widget/TextView;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->status:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->adapter:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    return-object p0
.end method

.method public static dismissFor(Landroid/view/View;)V
    .registers 2

    .line 68
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    if-eqz v0, :cond_15

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->anchor:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_15

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_15
    return-void
.end method

.method private dispose()V
    .registers 3

    .line 87
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->disposed:Z

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->generation:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->generation:I

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 88
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    if-ne v0, p0, :cond_23

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    .line 89
    :cond_23
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2e

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    .line 90
    :cond_2e
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 91
    int-to-float p1, p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private load()V
    .registers 4

    .line 72
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->disposed:Z

    if-eqz v0, :cond_5

    return-void

    .line 73
    :cond_5
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->generation:I

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->status:Landroid/widget/TextView;

    const-string v2, "\u6b63\u5728\u53d1\u73b0\u5f53\u524d\u7528\u6237\u7684\u97f3\u6e90\u5e94\u7528\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->scan:Ljava/lang/Thread;

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->scan:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_1f

    return-void

    .line 75
    :cond_1f
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

    invoke-direct {v2, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)V

    const-string v0, "music-source-discovery"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->scan:Ljava/lang/Thread;

    .line 84
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->scan:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 85
    return-void
.end method

.method static packagesChanged()V
    .registers 1

    .line 69
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    if-eqz v0, :cond_9

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->load()V

    :cond_9
    return-void
.end method

.method static refreshStatus()V
    .registers 1

    .line 70
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    if-eqz v0, :cond_11

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->disposed:Z

    if-nez v0, :cond_11

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->adapter:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->notifyDataSetChanged()V

    :cond_11
    return-void
.end method

.method public static show(Ljava/lang/Object;Landroid/view/View;)V
    .registers 6

    .line 57
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_9e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9e

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_9e

    invoke-virtual {p1}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_21

    goto/16 :goto_9e

    .line 58
    :cond_21
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    if-eqz v0, :cond_2c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 59
    :cond_2c
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;-><init>(Ljava/lang/Object;Landroid/view/View;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->active:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    .line 61
    :try_start_33
    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 62
    if-eqz p0, :cond_85

    const/16 v1, 0x384

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dp(I)I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 63
    const/4 v2, -0x2

    invoke-virtual {p0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 64
    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->list:Landroid/widget/ListView;

    invoke-virtual {p0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const/16 v1, 0x1e0

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dp(I)I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->list:Landroid/widget/ListView;

    invoke-virtual {v1, p0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    :cond_85
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->load()V
    :try_end_88
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_33 .. :try_end_88} :catch_8b
    .catch Ljava/lang/IllegalStateException; {:try_start_33 .. :try_end_88} :catch_89

    .line 66
    goto :goto_9d

    :catch_89
    move-exception p0

    goto :goto_8c

    :catch_8b
    move-exception p0

    :goto_8c
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dispose()V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "\u97f3\u6e90\u7ba1\u7406\u7a97\u53e3\u6682\u4e0d\u53ef\u7528"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 67
    :goto_9d
    return-void

    .line 57
    :cond_9e
    :goto_9e
    return-void
.end method
