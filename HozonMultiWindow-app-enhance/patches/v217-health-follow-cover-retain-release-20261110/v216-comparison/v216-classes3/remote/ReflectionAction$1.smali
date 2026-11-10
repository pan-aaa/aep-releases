.class final Lremote/ReflectionAction$1;
.super Ljava/lang/Object;
.source "ReflectionAction.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lremote/ReflectionAction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lremote/ReflectionAction;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 131
    invoke-virtual {p0, p1}, Lremote/ReflectionAction$1;->createFromParcel(Landroid/os/Parcel;)Lremote/ReflectionAction;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lremote/ReflectionAction;
    .registers 3

    .line 133
    new-instance v0, Lremote/ReflectionAction;

    invoke-direct {v0, p1}, Lremote/ReflectionAction;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 131
    invoke-virtual {p0, p1}, Lremote/ReflectionAction$1;->newArray(I)[Lremote/ReflectionAction;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lremote/ReflectionAction;
    .registers 2

    .line 137
    new-array p1, p1, [Lremote/ReflectionAction;

    return-object p1
.end method
