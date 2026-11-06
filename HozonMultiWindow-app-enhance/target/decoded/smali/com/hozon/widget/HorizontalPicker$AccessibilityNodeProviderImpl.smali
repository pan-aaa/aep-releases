.class Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;
.super Landroid/view/accessibility/AccessibilityNodeProvider;
.source "HorizontalPicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/HorizontalPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "AccessibilityNodeProviderImpl"
.end annotation


# static fields
.field private static final UNDEFINED:I = -0x80000000

.field private static final VIRTUAL_VIEW_ID_DECREMENT:I = 0x3

.field private static final VIRTUAL_VIEW_ID_INCREMENT:I = 0x1

.field private static final VIRTUAL_VIEW_ID_INPUT:I = 0x2


# instance fields
.field private mAccessibilityFocusedView:I

.field private final mTempArray:[I

.field private final mTempRect:Landroid/graphics/Rect;

.field final synthetic this$0:Lcom/hozon/widget/HorizontalPicker;


# direct methods
.method constructor <init>(Lcom/hozon/widget/HorizontalPicker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 2423
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-direct {p0}, Landroid/view/accessibility/AccessibilityNodeProvider;-><init>()V

    .line 2432
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mTempRect:Landroid/graphics/Rect;

    const/4 p1, 0x2

    new-array p1, p1, [I

    .line 2434
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mTempArray:[I

    const/high16 p1, -0x80000000

    .line 2436
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    return-void
.end method

.method private createAccessibilityNodeInfoForNumberPicker(IIII)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "left",
            "top",
            "right",
            "bottom"
        }
    .end annotation

    .line 2749
    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 2750
    const-class p2, Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 2751
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPackageName(Ljava/lang/CharSequence;)V

    .line 2752
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSource(Landroid/view/View;)V

    .line 2754
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->hasVirtualDecrementButton()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 2755
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    const/4 p3, 0x3

    invoke-virtual {p1, p2, p3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    .line 2757
    :cond_0
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    const/4 p3, 0x2

    invoke-virtual {p1, p2, p3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    .line 2758
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->hasVirtualIncrementButton()Z

    move-result p2

    const/4 p3, 0x1

    if-eqz p2, :cond_1

    .line 2759
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1, p2, p3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    .line 2762
    :cond_1
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getParentForAccessibility()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    .line 2763
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    .line 2764
    invoke-virtual {p1, p3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    .line 2765
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    const/4 p3, -0x1

    if-eq p2, p3, :cond_2

    const/16 p2, 0x40

    .line 2766
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 2768
    :cond_2
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-ne p2, p3, :cond_3

    const/16 p2, 0x80

    .line 2769
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 2771
    :cond_3
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_7

    .line 2772
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Lcom/hozon/widget/HorizontalPicker;->getWrapSelectorWheel()Z

    move-result p2

    if-nez p2, :cond_4

    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Lcom/hozon/widget/HorizontalPicker;->getValue()I

    move-result p2

    iget-object p3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p3}, Lcom/hozon/widget/HorizontalPicker;->getMaxValue()I

    move-result p3

    if-ge p2, p3, :cond_5

    .line 2773
    :cond_4
    sget-object p2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 2774
    sget-object p2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_DOWN:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 2776
    :cond_5
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Lcom/hozon/widget/HorizontalPicker;->getWrapSelectorWheel()Z

    move-result p2

    if-nez p2, :cond_6

    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Lcom/hozon/widget/HorizontalPicker;->getValue()I

    move-result p2

    iget-object p3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p3}, Lcom/hozon/widget/HorizontalPicker;->getMinValue()I

    move-result p3

    if-le p2, p3, :cond_7

    .line 2777
    :cond_6
    sget-object p2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 2778
    sget-object p2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_UP:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_7
    return-object p1
.end method

.method private createAccessibilityNodeInfoForVirtualButton(ILjava/lang/String;IIII)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "virtualViewId",
            "text",
            "left",
            "top",
            "right",
            "bottom"
        }
    .end annotation

    .line 2716
    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 2717
    const-class v1, Landroid/widget/Button;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 2718
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPackageName(Ljava/lang/CharSequence;)V

    .line 2719
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0, v1, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSource(Landroid/view/View;I)V

    .line 2720
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    .line 2721
    invoke-virtual {v0, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    .line 2722
    invoke-virtual {v0, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    .line 2723
    invoke-virtual {v0, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLongClickable(Z)V

    .line 2724
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    .line 2725
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mTempRect:Landroid/graphics/Rect;

    .line 2726
    invoke-virtual {v1, p3, p4, p5, p6}, Landroid/graphics/Rect;->set(IIII)V

    .line 2727
    iget-object p3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p3}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    .line 2728
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    .line 2730
    iget-object p3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mTempArray:[I

    .line 2731
    iget-object p4, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p4, p3}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    const/4 p4, 0x0

    .line 2732
    aget p4, p3, p4

    aget p2, p3, p2

    invoke-virtual {v1, p4, p2}, Landroid/graphics/Rect;->offset(II)V

    .line 2733
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    .line 2735
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-eq p2, p1, :cond_0

    const/16 p2, 0x40

    .line 2736
    invoke-virtual {v0, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 2738
    :cond_0
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-ne p2, p1, :cond_1

    const/16 p1, 0x80

    .line 2739
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 2741
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 p1, 0x10

    .line 2742
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :cond_2
    return-object v0
.end method

.method private createAccessibiltyNodeInfoForInputText(IIII)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "left",
            "top",
            "right",
            "bottom"
        }
    .end annotation

    .line 2695
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->createAccessibilityNodeInfo()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 2696
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSource(Landroid/view/View;I)V

    .line 2697
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-eq v1, v2, :cond_0

    const/16 v1, 0x40

    .line 2698
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 2700
    :cond_0
    iget v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-ne v1, v2, :cond_1

    const/16 v1, 0x80

    .line 2701
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 2703
    :cond_1
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mTempRect:Landroid/graphics/Rect;

    .line 2704
    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    .line 2705
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    .line 2706
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    .line 2708
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mTempArray:[I

    .line 2709
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    const/4 p2, 0x0

    .line 2710
    aget p2, p1, p2

    const/4 p3, 0x1

    aget p1, p1, p3

    invoke-virtual {v1, p2, p1}, Landroid/graphics/Rect;->offset(II)V

    .line 2711
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    return-object v0
.end method

.method private findAccessibilityNodeInfosByTextInChild(Ljava/lang/String;ILjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "searchedLowerCase",
            "virtualViewId",
            "outResult"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    if-eq p2, v0, :cond_5

    const/4 v0, 0x2

    if-eq p2, v0, :cond_2

    const/4 v0, 0x3

    if-eq p2, v0, :cond_0

    goto :goto_0

    .line 2665
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->getVirtualDecrementButtonText()Ljava/lang/String;

    move-result-object p2

    .line 2666
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2667
    invoke-virtual {p0, v0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void

    .line 2672
    :cond_2
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p2}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    .line 2673
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 2674
    invoke-virtual {p0, v0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 2677
    :cond_3
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p2}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    .line 2678
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2679
    invoke-virtual {p0, v0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_0
    return-void

    .line 2685
    :cond_5
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->getVirtualIncrementButtonText()Ljava/lang/String;

    move-result-object p2

    .line 2686
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 2687
    invoke-virtual {p0, v0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    return-void
.end method

.method private getVirtualDecrementButtonText()Ljava/lang/String;
    .locals 3

    .line 2794
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$1900(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 2795
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$2000(Lcom/hozon/widget/HorizontalPicker;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2796
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1, v0}, Lcom/hozon/widget/HorizontalPicker;->access$2100(Lcom/hozon/widget/HorizontalPicker;I)I

    move-result v0

    .line 2798
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$2200(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v1

    if-lt v0, v1, :cond_2

    .line 2799
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$800(Lcom/hozon/widget/HorizontalPicker;)[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1, v0}, Lcom/hozon/widget/HorizontalPicker;->access$2300(Lcom/hozon/widget/HorizontalPicker;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$800(Lcom/hozon/widget/HorizontalPicker;)[Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v2}, Lcom/hozon/widget/HorizontalPicker;->access$2200(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v2

    sub-int/2addr v0, v2

    aget-object v0, v1, v0

    :goto_0
    return-object v0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private getVirtualIncrementButtonText()Ljava/lang/String;
    .locals 3

    .line 2805
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$1900(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 2806
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$2000(Lcom/hozon/widget/HorizontalPicker;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2807
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1, v0}, Lcom/hozon/widget/HorizontalPicker;->access$2100(Lcom/hozon/widget/HorizontalPicker;I)I

    move-result v0

    .line 2809
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$1000(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v1

    if-gt v0, v1, :cond_2

    .line 2810
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$800(Lcom/hozon/widget/HorizontalPicker;)[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1, v0}, Lcom/hozon/widget/HorizontalPicker;->access$2300(Lcom/hozon/widget/HorizontalPicker;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$800(Lcom/hozon/widget/HorizontalPicker;)[Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v2}, Lcom/hozon/widget/HorizontalPicker;->access$2200(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v2

    sub-int/2addr v0, v2

    aget-object v0, v1, v0

    :goto_0
    return-object v0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private hasVirtualDecrementButton()Z
    .locals 2

    .line 2786
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Lcom/hozon/widget/HorizontalPicker;->getWrapSelectorWheel()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Lcom/hozon/widget/HorizontalPicker;->getValue()I

    move-result v0

    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v1}, Lcom/hozon/widget/HorizontalPicker;->getMinValue()I

    move-result v1

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private hasVirtualIncrementButton()Z
    .locals 2

    .line 2790
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Lcom/hozon/widget/HorizontalPicker;->getWrapSelectorWheel()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Lcom/hozon/widget/HorizontalPicker;->getValue()I

    move-result v0

    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v1}, Lcom/hozon/widget/HorizontalPicker;->getMaxValue()I

    move-result v1

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private sendAccessibilityEventForVirtualButton(IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "virtualViewId",
            "eventType",
            "text"
        }
    .end annotation

    return-void
.end method

.method private sendAccessibilityEventForVirtualText(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "eventType"
        }
    .end annotation

    return-void
.end method


# virtual methods
.method public createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "virtualViewId"
        }
    .end annotation

    const/4 v0, -0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    .line 2450
    invoke-super {p0, p1}, Landroid/view/accessibility/AccessibilityNodeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v1, 0x3

    .line 2444
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->getVirtualDecrementButtonText()Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result v3

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getScrollY()I

    move-result v4

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result p1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v0

    iget-object v5, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v5

    sub-int/2addr v0, v5

    add-int v5, p1, v0

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$1500(Lcom/hozon/widget/HorizontalPicker;)I

    move-result p1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$1800(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v0

    add-int v6, p1, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->createAccessibilityNodeInfoForVirtualButton(ILjava/lang/String;IIII)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    .line 2446
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result p1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$1500(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v0

    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$1800(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result v1

    iget-object v2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getRight()I

    move-result v2

    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v3

    sub-int/2addr v2, v3

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v2}, Lcom/hozon/widget/HorizontalPicker;->access$1300(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v2

    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v3}, Lcom/hozon/widget/HorizontalPicker;->access$1800(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v3

    sub-int/2addr v2, v3

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->createAccessibiltyNodeInfoForInputText(IIII)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v1, 0x1

    .line 2448
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->getVirtualIncrementButtonText()Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result v3

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$1300(Lcom/hozon/widget/HorizontalPicker;)I

    move-result p1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$1800(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v0

    sub-int v4, p1, v0

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result p1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v0

    iget-object v5, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v5

    sub-int/2addr v0, v5

    add-int v5, p1, v0

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getScrollY()I

    move-result p1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v0

    iget-object v6, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getTop()I

    move-result v6

    sub-int/2addr v0, v6

    add-int v6, p1, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->createAccessibilityNodeInfoForVirtualButton(ILjava/lang/String;IIII)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    .line 2442
    :cond_3
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result p1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getScrollY()I

    move-result v0

    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result v1

    iget-object v2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getRight()I

    move-result v2

    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v3

    sub-int/2addr v2, v3

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getScrollY()I

    move-result v2

    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v3

    iget-object v4, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getTop()I

    move-result v4

    sub-int/2addr v3, v4

    add-int/2addr v2, v3

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->createAccessibilityNodeInfoForNumberPicker(IIII)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1
.end method

.method public findAccessibilityNodeInfosByText(Ljava/lang/String;I)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "searched",
            "virtualViewId"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation

    .line 2455
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2456
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 2458
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 2459
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, -0x1

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq p2, v2, :cond_2

    if-eq p2, v5, :cond_1

    if-eq p2, v4, :cond_1

    if-eq p2, v3, :cond_1

    .line 2474
    invoke-super {p0, p1, p2}, Landroid/view/accessibility/AccessibilityNodeProvider;->findAccessibilityNodeInfosByText(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 2470
    :cond_1
    invoke-direct {p0, v0, p2, v1}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->findAccessibilityNodeInfosByTextInChild(Ljava/lang/String;ILjava/util/List;)V

    return-object v1

    .line 2462
    :cond_2
    invoke-direct {p0, v0, v3, v1}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->findAccessibilityNodeInfosByTextInChild(Ljava/lang/String;ILjava/util/List;)V

    .line 2463
    invoke-direct {p0, v0, v4, v1}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->findAccessibilityNodeInfosByTextInChild(Ljava/lang/String;ILjava/util/List;)V

    .line 2464
    invoke-direct {p0, v0, v5, v1}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->findAccessibilityNodeInfosByTextInChild(Ljava/lang/String;ILjava/util/List;)V

    return-object v1
.end method

.method public performAction(IILandroid/os/Bundle;)Z
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "virtualViewId",
            "action",
            "arguments"
        }
    .end annotation

    const/4 v0, -0x1

    const/high16 v1, -0x80000000

    const/16 v2, 0x80

    const/16 v3, 0x40

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq p1, v0, :cond_1c

    const/high16 v0, 0x10000

    const v6, 0x8000

    const/16 v7, 0x10

    if-eq p1, v4, :cond_15

    const/4 v8, 0x2

    if-eq p1, v8, :cond_8

    const/4 v8, 0x3

    if-eq p1, v8, :cond_0

    goto/16 :goto_0

    :cond_0
    if-eq p2, v7, :cond_5

    if-eq p2, v3, :cond_3

    if-eq p2, v2, :cond_1

    return v5

    .line 2620
    :cond_1
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-ne p2, p1, :cond_2

    .line 2621
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    .line 2622
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    .line 2623
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getRight()I

    move-result p2

    iget-object p3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p3}, Lcom/hozon/widget/HorizontalPicker;->access$1500(Lcom/hozon/widget/HorizontalPicker;)I

    move-result p3

    invoke-virtual {p1, v5, v5, p2, p3}, Landroid/widget/LinearLayout;->invalidate(IIII)V

    return v4

    :cond_2
    return v5

    .line 2611
    :cond_3
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-eq p2, p1, :cond_4

    .line 2612
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    .line 2613
    invoke-virtual {p0, p1, v6}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    .line 2614
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getRight()I

    move-result p2

    iget-object p3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p3}, Lcom/hozon/widget/HorizontalPicker;->access$1500(Lcom/hozon/widget/HorizontalPicker;)I

    move-result p3

    invoke-virtual {p1, v5, v5, p2, p3}, Landroid/widget/LinearLayout;->invalidate(IIII)V

    return v4

    :cond_4
    return v5

    .line 2602
    :cond_5
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_7

    if-ne p1, v4, :cond_6

    move v5, v4

    .line 2604
    :cond_6
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p2, v5}, Lcom/hozon/widget/HorizontalPicker;->access$200(Lcom/hozon/widget/HorizontalPicker;Z)V

    .line 2605
    invoke-virtual {p0, p1, v4}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    return v4

    :cond_7
    return v5

    :cond_8
    if-eq p2, v4, :cond_13

    if-eq p2, v8, :cond_11

    if-eq p2, v7, :cond_f

    const/16 v7, 0x20

    if-eq p2, v7, :cond_d

    if-eq p2, v3, :cond_b

    if-eq p2, v2, :cond_9

    .line 2563
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Landroid/widget/EditText;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1

    .line 2554
    :cond_9
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-ne p2, p1, :cond_a

    .line 2555
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    .line 2556
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    .line 2557
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->invalidate()V

    return v4

    :cond_a
    return v5

    .line 2545
    :cond_b
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-eq p2, p1, :cond_c

    .line 2546
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    .line 2547
    invoke-virtual {p0, p1, v6}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    .line 2548
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->invalidate()V

    return v4

    :cond_c
    return v5

    .line 2538
    :cond_d
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_e

    .line 2539
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Lcom/hozon/widget/HorizontalPicker;->performLongClick()Z

    return v4

    :cond_e
    return v5

    .line 2531
    :cond_f
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_10

    .line 2532
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Lcom/hozon/widget/HorizontalPicker;->performClick()Z

    return v4

    :cond_10
    return v5

    .line 2524
    :cond_11
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_12

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->isFocused()Z

    move-result p1

    if-eqz p1, :cond_12

    .line 2525
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    return v4

    :cond_12
    return v5

    .line 2518
    :cond_13
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_14

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->isFocused()Z

    move-result p1

    if-nez p1, :cond_14

    .line 2519
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$100(Lcom/hozon/widget/HorizontalPicker;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    move-result p1

    return p1

    :cond_14
    return v5

    :cond_15
    if-eq p2, v7, :cond_1a

    if-eq p2, v3, :cond_18

    if-eq p2, v2, :cond_16

    return v5

    .line 2588
    :cond_16
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-ne p2, p1, :cond_17

    .line 2589
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    .line 2590
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    .line 2591
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$1300(Lcom/hozon/widget/HorizontalPicker;)I

    move-result p2

    iget-object p3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p3}, Landroid/widget/LinearLayout;->getRight()I

    move-result p3

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v0

    invoke-virtual {p1, v5, p2, p3, v0}, Landroid/widget/LinearLayout;->invalidate(IIII)V

    return v4

    :cond_17
    return v5

    .line 2579
    :cond_18
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-eq p2, p1, :cond_19

    .line 2580
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    .line 2581
    invoke-virtual {p0, p1, v6}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    .line 2582
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalPicker;->access$1300(Lcom/hozon/widget/HorizontalPicker;)I

    move-result p2

    iget-object p3, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p3}, Landroid/widget/LinearLayout;->getRight()I

    move-result p3

    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v0

    invoke-virtual {p1, v5, p2, p3, v0}, Landroid/widget/LinearLayout;->invalidate(IIII)V

    return v4

    :cond_19
    return v5

    .line 2571
    :cond_1a
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_1b

    .line 2572
    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p2, v4}, Lcom/hozon/widget/HorizontalPicker;->access$200(Lcom/hozon/widget/HorizontalPicker;Z)V

    .line 2573
    invoke-virtual {p0, p1, v4}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualView(II)V

    return v4

    :cond_1b
    return v5

    :cond_1c
    if-eq p2, v3, :cond_25

    if-eq p2, v2, :cond_23

    const/16 v0, 0x1000

    if-eq p2, v0, :cond_20

    const/16 v0, 0x2000

    if-eq p2, v0, :cond_1d

    const v0, 0x1020038

    if-eq p2, v0, :cond_1d

    const v0, 0x102003a

    if-eq p2, v0, :cond_20

    .line 2632
    :goto_0
    invoke-super {p0, p1, p2, p3}, Landroid/view/accessibility/AccessibilityNodeProvider;->performAction(IILandroid/os/Bundle;)Z

    move-result p1

    return p1

    .line 2506
    :cond_1d
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_1f

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Lcom/hozon/widget/HorizontalPicker;->getWrapSelectorWheel()Z

    move-result p1

    if-nez p1, :cond_1e

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Lcom/hozon/widget/HorizontalPicker;->getValue()I

    move-result p1

    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Lcom/hozon/widget/HorizontalPicker;->getMinValue()I

    move-result p2

    if-le p1, p2, :cond_1f

    .line 2507
    :cond_1e
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1, v5}, Lcom/hozon/widget/HorizontalPicker;->access$200(Lcom/hozon/widget/HorizontalPicker;Z)V

    return v4

    :cond_1f
    return v5

    .line 2498
    :cond_20
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Lcom/hozon/widget/HorizontalPicker;->getWrapSelectorWheel()Z

    move-result p1

    if-nez p1, :cond_21

    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1}, Lcom/hozon/widget/HorizontalPicker;->getValue()I

    move-result p1

    iget-object p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p2}, Lcom/hozon/widget/HorizontalPicker;->getMaxValue()I

    move-result p2

    if-ge p1, p2, :cond_22

    .line 2499
    :cond_21
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {p1, v4}, Lcom/hozon/widget/HorizontalPicker;->access$200(Lcom/hozon/widget/HorizontalPicker;Z)V

    return v4

    :cond_22
    return v5

    .line 2490
    :cond_23
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-ne p2, p1, :cond_24

    .line 2491
    iput v1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    return v4

    :cond_24
    return v5

    .line 2483
    :cond_25
    iget p2, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    if-eq p2, p1, :cond_26

    .line 2484
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->mAccessibilityFocusedView:I

    return v4

    :cond_26
    return v5
.end method

.method public sendAccessibilityEventForVirtualView(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "virtualViewId",
            "eventType"
        }
    .end annotation

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 2638
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->hasVirtualDecrementButton()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2639
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->getVirtualDecrementButtonText()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualButton(IILjava/lang/String;)V

    goto :goto_0

    .line 2644
    :cond_1
    invoke-direct {p0, p2}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualText(I)V

    goto :goto_0

    .line 2648
    :cond_2
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->hasVirtualIncrementButton()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2649
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->getVirtualIncrementButtonText()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/HorizontalPicker$AccessibilityNodeProviderImpl;->sendAccessibilityEventForVirtualButton(IILjava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method
