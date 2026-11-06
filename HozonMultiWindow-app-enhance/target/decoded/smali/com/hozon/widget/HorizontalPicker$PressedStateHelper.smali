.class Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;
.super Ljava/lang/Object;
.source "HorizontalPicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/HorizontalPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PressedStateHelper"
.end annotation


# static fields
.field public static final BUTTON_DECREMENT:I = 0x2

.field public static final BUTTON_INCREMENT:I = 0x1


# instance fields
.field private final MODE_PRESS:I

.field private final MODE_TAPPED:I

.field private mManagedButton:I

.field private mMode:I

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

    .line 2221
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 2225
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->MODE_PRESS:I

    const/4 p1, 0x2

    .line 2226
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->MODE_TAPPED:I

    return-void
.end method


# virtual methods
.method public buttonPressDelayed(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "button"
        }
    .end annotation

    .line 2246
    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->cancel()V

    const/4 v0, 0x1

    .line 2247
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->mMode:I

    .line 2248
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->mManagedButton:I

    .line 2249
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {}, Landroid/view/ViewConfiguration;->getTapTimeout()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, p0, v0, v1}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public buttonTapped(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "button"
        }
    .end annotation

    .line 2253
    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->cancel()V

    const/4 v0, 0x2

    .line 2254
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->mMode:I

    .line 2255
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->mManagedButton:I

    .line 2256
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public cancel()V
    .locals 5

    const/4 v0, 0x0

    .line 2232
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->mMode:I

    .line 2233
    iput v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->mManagedButton:I

    .line 2234
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2235
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$1200(Lcom/hozon/widget/HorizontalPicker;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2236
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1, v0}, Lcom/hozon/widget/HorizontalPicker;->access$1202(Lcom/hozon/widget/HorizontalPicker;Z)Z

    .line 2237
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$1300(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v2

    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getRight()I

    move-result v3

    iget-object v4, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v4

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/widget/LinearLayout;->invalidate(IIII)V

    .line 2239
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1, v0}, Lcom/hozon/widget/HorizontalPicker;->access$1402(Lcom/hozon/widget/HorizontalPicker;Z)Z

    .line 2240
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalPicker;->access$1400(Lcom/hozon/widget/HorizontalPicker;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2241
    iget-object v1, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getRight()I

    move-result v2

    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v3}, Lcom/hozon/widget/HorizontalPicker;->access$1500(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v3

    invoke-virtual {v1, v0, v0, v2, v3}, Landroid/widget/LinearLayout;->invalidate(IIII)V

    :cond_1
    return-void
.end method

.method public run()V
    .locals 6

    .line 2261
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->mMode:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_5

    if-eq v0, v1, :cond_0

    goto/16 :goto_0

    .line 2277
    :cond_0
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->mManagedButton:I

    if-eq v0, v3, :cond_3

    if-eq v0, v1, :cond_1

    goto/16 :goto_0

    .line 2287
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$1400(Lcom/hozon/widget/HorizontalPicker;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 2288
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {}, Landroid/view/ViewConfiguration;->getPressedStateDuration()I

    move-result v1

    int-to-long v4, v1

    invoke-virtual {v0, p0, v4, v5}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2290
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0, v3}, Lcom/hozon/widget/HorizontalPicker;->access$1480(Lcom/hozon/widget/HorizontalPicker;I)Z

    .line 2291
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v1

    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v3}, Lcom/hozon/widget/HorizontalPicker;->access$1500(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v3

    invoke-virtual {v0, v2, v2, v1, v3}, Landroid/widget/LinearLayout;->invalidate(IIII)V

    goto :goto_0

    .line 2279
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$1200(Lcom/hozon/widget/HorizontalPicker;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 2280
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {}, Landroid/view/ViewConfiguration;->getPressedStateDuration()I

    move-result v1

    int-to-long v4, v1

    invoke-virtual {v0, p0, v4, v5}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2282
    :cond_4
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0, v3}, Lcom/hozon/widget/HorizontalPicker;->access$1280(Lcom/hozon/widget/HorizontalPicker;I)Z

    .line 2283
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$1300(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v1

    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getRight()I

    move-result v3

    iget-object v4, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v4

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/widget/LinearLayout;->invalidate(IIII)V

    goto :goto_0

    .line 2263
    :cond_5
    iget v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->mManagedButton:I

    if-eq v0, v3, :cond_7

    if-eq v0, v1, :cond_6

    goto :goto_0

    .line 2270
    :cond_6
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0, v3}, Lcom/hozon/widget/HorizontalPicker;->access$1402(Lcom/hozon/widget/HorizontalPicker;Z)Z

    .line 2271
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v1

    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v3}, Lcom/hozon/widget/HorizontalPicker;->access$1500(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v3

    invoke-virtual {v0, v2, v2, v1, v3}, Landroid/widget/LinearLayout;->invalidate(IIII)V

    goto :goto_0

    .line 2265
    :cond_7
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0, v3}, Lcom/hozon/widget/HorizontalPicker;->access$1202(Lcom/hozon/widget/HorizontalPicker;Z)Z

    .line 2266
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalPicker;->access$1300(Lcom/hozon/widget/HorizontalPicker;)I

    move-result v1

    iget-object v3, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getRight()I

    move-result v3

    iget-object v4, p0, Lcom/hozon/widget/HorizontalPicker$PressedStateHelper;->this$0:Lcom/hozon/widget/HorizontalPicker;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v4

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/widget/LinearLayout;->invalidate(IIII)V

    :goto_0
    return-void
.end method
