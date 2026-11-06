.class public Lcom/android/car/unity/send/AndroidToUnity;
.super Ljava/lang/Object;
.source "AndroidToUnity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/car/unity/send/AndroidToUnity$AndroidToUnityListener;
    }
.end annotation


# static fields
.field public static TAG:Ljava/lang/String; = "AndroidToUnity"

.field public static androidSendObject:Lcom/android/car/unity/send/AndroidSendObject;

.field public static listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/car/unity/send/AndroidToUnity$AndroidToUnityListener;",
            ">;"
        }
    .end annotation
.end field

.field public static mAndroidToUnityInterface:Lcom/android/car/unity/send/AndroidToUnityInterface;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/car/unity/send/AndroidToUnity;->listeners:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initAndroidSendObject(Lcom/android/car/unity/send/AndroidSendObject;)V
    .locals 0

    .line 27
    sput-object p0, Lcom/android/car/unity/send/AndroidToUnity;->androidSendObject:Lcom/android/car/unity/send/AndroidSendObject;

    return-void
.end method

.method public static initAndroidToUnityInterface(Lcom/android/car/unity/send/AndroidToUnityInterface;)V
    .locals 3

    .line 20
    sget-object v0, Lcom/android/car/unity/send/AndroidToUnity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initAndroidToUnityInterface:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    sput-object p0, Lcom/android/car/unity/send/AndroidToUnity;->mAndroidToUnityInterface:Lcom/android/car/unity/send/AndroidToUnityInterface;

    .line 22
    sget-object p0, Lcom/android/car/unity/send/AndroidToUnity;->listeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/car/unity/send/AndroidToUnity$AndroidToUnityListener;

    .line 23
    invoke-interface {v0}, Lcom/android/car/unity/send/AndroidToUnity$AndroidToUnityListener;->onInitAndroidToUnityInterface()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static registerListener(Lcom/android/car/unity/send/AndroidToUnity$AndroidToUnityListener;)Z
    .locals 1

    .line 31
    sget-object v0, Lcom/android/car/unity/send/AndroidToUnity;->listeners:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 35
    :cond_0
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static unRegisterListener(Lcom/android/car/unity/send/AndroidToUnity$AndroidToUnityListener;)Z
    .locals 1

    .line 40
    sget-object v0, Lcom/android/car/unity/send/AndroidToUnity;->listeners:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 44
    :cond_0
    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
