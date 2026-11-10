.class public Lcom/hozonauto/maplibs/navinfo/AidlLocation;
.super Ljava/lang/Object;
.source "AidlLocation.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/hozonauto/maplibs/navinfo/AidlLocation;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public lat:D

.field public lon:D


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 48
    new-instance v0, Lcom/hozonauto/maplibs/navinfo/AidlLocation$1;

    invoke-direct {v0}, Lcom/hozonauto/maplibs/navinfo/AidlLocation$1;-><init>()V

    sput-object v0, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lon:D

    .line 34
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lat:D

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 39
    iget-wide v0, p0, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lon:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 40
    iget-wide v0, p0, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lat:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    return-void
.end method
