.class Lcom/hozon/utils/SearchableInfo$ActionKeyInfo$1;
.super Ljava/lang/Object;
.source "SearchableInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 485
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "source"
        }
    .end annotation

    .line 488
    new-instance v0, Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;

    invoke-direct {v0, p1}, Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "source"
        }
    .end annotation

    .line 485
    invoke-virtual {p0, p1}, Lcom/hozon/utils/SearchableInfo$ActionKeyInfo$1;->createFromParcel(Landroid/os/Parcel;)Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 493
    new-array p1, p1, [Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "size"
        }
    .end annotation

    .line 485
    invoke-virtual {p0, p1}, Lcom/hozon/utils/SearchableInfo$ActionKeyInfo$1;->newArray(I)[Lcom/hozon/utils/SearchableInfo$ActionKeyInfo;

    move-result-object p1

    return-object p1
.end method
