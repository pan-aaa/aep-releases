.class public final Lhozonauto/carlan/CommonMessage;
.super Ljava/lang/Object;
.source "CommonMessage.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lhozonauto/carlan/CommonMessage;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mBundle:Landroid/os/Bundle;

.field private mMessage:Ljava/lang/String;

.field private mMsgType:I

.field private mSubtype:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 21
    new-instance v0, Lhozonauto/carlan/CommonMessage$1;

    invoke-direct {v0}, Lhozonauto/carlan/CommonMessage$1;-><init>()V

    sput-object v0, Lhozonauto/carlan/CommonMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    .line 102
    iget-object v0, p0, Lhozonauto/carlan/CommonMessage;->mMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getMsgType()I
    .registers 2

    .line 82
    iget v0, p0, Lhozonauto/carlan/CommonMessage;->mMsgType:I

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .registers 4

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lhozonauto/carlan/CommonMessage;->mMsgType:I

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lhozonauto/carlan/CommonMessage;->mSubtype:I

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lhozonauto/carlan/CommonMessage;->mMessage:Ljava/lang/String;

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/16 v1, -0x7b9

    if-eq v0, v1, :cond_32

    const/16 v1, 0x7bc

    if-eq v0, v1, :cond_26

    const-string p1, "CommonMessage"

    const-string v0, "Illegal value unmarshalling AudioAttributes, can\'t initialize bundle"

    .line 67
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_35

    .line 64
    :cond_26
    new-instance v0, Landroid/os/Bundle;

    invoke-virtual {p1}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    iput-object v0, p0, Lhozonauto/carlan/CommonMessage;->mBundle:Landroid/os/Bundle;

    goto :goto_35

    :cond_32
    const/4 p1, 0x0

    .line 61
    iput-object p1, p0, Lhozonauto/carlan/CommonMessage;->mBundle:Landroid/os/Bundle;

    :goto_35
    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .registers 2

    if-nez p1, :cond_4

    const-string p1, ""

    .line 98
    :cond_4
    iput-object p1, p0, Lhozonauto/carlan/CommonMessage;->mMessage:Ljava/lang/String;

    return-void
.end method

.method public setMsgType(I)V
    .registers 2

    .line 86
    iput p1, p0, Lhozonauto/carlan/CommonMessage;->mMsgType:I

    return-void
.end method

.method public setSubtype(I)V
    .registers 2

    .line 90
    iput p1, p0, Lhozonauto/carlan/CommonMessage;->mSubtype:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{msgType=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lhozonauto/carlan/CommonMessage;->mMsgType:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " subtype="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lhozonauto/carlan/CommonMessage;->mSubtype:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "; message="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lhozonauto/carlan/CommonMessage;->mMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; extra=["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lhozonauto/carlan/CommonMessage;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " ]}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 39
    iget p2, p0, Lhozonauto/carlan/CommonMessage;->mMsgType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 40
    iget p2, p0, Lhozonauto/carlan/CommonMessage;->mSubtype:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 41
    iget-object p2, p0, Lhozonauto/carlan/CommonMessage;->mMessage:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 42
    iget-object p2, p0, Lhozonauto/carlan/CommonMessage;->mBundle:Landroid/os/Bundle;

    if-nez p2, :cond_19

    const/16 p2, -0x7b9

    .line 43
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_23

    :cond_19
    const/16 p2, 0x7bc

    .line 45
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    iget-object p2, p0, Lhozonauto/carlan/CommonMessage;->mBundle:Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    :goto_23
    return-void
.end method
