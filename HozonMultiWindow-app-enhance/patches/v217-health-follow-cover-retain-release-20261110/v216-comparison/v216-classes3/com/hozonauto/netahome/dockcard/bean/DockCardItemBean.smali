.class public Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;
.super Ljava/lang/Object;
.source "DockCardItemBean.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private cardName:Ljava/lang/String;

.field private resName:Ljava/lang/String;

.field private type:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 97
    new-instance v0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean$1;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean$1;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 41
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->type:I

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 41
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->type:I

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->cardName:Ljava/lang/String;

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->type:I

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->resName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getCardName()Ljava/lang/String;
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->cardName:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .registers 2

    .line 49
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->type:I

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 83
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->cardName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 84
    iget p2, p0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->type:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 85
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->resName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
