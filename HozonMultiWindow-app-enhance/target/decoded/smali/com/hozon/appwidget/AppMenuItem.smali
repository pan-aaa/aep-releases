.class public Lcom/hozon/appwidget/AppMenuItem;
.super Ljava/lang/Object;
.source "AppMenuItem.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/hozon/appwidget/AppMenuItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private enable:Z

.field private icon:I

.field private title:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 86
    new-instance v0, Lcom/hozon/appwidget/AppMenuItem$1;

    invoke-direct {v0}, Lcom/hozon/appwidget/AppMenuItem$1;-><init>()V

    sput-object v0, Lcom/hozon/appwidget/AppMenuItem;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    const/4 v1, 0x1

    .line 10
    iput-boolean v1, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/hozon/appwidget/AppMenuItem;->title:Ljava/lang/String;

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-eqz p1, :cond_0

    move v0, v1

    :cond_0
    iput-boolean v0, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    const/4 v0, 0x1

    .line 10
    iput-boolean v0, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    .line 13
    iput-object p1, p0, Lcom/hozon/appwidget/AppMenuItem;->title:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "title",
            "icon"
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    const/4 v0, 0x1

    .line 10
    iput-boolean v0, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    .line 17
    iput-object p1, p0, Lcom/hozon/appwidget/AppMenuItem;->title:Ljava/lang/String;

    .line 18
    iput p2, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "title",
            "icon",
            "enable"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    const/4 v0, 0x1

    .line 10
    iput-boolean v0, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    .line 27
    iput-object p1, p0, Lcom/hozon/appwidget/AppMenuItem;->title:Ljava/lang/String;

    .line 28
    iput-boolean p3, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    .line 29
    iput p2, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "title",
            "enable"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    const/4 v0, 0x1

    .line 10
    iput-boolean v0, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    .line 22
    iput-object p1, p0, Lcom/hozon/appwidget/AppMenuItem;->title:Ljava/lang/String;

    .line 23
    iput-boolean p2, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getIcon()I
    .locals 1

    .line 55
    iget v0, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/hozon/appwidget/AppMenuItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public isEnable()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    return v0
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

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/appwidget/AppMenuItem;->title:Ljava/lang/String;

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    return-void
.end method

.method public setEnable(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 47
    iput-boolean p1, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    return-void
.end method

.method public setIcon(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "icon"
        }
    .end annotation

    .line 59
    iput p1, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 43
    iput-object p1, p0, Lcom/hozon/appwidget/AppMenuItem;->title:Ljava/lang/String;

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

    .line 69
    iget-object p2, p0, Lcom/hozon/appwidget/AppMenuItem;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 70
    iget p2, p0, Lcom/hozon/appwidget/AppMenuItem;->icon:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 71
    iget-boolean p2, p0, Lcom/hozon/appwidget/AppMenuItem;->enable:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method
