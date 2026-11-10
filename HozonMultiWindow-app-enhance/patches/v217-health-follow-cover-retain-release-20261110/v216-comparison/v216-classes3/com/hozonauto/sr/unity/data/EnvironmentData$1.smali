.class final Lcom/hozonauto/sr/unity/data/EnvironmentData$1;
.super Ljava/lang/Object;
.source "EnvironmentData.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/unity/data/EnvironmentData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/hozonauto/sr/unity/data/EnvironmentData;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 298
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/hozonauto/sr/unity/data/EnvironmentData;
    .registers 3

    .line 301
    new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-direct {v0, p1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 298
    invoke-virtual {p0, p1}, Lcom/hozonauto/sr/unity/data/EnvironmentData$1;->createFromParcel(Landroid/os/Parcel;)Lcom/hozonauto/sr/unity/data/EnvironmentData;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/hozonauto/sr/unity/data/EnvironmentData;
    .registers 2

    .line 306
    new-array p1, p1, [Lcom/hozonauto/sr/unity/data/EnvironmentData;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 298
    invoke-virtual {p0, p1}, Lcom/hozonauto/sr/unity/data/EnvironmentData$1;->newArray(I)[Lcom/hozonauto/sr/unity/data/EnvironmentData;

    move-result-object p1

    return-object p1
.end method
