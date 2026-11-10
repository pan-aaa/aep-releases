.class final Lof/mediaserver/hz/HzMediaInfo$1;
.super Ljava/lang/Object;
.source "HzMediaInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lof/mediaserver/hz/HzMediaInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lof/mediaserver/hz/HzMediaInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 74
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

    .line 74
    invoke-virtual {p0, p1}, Lof/mediaserver/hz/HzMediaInfo$1;->createFromParcel(Landroid/os/Parcel;)Lof/mediaserver/hz/HzMediaInfo;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lof/mediaserver/hz/HzMediaInfo;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .line 77
    new-instance v0, Lof/mediaserver/hz/HzMediaInfo;

    invoke-direct {v0, p1}, Lof/mediaserver/hz/HzMediaInfo;-><init>(Landroid/os/Parcel;)V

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

    .line 74
    invoke-virtual {p0, p1}, Lof/mediaserver/hz/HzMediaInfo$1;->newArray(I)[Lof/mediaserver/hz/HzMediaInfo;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lof/mediaserver/hz/HzMediaInfo;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 82
    new-array p1, p1, [Lof/mediaserver/hz/HzMediaInfo;

    return-object p1
.end method
