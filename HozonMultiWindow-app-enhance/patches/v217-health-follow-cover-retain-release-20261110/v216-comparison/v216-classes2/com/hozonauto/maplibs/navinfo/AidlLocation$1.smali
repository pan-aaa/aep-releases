.class final Lcom/hozonauto/maplibs/navinfo/AidlLocation$1;
.super Ljava/lang/Object;
.source "AidlLocation.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navinfo/AidlLocation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/hozonauto/maplibs/navinfo/AidlLocation;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/hozonauto/maplibs/navinfo/AidlLocation;
    .registers 3

    .line 51
    new-instance v0, Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    invoke-direct {v0, p1}, Lcom/hozonauto/maplibs/navinfo/AidlLocation;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 48
    invoke-virtual {p0, p1}, Lcom/hozonauto/maplibs/navinfo/AidlLocation$1;->createFromParcel(Landroid/os/Parcel;)Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/hozonauto/maplibs/navinfo/AidlLocation;
    .registers 2

    .line 56
    new-array p1, p1, [Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 48
    invoke-virtual {p0, p1}, Lcom/hozonauto/maplibs/navinfo/AidlLocation$1;->newArray(I)[Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    move-result-object p1

    return-object p1
.end method
