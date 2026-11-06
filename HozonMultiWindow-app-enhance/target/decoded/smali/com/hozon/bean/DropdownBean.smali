.class public Lcom/hozon/bean/DropdownBean;
.super Ljava/lang/Object;
.source "DropdownBean.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/hozon/bean/DropdownBean;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private contentDescription:Ljava/lang/String;

.field private itemIcon:I

.field private itemText:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 84
    new-instance v0, Lcom/hozon/bean/DropdownBean$1;

    invoke-direct {v0}, Lcom/hozon/bean/DropdownBean$1;-><init>()V

    sput-object v0, Lcom/hozon/bean/DropdownBean;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/bean/DropdownBean;->itemText:Ljava/lang/String;

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/hozon/bean/DropdownBean;->itemIcon:I

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/bean/DropdownBean;->contentDescription:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "itemText",
            "itemIcon"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/hozon/bean/DropdownBean;->itemText:Ljava/lang/String;

    .line 27
    iput p2, p0, Lcom/hozon/bean/DropdownBean;->itemIcon:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "itemText",
            "itemIcon",
            "contentDescription"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/hozon/bean/DropdownBean;->itemText:Ljava/lang/String;

    .line 32
    iput p2, p0, Lcom/hozon/bean/DropdownBean;->itemIcon:I

    .line 33
    iput-object p3, p0, Lcom/hozon/bean/DropdownBean;->contentDescription:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getContentDescription()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/hozon/bean/DropdownBean;->contentDescription:Ljava/lang/String;

    return-object v0
.end method

.method public getItemIcon()I
    .locals 1

    .line 53
    iget v0, p0, Lcom/hozon/bean/DropdownBean;->itemIcon:I

    return v0
.end method

.method public getItemText()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/hozon/bean/DropdownBean;->itemText:Ljava/lang/String;

    return-object v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "source"
        }
    .end annotation

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/bean/DropdownBean;->itemText:Ljava/lang/String;

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/hozon/bean/DropdownBean;->itemIcon:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/bean/DropdownBean;->contentDescription:Ljava/lang/String;

    return-void
.end method

.method public setContentDescription(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentDescription"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lcom/hozon/bean/DropdownBean;->contentDescription:Ljava/lang/String;

    return-void
.end method

.method public setItemIcon(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemIcon"
        }
    .end annotation

    .line 57
    iput p1, p0, Lcom/hozon/bean/DropdownBean;->itemIcon:I

    return-void
.end method

.method public setItemText(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemText"
        }
    .end annotation

    .line 49
    iput-object p1, p0, Lcom/hozon/bean/DropdownBean;->itemText:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dest",
            "flags"
        }
    .end annotation

    .line 67
    iget-object p2, p0, Lcom/hozon/bean/DropdownBean;->itemText:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 68
    iget p2, p0, Lcom/hozon/bean/DropdownBean;->itemIcon:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 69
    iget-object p2, p0, Lcom/hozon/bean/DropdownBean;->contentDescription:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
