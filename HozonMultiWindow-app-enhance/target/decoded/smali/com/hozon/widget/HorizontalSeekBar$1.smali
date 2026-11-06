.class Lcom/hozon/widget/HorizontalSeekBar$1;
.super Ljava/lang/Object;
.source "HorizontalSeekBar.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/HorizontalSeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/HorizontalSeekBar;


# direct methods
.method constructor <init>(Lcom/hozon/widget/HorizontalSeekBar;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 366
    iput-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar$1;->this$0:Lcom/hozon/widget/HorizontalSeekBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .line 369
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e9

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar$1;->this$0:Lcom/hozon/widget/HorizontalSeekBar;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalSeekBar;->access$000(Lcom/hozon/widget/HorizontalSeekBar;)F

    move-result v0

    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar$1;->this$0:Lcom/hozon/widget/HorizontalSeekBar;

    invoke-static {v1}, Lcom/hozon/widget/HorizontalSeekBar;->access$100(Lcom/hozon/widget/HorizontalSeekBar;)I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 370
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar$1;->this$0:Lcom/hozon/widget/HorizontalSeekBar;

    invoke-static {p1}, Lcom/hozon/widget/HorizontalSeekBar;->access$100(Lcom/hozon/widget/HorizontalSeekBar;)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1, v0}, Lcom/hozon/widget/HorizontalSeekBar;->access$002(Lcom/hozon/widget/HorizontalSeekBar;F)F

    goto :goto_0

    .line 372
    :cond_0
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x3ea

    if-ne p1, v0, :cond_1

    .line 373
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar$1;->this$0:Lcom/hozon/widget/HorizontalSeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getPaddingTop()I

    move-result p1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar$1;->this$0:Lcom/hozon/widget/HorizontalSeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr p1, v0

    int-to-float p1, p1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar$1;->this$0:Lcom/hozon/widget/HorizontalSeekBar;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalSeekBar;->access$200(Lcom/hozon/widget/HorizontalSeekBar;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr v0, v1

    add-float/2addr p1, v0

    float-to-int p1, p1

    .line 374
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar$1;->this$0:Lcom/hozon/widget/HorizontalSeekBar;

    invoke-static {v0}, Lcom/hozon/widget/HorizontalSeekBar;->access$000(Lcom/hozon/widget/HorizontalSeekBar;)F

    move-result v0

    int-to-float p1, p1

    cmpg-float v0, v0, p1

    if-gez v0, :cond_1

    .line 375
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar$1;->this$0:Lcom/hozon/widget/HorizontalSeekBar;

    invoke-static {v0, p1}, Lcom/hozon/widget/HorizontalSeekBar;->access$002(Lcom/hozon/widget/HorizontalSeekBar;F)F

    .line 379
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar$1;->this$0:Lcom/hozon/widget/HorizontalSeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->invalidate()V

    const/4 p1, 0x0

    return p1
.end method
