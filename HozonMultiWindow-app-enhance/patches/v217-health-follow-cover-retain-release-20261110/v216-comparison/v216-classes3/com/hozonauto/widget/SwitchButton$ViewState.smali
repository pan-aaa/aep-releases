.class Lcom/hozonauto/widget/SwitchButton$ViewState;
.super Ljava/lang/Object;
.source "SwitchButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/SwitchButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewState"
.end annotation


# instance fields
.field checkedLineColor:I

.field radius:F

.field stateColor:I

.field thumbX:F

.field thumbY:F


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1480
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/SwitchButton$ViewState;Lcom/hozonauto/widget/SwitchButton$ViewState;)V
    .registers 2

    .line 1457
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/SwitchButton$ViewState;->copy(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    return-void
.end method

.method private copy(Lcom/hozonauto/widget/SwitchButton$ViewState;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "source"
        }
    .end annotation

    .line 1484
    iget v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    iput v0, p0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    .line 1485
    iget v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    iput v0, p0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    .line 1486
    iget v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    iput v0, p0, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    .line 1487
    iget v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->checkedLineColor:I

    iput v0, p0, Lcom/hozonauto/widget/SwitchButton$ViewState;->checkedLineColor:I

    .line 1488
    iget p1, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->radius:F

    iput p1, p0, Lcom/hozonauto/widget/SwitchButton$ViewState;->radius:F

    return-void
.end method
