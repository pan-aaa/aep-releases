.class final Lcom/hozonauto/sr/unity/data/DayMode$1;
.super Ljava/lang/Object;
.source "DayMode.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/unity/data/DayMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/hozonauto/sr/unity/data/DayMode;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/hozonauto/sr/unity/data/DayMode;
    .registers 3

    .line 23
    new-instance v0, Lcom/hozonauto/sr/unity/data/DayMode;

    invoke-direct {v0, p1}, Lcom/hozonauto/sr/unity/data/DayMode;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 20
    invoke-virtual {p0, p1}, Lcom/hozonauto/sr/unity/data/DayMode$1;->createFromParcel(Landroid/os/Parcel;)Lcom/hozonauto/sr/unity/data/DayMode;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/hozonauto/sr/unity/data/DayMode;
    .registers 2

    .line 28
    new-array p1, p1, [Lcom/hozonauto/sr/unity/data/DayMode;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 20
    invoke-virtual {p0, p1}, Lcom/hozonauto/sr/unity/data/DayMode$1;->newArray(I)[Lcom/hozonauto/sr/unity/data/DayMode;

    move-result-object p1

    return-object p1
.end method
