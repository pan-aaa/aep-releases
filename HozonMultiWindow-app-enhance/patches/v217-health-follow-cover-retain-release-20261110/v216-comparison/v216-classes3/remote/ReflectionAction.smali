.class public Lremote/ReflectionAction;
.super Lremote/Action;
.source "ReflectionAction.java"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lremote/ReflectionAction;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field methodName:Ljava/lang/String;

.field type:I

.field value:Ljava/lang/Object;

.field value2:Ljava/lang/Object;

.field viewId:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 131
    new-instance v0, Lremote/ReflectionAction$1;

    invoke-direct {v0}, Lremote/ReflectionAction$1;-><init>()V

    sput-object v0, Lremote/ReflectionAction;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 37
    invoke-direct {p0}, Lremote/Action;-><init>()V

    .line 38
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lremote/ReflectionAction;->viewId:I

    .line 39
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lremote/ReflectionAction;->methodName:Ljava/lang/String;

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lremote/ReflectionAction;->type:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3f

    const/16 v1, 0xa

    if-eq v0, v1, :cond_36

    const/16 v1, 0xb

    if-eq v0, v1, :cond_21

    goto :goto_49

    .line 54
    :cond_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lremote/ReflectionAction;->value:Ljava/lang/Object;

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lremote/ReflectionAction;->value2:Ljava/lang/Object;

    goto :goto_49

    .line 51
    :cond_36
    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lremote/ReflectionAction;->value:Ljava/lang/Object;

    goto :goto_49

    .line 48
    :cond_3f
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lremote/ReflectionAction;->value:Ljava/lang/Object;

    :goto_49
    return-void
.end method

.method private getParameterType()Ljava/lang/Class;
    .registers 3

    .line 63
    iget v0, p0, Lremote/ReflectionAction;->type:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_15

    const/16 v1, 0xa

    if-eq v0, v1, :cond_12

    const/16 v1, 0xb

    if-eq v0, v1, :cond_f

    const/4 v0, 0x0

    return-object v0

    .line 69
    :cond_f
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    return-object v0

    .line 67
    :cond_12
    const-class v0, Ljava/lang/CharSequence;

    return-object v0

    .line 65
    :cond_15
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    return-object v0
.end method


# virtual methods
.method public apply(Landroid/view/View;)V
    .registers 12

    const-string v0, "zzy"

    const-string v1, "releftion apply"

    .line 77
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget v1, p0, Lremote/ReflectionAction;->viewId:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_15

    const-string p1, "111"

    .line 81
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 85
    :cond_15
    invoke-direct {p0}, Lremote/ReflectionAction;->getParameterType()Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_20

    const-string v1, "222"

    .line 88
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    :cond_20
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/16 v4, 0xb

    const/4 v5, 0x0

    const/4 v6, 0x1

    .line 94
    :try_start_2a
    iget v7, p0, Lremote/ReflectionAction;->type:I

    if-ne v7, v4, :cond_43

    .line 95
    iget-object v7, p0, Lremote/ReflectionAction;->methodName:Ljava/lang/String;

    new-array v8, v3, [Ljava/lang/Class;

    invoke-direct {p0}, Lremote/ReflectionAction;->getParameterType()Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v8, v5

    invoke-direct {p0}, Lremote/ReflectionAction;->getParameterType()Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v8, v6

    invoke-virtual {v1, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    goto :goto_51

    .line 97
    :cond_43
    iget-object v7, p0, Lremote/ReflectionAction;->methodName:Ljava/lang/String;

    new-array v8, v6, [Ljava/lang/Class;

    invoke-direct {p0}, Lremote/ReflectionAction;->getParameterType()Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v8, v5

    invoke-virtual {v1, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_51
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2a .. :try_end_51} :catch_53

    :goto_51
    move-object v2, v1

    goto :goto_81

    .line 103
    :catch_53
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "333,klass.getName()="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",methodName="

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lremote/ReflectionAction;->methodName:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",getParameterType()="

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lremote/ReflectionAction;->getParameterType()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    :goto_81
    :try_start_81
    iget v1, p0, Lremote/ReflectionAction;->type:I

    if-ne v1, v4, :cond_93

    new-array v1, v3, [Ljava/lang/Object;

    .line 119
    iget-object v3, p0, Lremote/ReflectionAction;->value:Ljava/lang/Object;

    aput-object v3, v1, v5

    iget-object v3, p0, Lremote/ReflectionAction;->value2:Ljava/lang/Object;

    aput-object v3, v1, v6

    invoke-virtual {v2, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a6

    :cond_93
    new-array v1, v6, [Ljava/lang/Object;

    .line 121
    iget-object v3, p0, Lremote/ReflectionAction;->value:Ljava/lang/Object;

    aput-object v3, v1, v5

    invoke-virtual {v2, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_81 .. :try_end_9c} :catch_9d

    goto :goto_a6

    :catch_9d
    move-exception p1

    const-string v1, "444"

    .line 126
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_a6
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    const-string v0, "zzy"

    const-string v1, "ReflectionAction writeToParcel"

    .line 143
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    .line 144
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 145
    iget v0, p0, Lremote/ReflectionAction;->viewId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 146
    iget-object v0, p0, Lremote/ReflectionAction;->methodName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 147
    iget v0, p0, Lremote/ReflectionAction;->type:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 153
    iget v0, p0, Lremote/ReflectionAction;->type:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_47

    const/16 v1, 0xa

    if-eq v0, v1, :cond_3f

    const/16 p2, 0xb

    if-eq v0, p2, :cond_28

    goto :goto_52

    .line 161
    :cond_28
    iget-object p2, p0, Lremote/ReflectionAction;->value:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 162
    iget-object p2, p0, Lremote/ReflectionAction;->value2:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_52

    .line 158
    :cond_3f
    iget-object v0, p0, Lremote/ReflectionAction;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0, p1, p2}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    goto :goto_52

    .line 155
    :cond_47
    iget-object p2, p0, Lremote/ReflectionAction;->value:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_52
    return-void
.end method
