.class Lhozonauto/carlan/CommonMessage$1;
.super Ljava/lang/Object;
.source "CommonMessage.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/CommonMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lhozonauto/carlan/CommonMessage;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lhozonauto/carlan/CommonMessage;
    .registers 3

    .line 24
    new-instance v0, Lhozonauto/carlan/CommonMessage;

    invoke-direct {v0}, Lhozonauto/carlan/CommonMessage;-><init>()V

    .line 25
    invoke-virtual {v0, p1}, Lhozonauto/carlan/CommonMessage;->readFromParcel(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 22
    invoke-virtual {p0, p1}, Lhozonauto/carlan/CommonMessage$1;->createFromParcel(Landroid/os/Parcel;)Lhozonauto/carlan/CommonMessage;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lhozonauto/carlan/CommonMessage;
    .registers 2

    .line 30
    new-array p1, p1, [Lhozonauto/carlan/CommonMessage;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 22
    invoke-virtual {p0, p1}, Lhozonauto/carlan/CommonMessage$1;->newArray(I)[Lhozonauto/carlan/CommonMessage;

    move-result-object p1

    return-object p1
.end method
