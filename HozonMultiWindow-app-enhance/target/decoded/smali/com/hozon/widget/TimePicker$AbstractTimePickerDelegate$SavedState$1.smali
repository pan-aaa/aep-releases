.class Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState$1;
.super Ljava/lang/Object;
.source "TimePicker.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 530
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .line 533
    new-instance v0, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;-><init>(Landroid/os/Parcel;Lcom/hozon/widget/TimePicker$1;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "in"
        }
    .end annotation

    .line 530
    invoke-virtual {p0, p1}, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState$1;->createFromParcel(Landroid/os/Parcel;)Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 538
    new-array p1, p1, [Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "size"
        }
    .end annotation

    .line 530
    invoke-virtual {p0, p1}, Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState$1;->newArray(I)[Lcom/hozon/widget/TimePicker$AbstractTimePickerDelegate$SavedState;

    move-result-object p1

    return-object p1
.end method
