.class final Lcom/hozonauto/commonbase/bean/CloudConfig$1;
.super Ljava/lang/Object;
.source "CloudConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/bean/CloudConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/hozonauto/commonbase/bean/CloudConfig;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/hozonauto/commonbase/bean/CloudConfig;
    .registers 3

    .line 59
    new-instance v0, Lcom/hozonauto/commonbase/bean/CloudConfig;

    invoke-direct {v0, p1}, Lcom/hozonauto/commonbase/bean/CloudConfig;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 56
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/bean/CloudConfig$1;->createFromParcel(Landroid/os/Parcel;)Lcom/hozonauto/commonbase/bean/CloudConfig;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/hozonauto/commonbase/bean/CloudConfig;
    .registers 2

    .line 64
    new-array p1, p1, [Lcom/hozonauto/commonbase/bean/CloudConfig;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 56
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/bean/CloudConfig$1;->newArray(I)[Lcom/hozonauto/commonbase/bean/CloudConfig;

    move-result-object p1

    return-object p1
.end method
