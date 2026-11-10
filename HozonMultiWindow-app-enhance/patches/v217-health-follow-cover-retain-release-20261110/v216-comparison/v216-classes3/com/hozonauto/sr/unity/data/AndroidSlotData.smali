.class public Lcom/hozonauto/sr/unity/data/AndroidSlotData;
.super Ljava/lang/Object;
.source "AndroidSlotData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/hozonauto/sr/unity/data/AndroidSlotData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public id:B

.field public values:[F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 57
    new-instance v0, Lcom/hozonauto/sr/unity/data/AndroidSlotData$1;

    invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/AndroidSlotData$1;-><init>()V

    sput-object v0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xd

    new-array v0, v0, [F

    .line 16
    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;->values:[F

    return-void
.end method

.method public constructor <init>(B[F)V
    .registers 3

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-byte p1, p0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;->id:B

    .line 12
    iput-object p2, p0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;->values:[F

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    iput-byte v0, p0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;->id:B

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;->values:[F

    return-void
.end method

.method public static InitData()Lcom/hozonauto/sr/unity/data/AndroidSlotData;
    .registers 6

    const/16 v0, 0xd

    new-array v0, v0, [F

    const/high16 v1, 0x40200000    # 2.5f

    const/4 v2, 0x0

    aput v1, v0, v2

    const v2, -0x404ccccd    # -1.4f

    const/4 v3, 0x1

    aput v2, v0, v3

    const/4 v4, 0x2

    aput v1, v0, v4

    const v1, 0x3fb33333    # 1.4f

    const/4 v4, 0x3

    aput v1, v0, v4

    const/high16 v4, -0x3fe00000    # -2.5f

    const/4 v5, 0x4

    aput v4, v0, v5

    const/4 v5, 0x5

    aput v2, v0, v5

    const/4 v2, 0x6

    aput v4, v0, v2

    const/4 v2, 0x7

    aput v1, v0, v2

    const/16 v1, 0x8

    const/4 v2, 0x0

    aput v2, v0, v1

    const/16 v1, 0xb

    const/high16 v2, 0x40000000    # 2.0f

    aput v2, v0, v1

    .line 31
    new-instance v1, Lcom/hozonauto/sr/unity/data/AndroidSlotData;

    invoke-direct {v1, v3, v0}, Lcom/hozonauto/sr/unity/data/AndroidSlotData;-><init>(B[F)V

    return-object v1
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .registers 3

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    iput-byte v0, p0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;->id:B

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;->values:[F

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 43
    iget-byte p2, p0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;->id:B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 44
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;->values:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    return-void
.end method
