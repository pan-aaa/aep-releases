.class public Lremote/SetOnClickPendingIntent;
.super Lremote/Action;
.source "SetOnClickPendingIntent.java"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lremote/SetOnClickPendingIntent;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field pendingIntent:Landroid/app/PendingIntent;

.field viewId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 69
    new-instance v0, Lremote/SetOnClickPendingIntent$2;

    invoke-direct {v0}, Lremote/SetOnClickPendingIntent$2;-><init>()V

    sput-object v0, Lremote/SetOnClickPendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Lremote/Action;-><init>()V

    .line 23
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lremote/SetOnClickPendingIntent;->viewId:I

    .line 24
    invoke-static {p1}, Landroid/app/PendingIntent;->readPendingIntentOrNullFromParcel(Landroid/os/Parcel;)Landroid/app/PendingIntent;

    move-result-object p1

    iput-object p1, p0, Lremote/SetOnClickPendingIntent;->pendingIntent:Landroid/app/PendingIntent;

    return-void
.end method


# virtual methods
.method public apply(Landroid/view/View;)V
    .locals 1

    .line 35
    iget v0, p0, Lremote/SetOnClickPendingIntent;->viewId:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 36
    iget-object v0, p0, Lremote/SetOnClickPendingIntent;->pendingIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 37
    new-instance v0, Lremote/SetOnClickPendingIntent$1;

    invoke-direct {v0, p0}, Lremote/SetOnClickPendingIntent$1;-><init>(Lremote/SetOnClickPendingIntent;)V

    .line 65
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    const/4 p2, 0x1

    .line 28
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 29
    iget p2, p0, Lremote/SetOnClickPendingIntent;->viewId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 30
    iget-object p2, p0, Lremote/SetOnClickPendingIntent;->pendingIntent:Landroid/app/PendingIntent;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/app/PendingIntent;->writeToParcel(Landroid/os/Parcel;I)V

    return-void
.end method
