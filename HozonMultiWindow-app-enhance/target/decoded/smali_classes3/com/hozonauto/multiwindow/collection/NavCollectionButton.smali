.class public final Lcom/hozonauto/multiwindow/collection/NavCollectionButton;
.super Landroid/widget/TextView;
.source "NavCollectionButton.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;


# static fields
.field private static bound:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/multiwindow/collection/NavCollectionButton;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final container:Landroid/widget/FrameLayout;

.field private running:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 19
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->bound:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/widget/FrameLayout;)V
    .registers 4

    .line 24
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 25
    iput-object p2, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->container:Landroid/widget/FrameLayout;

    .line 26
    const/high16 p1, 0x41900000    # 18.0f

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setTextSize(IF)V

    .line 27
    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setGravity(I)V

    .line 28
    invoke-virtual {p0, p2}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setIncludeFontPadding(Z)V

    .line 29
    const/4 p1, 0x2

    invoke-virtual {p0, p1, p2, p1, p2}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setPadding(IIII)V

    .line 30
    invoke-virtual {p0, p2}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setBackgroundColor(I)V

    .line 31
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setMaxLines(I)V

    .line 32
    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 33
    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 34
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setVisibility(I)V

    .line 35
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p2, 0x40

    const/16 v0, 0x32

    invoke-direct {p1, p2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 36
    const/16 p2, 0x1fe

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/16 p2, 0x230

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 37
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 38
    return-void
.end method

.method public static bind(Landroid/app/Activity;Landroid/widget/FrameLayout;)V
    .registers 5

    .line 42
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->initialize(Landroid/content/Context;)V

    .line 43
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->bound:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;

    .line 44
    if-eqz v0, :cond_12

    iget-object v1, v0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->container:Landroid/widget/FrameLayout;

    if-ne v1, p1, :cond_12

    return-void

    .line 45
    :cond_12
    if-eqz v0, :cond_17

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->remove()V

    .line 46
    :cond_17
    if-nez p1, :cond_1a

    return-void

    .line 47
    :cond_1a
    new-instance v0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;-><init>(Landroid/app/Activity;Landroid/widget/FrameLayout;)V

    .line 48
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->bound:Ljava/lang/ref/WeakReference;

    .line 49
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    :try_end_29
    .catchall {:try_start_0 .. :try_end_29} :catchall_2a

    goto :goto_37

    .line 50
    :catchall_2a
    move-exception p0

    :try_start_2b
    const-string p1, "nav"

    const-string v0, "NavCollection"

    const-string v1, "button_bind_failed"

    const/4 v2, 0x5

    invoke-static {v2, p1, v0, v1, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssSystemLog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Z
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_36

    goto :goto_37

    :catchall_36
    move-exception p0

    :goto_37
    nop

    .line 51
    return-void
.end method

.method public static detach(Landroid/app/Activity;)V
    .registers 5

    .line 55
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->bound:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;

    .line 56
    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->getContext()Landroid/content/Context;

    move-result-object v1

    if-ne v1, p0, :cond_18

    .line 57
    invoke-direct {v0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->remove()V

    sget-object p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->bound:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    .line 59
    :cond_18
    :goto_18
    goto :goto_27

    :catchall_19
    move-exception p0

    :try_start_1a
    const-string v0, "nav"

    const-string v1, "NavCollection"

    const-string v2, "button_detach_failed"

    const/4 v3, 0x5

    invoke-static {v3, v0, v1, v2, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssSystemLog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Z
    :try_end_24
    .catchall {:try_start_1a .. :try_end_24} :catchall_25

    goto :goto_18

    :catchall_25
    move-exception p0

    goto :goto_18

    .line 60
    :goto_27
    return-void
.end method

.method private locate(Z)Z
    .registers 16

    .line 97
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_122

    if-eqz p1, :cond_13

    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->isShown()Z

    move-result v0

    if-eqz v0, :cond_122

    :cond_13
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const-string v2, "\u8fdb\u884c\u4e2d"

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v2, 0x42700000    # 60.0f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_122

    .line 98
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->bottom:F

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    const/high16 v2, 0x42480000    # 50.0f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_43

    goto/16 :goto_122

    .line 99
    :cond_43
    const/16 v0, 0x1fe

    const/16 v2, 0x230

    filled-new-array {v0, v2}, [I

    move-result-object v3

    const/16 v4, 0xc

    filled-new-array {v4, v2}, [I

    move-result-object v2

    const/16 v5, 0x1f4

    filled-new-array {v0, v5}, [I

    move-result-object v0

    filled-new-array {v4, v5}, [I

    move-result-object v4

    filled-new-array {v3, v2, v0, v4}, [[I

    move-result-object v0

    .line 100
    const/4 v2, 0x2

    new-array v2, v2, [I

    iget-object v3, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    .line 101
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 102
    if-eqz p1, :cond_77

    iget-object v4, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v3}, Landroid/widget/FrameLayout;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v4

    if-nez v4, :cond_77

    return v1

    .line 103
    :cond_77
    move v4, v1

    :goto_78
    const/4 v5, 0x4

    if-ge v4, v5, :cond_121

    aget-object v5, v0, v4

    .line 104
    new-instance v6, Landroid/graphics/Rect;

    aget v7, v2, v1

    aget v8, v5, v1

    add-int/2addr v7, v8

    const/4 v8, 0x1

    aget v9, v2, v8

    aget v10, v5, v8

    add-int/2addr v9, v10

    aget v10, v2, v1

    aget v11, v5, v1

    add-int/2addr v10, v11

    add-int/lit8 v10, v10, 0x40

    aget v11, v2, v8

    aget v12, v5, v8

    add-int/2addr v11, v12

    add-int/lit8 v11, v11, 0x32

    invoke-direct {v6, v7, v9, v10, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 105
    aget v7, v5, v1

    add-int/lit8 v7, v7, 0x40

    iget-object v9, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v9}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v9

    if-gt v7, v9, :cond_11d

    aget v7, v5, v8

    add-int/lit8 v7, v7, 0x32

    iget-object v9, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v9}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v9

    if-gt v7, v9, :cond_11d

    if-eqz p1, :cond_bd

    .line 106
    invoke-virtual {v3, v6}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v7

    if-nez v7, :cond_bd

    goto/16 :goto_11d

    .line 107
    :cond_bd
    iget-object v7, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->container:Landroid/widget/FrameLayout;

    invoke-direct {p0, v7, v6, p1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->overlaps(Landroid/view/View;Landroid/graphics/Rect;Z)Z

    move-result v7

    if-eqz v7, :cond_c6

    goto :goto_11d

    .line 108
    :cond_c6
    nop

    .line 109
    iget-object v7, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->container:Landroid/widget/FrameLayout;

    .line 110
    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    move v10, v1

    :goto_ce
    if-eqz p1, :cond_fc

    instance-of v11, v9, Landroid/view/ViewGroup;

    if-eqz v11, :cond_fc

    .line 111
    check-cast v9, Landroid/view/ViewGroup;

    .line 113
    invoke-virtual {v9, v7}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v7

    add-int/2addr v7, v8

    :goto_db
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v11

    if-ge v7, v11, :cond_f0

    .line 114
    invoke-virtual {v9, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    invoke-direct {p0, v11, v6, v8}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->overlaps(Landroid/view/View;Landroid/graphics/Rect;Z)Z

    move-result v11

    if-eqz v11, :cond_ed

    move v10, v8

    goto :goto_f0

    .line 113
    :cond_ed
    add-int/lit8 v7, v7, 0x1

    goto :goto_db

    .line 116
    :cond_f0
    :goto_f0
    if-eqz v10, :cond_f3

    goto :goto_fc

    .line 117
    :cond_f3
    nop

    .line 110
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    move-object v13, v9

    move-object v9, v7

    move-object v7, v13

    goto :goto_ce

    .line 119
    :cond_fc
    :goto_fc
    if-eqz v10, :cond_ff

    goto :goto_11d

    .line 120
    :cond_ff
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 121
    iget v0, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    aget v2, v5, v1

    if-ne v0, v2, :cond_111

    iget v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    aget v2, v5, v8

    if-eq v0, v2, :cond_11c

    .line 122
    :cond_111
    aget v0, v5, v1

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    aget v0, v5, v8

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    :cond_11c
    return v8

    .line 103
    :cond_11d
    :goto_11d
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_78

    .line 126
    :cond_121
    return v1

    .line 98
    :cond_122
    :goto_122
    return v1
.end method

.method private overlaps(Landroid/view/View;Landroid/graphics/Rect;Z)Z
    .registers 12

    .line 130
    const/4 v0, 0x0

    if-eq p1, p0, :cond_97

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_b

    goto/16 :goto_97

    .line 131
    :cond_b
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 132
    const/4 v2, 0x1

    if-eqz p3, :cond_1a

    .line 133
    invoke-virtual {p1, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v3

    if-nez v3, :cond_35

    return v0

    .line 135
    :cond_1a
    const/4 v3, 0x2

    new-array v3, v3, [I

    invoke-virtual {p1, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 136
    aget v4, v3, v0

    aget v5, v3, v2

    aget v6, v3, v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v7

    add-int/2addr v6, v7

    aget v3, v3, v2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v7

    add-int/2addr v3, v7

    invoke-virtual {v1, v4, v5, v6, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 138
    :cond_35
    invoke-static {p2, v1}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v1

    if-nez v1, :cond_3c

    return v0

    .line 139
    :cond_3c
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_7b

    .line 140
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    .line 141
    iget-object v3, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->container:Landroid/widget/FrameLayout;

    if-eq p1, v3, :cond_54

    invoke-virtual {p1}, Landroid/view/View;->isClickable()Z

    move-result v3

    if-nez v3, :cond_53

    invoke-virtual {p1}, Landroid/view/View;->isLongClickable()Z

    move-result v3

    if-eqz v3, :cond_54

    :cond_53
    return v2

    .line 142
    :cond_54
    move v3, v0

    :goto_55
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_69

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-direct {p0, v4, p2, p3}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->overlaps(Landroid/view/View;Landroid/graphics/Rect;Z)Z

    move-result v4

    if-eqz v4, :cond_66

    return v2

    :cond_66
    add-int/lit8 v3, v3, 0x1

    goto :goto_55

    .line 144
    :cond_69
    invoke-virtual {p1}, Landroid/view/View;->isClickable()Z

    move-result p2

    if-eqz p2, :cond_7a

    instance-of p1, p1, Landroid/widget/FrameLayout;

    if-nez p1, :cond_7a

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-nez p1, :cond_7a

    move v0, v2

    :cond_7a
    return v0

    .line 146
    :cond_7b
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-class p3, Landroid/view/View;

    if-ne p2, p3, :cond_95

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-nez p2, :cond_95

    invoke-virtual {p1}, Landroid/view/View;->isClickable()Z

    move-result p2

    if-nez p2, :cond_95

    .line 147
    invoke-virtual {p1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_96

    :cond_95
    move v0, v2

    .line 146
    :cond_96
    return v0

    .line 130
    :cond_97
    :goto_97
    return v0
.end method

.method private remove()V
    .registers 2

    .line 63
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryAvailable(Z)V

    .line 64
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->running:Z

    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 65
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 66
    :cond_1a
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 67
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 2

    .line 70
    invoke-super {p0}, Landroid/widget/TextView;->onAttachedToWindow()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->running:Z

    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->post(Ljava/lang/Runnable;)Z

    .line 71
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 151
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->locate(Z)Z

    move-result v0

    if-nez v0, :cond_8

    return-void

    .line 152
    :cond_8
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->toggle()V

    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->run()V

    .line 153
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->status()[Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->getContext()Landroid/content/Context;

    move-result-object v1

    aget-object p1, v0, p1

    const/4 v0, 0x0

    invoke-static {v1, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 155
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 74
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryAvailable(Z)V

    .line 75
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->running:Z

    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    .line 76
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .registers 6

    .line 158
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->status()[Ljava/lang/String;

    move-result-object p1

    .line 159
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u91c7\u96c6"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v2, p1, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v3, p1, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x2

    aget-object p1, p1, v3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 160
    return v2
.end method

.method public run()V
    .registers 7

    .line 79
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->running:Z

    if-nez v0, :cond_5

    return-void

    .line 81
    :cond_5
    const/4 v0, 0x4

    const/4 v1, 0x0

    :try_start_7
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->status()[Ljava/lang/String;

    move-result-object v2

    .line 82
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u91c7\u96c6\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, v2, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setText(Ljava/lang/CharSequence;)V

    .line 83
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u91c7\u96c6"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, v2, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff0c"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    aget-object v5, v2, v4

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\uff0c\u4ec5\u9a7b\u8f66\u64cd\u4f5c\uff0c\u957f\u6309\u67e5\u770b\u8be6\u60c5"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 84
    const-string v3, "\u5f02\u5e38"

    aget-object v5, v2, v1

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5b

    const/16 v2, -0x529a

    goto :goto_6c

    :cond_5b
    const-string v3, "\u8fdb\u884c\u4e2d"

    aget-object v2, v2, v1

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_69

    const v2, -0x801f50

    goto :goto_6c

    :cond_69
    const v2, -0x6f421a

    :goto_6c
    invoke-virtual {p0, v2}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setTextColor(I)V

    .line 85
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->locate(Z)Z

    move-result v2

    .line 86
    invoke-static {v2}, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryAvailable(Z)V

    .line 87
    if-eqz v2, :cond_7f

    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->locate(Z)Z

    move-result v2

    if-eqz v2, :cond_7f

    goto :goto_80

    :cond_7f
    move v4, v1

    .line 88
    :goto_80
    if-eqz v4, :cond_84

    move v2, v1

    goto :goto_85

    :cond_84
    move v2, v0

    :goto_85
    invoke-virtual {p0, v2}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setVisibility(I)V

    .line 89
    invoke-virtual {p0, v4}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setEnabled(Z)V
    :try_end_8b
    .catchall {:try_start_7 .. :try_end_8b} :catchall_8c

    .line 92
    goto :goto_96

    .line 90
    :catchall_8c
    move-exception v2

    .line 91
    invoke-static {v1}, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryAvailable(Z)V

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setVisibility(I)V

    invoke-virtual {p0, v1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->setEnabled(Z)V

    .line 93
    :goto_96
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->running:Z

    if-eqz v0, :cond_9f

    const-wide/16 v0, 0x3e8

    invoke-virtual {p0, p0, v0, v1}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 94
    :cond_9f
    return-void
.end method
