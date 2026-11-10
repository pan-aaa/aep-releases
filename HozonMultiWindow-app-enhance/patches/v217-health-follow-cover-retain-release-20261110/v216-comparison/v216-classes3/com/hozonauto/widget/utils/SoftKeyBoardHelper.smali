.class public Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;
.super Ljava/lang/Object;
.source "SoftKeyBoardHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String; = "SoftKeyBoardListener"


# instance fields
.field handler:Landroid/os/Handler;

.field private keyboardIsVisible:Z

.field private mIsVisiableForLast:Z

.field private mLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private mRootView:Landroid/view/View;

.field private onSoftKeyBoardChangeListener:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "activity"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mIsVisiableForLast:Z

    .line 123
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->handler:Landroid/os/Handler;

    .line 124
    new-instance v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$1;-><init>(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)V

    iput-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 58
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mRootView:Landroid/view/View;

    .line 59
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 60
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mRootView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 61
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .registers 1

    .line 26
    sget-object v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Landroid/view/View;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mRootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Z
    .registers 1

    .line 26
    iget-boolean p0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->keyboardIsVisible:Z

    return p0
.end method

.method static synthetic access$202(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;Z)Z
    .registers 2

    .line 26
    iput-boolean p1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->keyboardIsVisible:Z

    return p1
.end method

.method static synthetic access$300(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Z
    .registers 1

    .line 26
    iget-boolean p0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mIsVisiableForLast:Z

    return p0
.end method

.method static synthetic access$302(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;Z)Z
    .registers 2

    .line 26
    iput-boolean p1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mIsVisiableForLast:Z

    return p1
.end method

.method static synthetic access$400(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;)Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->onSoftKeyBoardChangeListener:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;

    return-object p0
.end method

.method public static getInstance(Landroid/app/Activity;)Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "activity"
        }
    .end annotation

    .line 95
    new-instance v0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method

.method public static getKeyBoardHeight(Landroid/content/Context;)I
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 p0, 0x0

    .line 45
    :try_start_1
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 46
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInputMethodWindowVisibleHeight"

    new-array v3, p0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    .line 47
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v2, p0, [Ljava/lang/Object;

    .line 48
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_2f
    .catchall {:try_start_1 .. :try_end_2f} :catchall_30

    return p0

    :catchall_30
    move-exception v0

    .line 51
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Error"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method


# virtual methods
.method public addOnGlobalLayoutListener()V
    .registers 3

    .line 115
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mRootView:Landroid/view/View;

    if-eqz v0, :cond_12

    iget-object v1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    if-nez v1, :cond_9

    goto :goto_12

    .line 119
    :cond_9
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_12
    :goto_12
    return-void
.end method

.method public release()V
    .registers 1

    .line 82
    invoke-virtual {p0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->removeGlobalLayoutListener()V

    return-void
.end method

.method public removeGlobalLayoutListener()V
    .registers 3

    .line 105
    iget-object v0, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mRootView:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 108
    :cond_5
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->mLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public setOnSoftKeyBoardChangeListener(Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onSoftKeyBoardChangeListener"
        }
    .end annotation

    .line 215
    iput-object p1, p0, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->onSoftKeyBoardChangeListener:Lcom/hozonauto/widget/utils/SoftKeyBoardHelper$OnSoftKeyBoardChangeListener;

    return-void
.end method
