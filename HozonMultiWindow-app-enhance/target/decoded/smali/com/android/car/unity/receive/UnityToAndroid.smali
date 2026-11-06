.class public Lcom/android/car/unity/receive/UnityToAndroid;
.super Ljava/lang/Object;
.source "UnityToAndroid.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/car/unity/receive/UnityToAndroid$UnityToAndroidListener;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "UnityToAndroid"

.field public static listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/car/unity/receive/UnityToAndroid$UnityToAndroidListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/car/unity/receive/UnityToAndroid;->listeners:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static receive(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "receive:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UnityToAndroid"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 20
    sget-object v0, Lcom/android/car/unity/receive/UnityToAndroid;->listeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/car/unity/receive/UnityToAndroid$UnityToAndroidListener;

    .line 21
    invoke-interface {v1, p0}, Lcom/android/car/unity/receive/UnityToAndroid$UnityToAndroidListener;->onReceive(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static registerListener(Lcom/android/car/unity/receive/UnityToAndroid$UnityToAndroidListener;)Z
    .locals 1

    .line 27
    sget-object v0, Lcom/android/car/unity/receive/UnityToAndroid;->listeners:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 31
    :cond_0
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static unRegisterListener(Lcom/android/car/unity/receive/UnityToAndroid$UnityToAndroidListener;)Z
    .locals 1

    .line 36
    sget-object v0, Lcom/android/car/unity/receive/UnityToAndroid;->listeners:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 40
    :cond_0
    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
