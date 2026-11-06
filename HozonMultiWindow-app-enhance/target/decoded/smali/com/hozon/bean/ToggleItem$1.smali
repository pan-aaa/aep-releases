.class Lcom/hozon/bean/ToggleItem$1;
.super Ljava/lang/Object;
.source "ToggleItem.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/bean/ToggleItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/hozon/bean/ToggleItem;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/hozon/bean/ToggleItem;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "source"
        }
    .end annotation

    .line 94
    new-instance v0, Lcom/hozon/bean/ToggleItem;

    invoke-direct {v0, p1}, Lcom/hozon/bean/ToggleItem;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "source"
        }
    .end annotation

    .line 91
    invoke-virtual {p0, p1}, Lcom/hozon/bean/ToggleItem$1;->createFromParcel(Landroid/os/Parcel;)Lcom/hozon/bean/ToggleItem;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/hozon/bean/ToggleItem;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 99
    new-array p1, p1, [Lcom/hozon/bean/ToggleItem;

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

    .line 91
    invoke-virtual {p0, p1}, Lcom/hozon/bean/ToggleItem$1;->newArray(I)[Lcom/hozon/bean/ToggleItem;

    move-result-object p1

    return-object p1
.end method
