.class public Lcom/hozonauto/sr/unity/data/DayMode;
.super Ljava/lang/Object;
.source "DayMode.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/hozonauto/sr/unity/data/DayMode;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field dayMode:Ljava/lang/String;

.field themeType:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 20
    new-instance v0, Lcom/hozonauto/sr/unity/data/DayMode$1;

    invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/DayMode$1;-><init>()V

    sput-object v0, Lcom/hozonauto/sr/unity/data/DayMode;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/DayMode;->dayMode:Ljava/lang/String;

    .line 17
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/sr/unity/data/DayMode;->themeType:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/hozonauto/sr/unity/data/DayMode;->dayMode:Ljava/lang/String;

    .line 12
    iput-object p2, p0, Lcom/hozonauto/sr/unity/data/DayMode;->themeType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 39
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/DayMode;->dayMode:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 40
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/DayMode;->themeType:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
