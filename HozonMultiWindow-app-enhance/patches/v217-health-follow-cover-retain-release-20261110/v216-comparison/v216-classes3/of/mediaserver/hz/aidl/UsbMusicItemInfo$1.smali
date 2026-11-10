.class final Lof/mediaserver/hz/aidl/UsbMusicItemInfo$1;
.super Ljava/lang/Object;
.source "UsbMusicItemInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lof/mediaserver/hz/aidl/UsbMusicItemInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lof/mediaserver/hz/aidl/UsbMusicItemInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "in"
        }
    .end annotation

    .line 36
    invoke-virtual {p0, p1}, Lof/mediaserver/hz/aidl/UsbMusicItemInfo$1;->createFromParcel(Landroid/os/Parcel;)Lof/mediaserver/hz/aidl/UsbMusicItemInfo;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lof/mediaserver/hz/aidl/UsbMusicItemInfo;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .line 39
    new-instance v0, Lof/mediaserver/hz/aidl/UsbMusicItemInfo;

    invoke-direct {v0, p1}, Lof/mediaserver/hz/aidl/UsbMusicItemInfo;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "size"
        }
    .end annotation

    .line 36
    invoke-virtual {p0, p1}, Lof/mediaserver/hz/aidl/UsbMusicItemInfo$1;->newArray(I)[Lof/mediaserver/hz/aidl/UsbMusicItemInfo;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lof/mediaserver/hz/aidl/UsbMusicItemInfo;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 44
    new-array p1, p1, [Lof/mediaserver/hz/aidl/UsbMusicItemInfo;

    return-object p1
.end method
