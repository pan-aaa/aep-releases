.class public Lcom/android/car/unity/init/UnityLoadScene;
.super Ljava/lang/Object;
.source "UnityLoadScene.java"


# static fields
.field public static TAG:Ljava/lang/String; = "UnityLoadScene"

.field public static loadingSceneName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static LoadScene(Ljava/lang/String;)V
    .locals 3

    .line 11
    sput-object p0, Lcom/android/car/unity/init/UnityLoadScene;->loadingSceneName:Ljava/lang/String;

    .line 12
    sget-object v0, Lcom/android/car/unity/init/UnityLoadScene;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LoadScene:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
