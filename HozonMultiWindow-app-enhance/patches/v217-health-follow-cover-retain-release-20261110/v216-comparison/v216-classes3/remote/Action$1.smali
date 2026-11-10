.class final Lremote/Action$1;
.super Ljava/lang/Object;
.source "Action.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lremote/Action;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lremote/Action;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 30
    invoke-virtual {p0, p1}, Lremote/Action$1;->createFromParcel(Landroid/os/Parcel;)Lremote/Action;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lremote/Action;
    .registers 4

    .line 32
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    .line 34
    new-instance v0, Lremote/ReflectionAction;

    invoke-direct {v0, p1}, Lremote/ReflectionAction;-><init>(Landroid/os/Parcel;)V

    return-object v0

    :cond_d
    const/4 v1, 0x1

    if-ne v0, v1, :cond_16

    .line 36
    new-instance v0, Lremote/SetOnClickPendingIntent;

    invoke-direct {v0, p1}, Lremote/SetOnClickPendingIntent;-><init>(Landroid/os/Parcel;)V

    return-object v0

    .line 38
    :cond_16
    new-instance v0, Lremote/Action;

    invoke-direct {v0, p1}, Lremote/Action;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 30
    invoke-virtual {p0, p1}, Lremote/Action$1;->newArray(I)[Lremote/Action;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lremote/Action;
    .registers 2

    .line 43
    new-array p1, p1, [Lremote/Action;

    return-object p1
.end method
