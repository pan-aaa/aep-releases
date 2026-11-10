.class final Lremote/SetOnClickPendingIntent$2;
.super Ljava/lang/Object;
.source "SetOnClickPendingIntent.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lremote/SetOnClickPendingIntent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lremote/SetOnClickPendingIntent;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 69
    invoke-virtual {p0, p1}, Lremote/SetOnClickPendingIntent$2;->createFromParcel(Landroid/os/Parcel;)Lremote/SetOnClickPendingIntent;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lremote/SetOnClickPendingIntent;
    .registers 3

    .line 71
    new-instance v0, Lremote/SetOnClickPendingIntent;

    invoke-direct {v0, p1}, Lremote/SetOnClickPendingIntent;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 69
    invoke-virtual {p0, p1}, Lremote/SetOnClickPendingIntent$2;->newArray(I)[Lremote/SetOnClickPendingIntent;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lremote/SetOnClickPendingIntent;
    .registers 2

    .line 75
    new-array p1, p1, [Lremote/SetOnClickPendingIntent;

    return-object p1
.end method
