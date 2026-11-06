.class Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;
.super Ljava/lang/Object;
.source "HorizontalPicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/HorizontalPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SetSelectionCommand"
.end annotation


# instance fields
.field private final mInputText:Landroid/widget/EditText;

.field private mPosted:Z

.field private mSelectionEnd:I

.field private mSelectionStart:I


# direct methods
.method public constructor <init>(Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inputText"
        }
    .end annotation

    .line 2346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2347
    iput-object p1, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mInputText:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 2361
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mPosted:Z

    if-eqz v0, :cond_0

    .line 2362
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mInputText:Landroid/widget/EditText;

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 2363
    iput-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mPosted:Z

    :cond_0
    return-void
.end method

.method public post(II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "selectionStart",
            "selectionEnd"
        }
    .end annotation

    .line 2351
    iput p1, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mSelectionStart:I

    .line 2352
    iput p2, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mSelectionEnd:I

    .line 2354
    iget-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mPosted:Z

    if-nez p1, :cond_0

    .line 2355
    iget-object p1, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mInputText:Landroid/widget/EditText;

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    .line 2356
    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mPosted:Z

    :cond_0
    return-void
.end method

.method public run()V
    .locals 3

    const/4 v0, 0x0

    .line 2369
    iput-boolean v0, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mPosted:Z

    .line 2370
    iget-object v0, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mInputText:Landroid/widget/EditText;

    iget v1, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mSelectionStart:I

    iget v2, p0, Lcom/hozon/widget/HorizontalPicker$SetSelectionCommand;->mSelectionEnd:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/EditText;->setSelection(II)V

    return-void
.end method
