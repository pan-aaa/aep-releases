.class final Lof/mediaserver/hz/MediaDisplayInfo$1;
.super Ljava/lang/Object;
.source "MediaDisplayInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lof/mediaserver/hz/MediaDisplayInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lof/mediaserver/hz/MediaDisplayInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 38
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

    .line 38
    invoke-virtual {p0, p1}, Lof/mediaserver/hz/MediaDisplayInfo$1;->createFromParcel(Landroid/os/Parcel;)Lof/mediaserver/hz/MediaDisplayInfo;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lof/mediaserver/hz/MediaDisplayInfo;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .line 41
    new-instance v0, Lof/mediaserver/hz/MediaDisplayInfo;

    invoke-direct {v0, p1}, Lof/mediaserver/hz/MediaDisplayInfo;-><init>(Landroid/os/Parcel;)V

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

    .line 38
    invoke-virtual {p0, p1}, Lof/mediaserver/hz/MediaDisplayInfo$1;->newArray(I)[Lof/mediaserver/hz/MediaDisplayInfo;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lof/mediaserver/hz/MediaDisplayInfo;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 46
    new-array p1, p1, [Lof/mediaserver/hz/MediaDisplayInfo;

    return-object p1
.end method
