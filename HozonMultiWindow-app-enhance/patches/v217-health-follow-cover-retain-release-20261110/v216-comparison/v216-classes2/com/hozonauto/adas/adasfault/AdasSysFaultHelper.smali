.class public Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;
.super Ljava/lang/Object;
.source "AdasSysFaultHelper.java"


# instance fields
.field private mIsOverTemperature:Z

.field private mIsSensorBlocked:Z

.field private mIsSensorFault:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private addSensorFaultConfig(IIILjava/util/ArrayList;Z)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;",
            ">;Z)V"
        }
    .end annotation

    .line 97
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v0

    .line 98
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addSensorFaultConfig propertyId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " areaId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " value:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AdasSysFaultHelper"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-lez v0, :cond_83

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3a

    .line 100
    iget-boolean v2, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->mIsSensorBlocked:Z

    if-nez v2, :cond_3a

    .line 101
    iput-boolean v1, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->mIsSensorBlocked:Z

    goto :goto_43

    :cond_3a
    const/4 v2, 0x2

    if-ne v0, v2, :cond_43

    .line 102
    iget-boolean v2, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->mIsSensorFault:Z

    if-nez v2, :cond_43

    .line 103
    iput-boolean v1, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->mIsSensorFault:Z

    :cond_43
    :goto_43
    const v2, 0x26400c73

    if-ne p1, v2, :cond_50

    const/4 p1, 0x4

    if-ne p2, p1, :cond_50

    const/4 p1, 0x3

    if-ne v0, p1, :cond_50

    .line 107
    iput-boolean v1, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->mIsOverTemperature:Z

    :cond_50
    if-eqz p5, :cond_61

    .line 112
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->getMultiSensorConfigSet()Landroidx/collection/ArrayMap;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    goto :goto_6f

    .line 114
    :cond_61
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->getSensorConfigSet()Landroidx/collection/ArrayMap;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    :goto_6f
    if-nez p1, :cond_72

    return-void

    .line 119
    :cond_72
    new-instance p2, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;

    invoke-direct {p2}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;-><init>()V

    .line 120
    invoke-virtual {p2, p3}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->setPropertyId(I)V

    .line 121
    invoke-virtual {p2, v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->setValue(I)V

    .line 122
    invoke-virtual {p2, p1}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->setPosition([I)V

    .line 123
    invoke-virtual {p4, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_83
    return-void
.end method

.method private isAPAHPANormal(Ljava/lang/Integer;I)Z
    .registers 7

    .line 189
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x1

    const v3, 0x21400c1d

    if-ne v0, v3, :cond_16

    if-eq p2, v2, :cond_16

    const/4 v0, 0x2

    if-eq p2, v0, :cond_16

    const/4 v0, 0x3

    if-eq p2, v0, :cond_16

    if-eq p2, v1, :cond_16

    return v2

    .line 192
    :cond_16
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const v0, 0x21400c39

    if-ne p1, v0, :cond_2d

    const/4 p1, 0x4

    if-eq p2, p1, :cond_2d

    if-eq p2, v1, :cond_2d

    const/16 p1, 0x8

    if-eq p2, p1, :cond_2d

    const/16 p1, 0x9

    if-eq p2, p1, :cond_2d

    return v2

    :cond_2d
    const/4 p1, 0x0

    return p1
.end method

.method private isLDPLDWIHBCNormal(Ljava/lang/Integer;I)Z
    .registers 7

    .line 206
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    const v2, 0x214008b2

    if-eq v0, v2, :cond_13

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const v2, 0x21400804

    if-ne v0, v2, :cond_17

    :cond_13
    const/4 v0, 0x3

    if-eq p2, v0, :cond_17

    return v1

    .line 211
    :cond_17
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const v2, 0x2140082a

    const/4 v3, 0x4

    if-ne v0, v2, :cond_24

    if-eq p2, v3, :cond_24

    return v1

    .line 216
    :cond_24
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const v0, 0x214009bc

    if-ne p1, v0, :cond_30

    if-eq p2, v3, :cond_30

    return v1

    :cond_30
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public exitsPASensorFault()Z
    .registers 7

    .line 246
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->getPASensorFaultConfigSet()[I

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 247
    :goto_6
    array-length v3, v0

    if-ge v2, v3, :cond_3a

    .line 248
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v3

    aget v4, v0, v2

    invoke-virtual {v3, v4, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v3

    .line 249
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "exitsPASensorFault propertyId:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v5, v0, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " value:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "AdasSysFaultHelper"

    invoke-static {v5, v4}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x1

    if-ne v3, v4, :cond_37

    return v4

    :cond_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_3a
    return v1
.end method

.method public fetchAdasFaultList()Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;",
            ">;"
        }
    .end annotation

    .line 145
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->getAdasFaultConfigSet()Ljava/util/LinkedHashMap;

    move-result-object v0

    .line 146
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 147
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_89

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 148
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v4

    .line 149
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "fetchAdasFaultList propertyId:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " value:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "AdasSysFaultHelper"

    invoke-static {v6, v5}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const v6, 0x21400c1d

    if-eq v5, v6, :cond_5f

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const v6, 0x21400c39

    if-ne v5, v6, :cond_5b

    goto :goto_5f

    :cond_5b
    const/4 v5, 0x2

    if-ge v4, v5, :cond_66

    goto :goto_11

    .line 151
    :cond_5f
    :goto_5f
    invoke-direct {p0, v3, v4}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isAPAHPANormal(Ljava/lang/Integer;I)Z

    move-result v5

    if-eqz v5, :cond_66

    goto :goto_11

    .line 157
    :cond_66
    invoke-direct {p0, v3, v4}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isLDPLDWIHBCNormal(Ljava/lang/Integer;I)Z

    move-result v5

    if-eqz v5, :cond_6d

    goto :goto_11

    .line 159
    :cond_6d
    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 160
    new-instance v6, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;

    invoke-direct {v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;-><init>()V

    .line 161
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v6, v3}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->setPropertyId(I)V

    .line 162
    invoke-virtual {v6, v4}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->setValue(I)V

    .line 163
    invoke-virtual {v6, v5}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->setTitle(Ljava/lang/String;)V

    .line 164
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_89
    return-object v1
.end method

.method public fetchSensorFaultList()Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;",
            ">;"
        }
    .end annotation

    .line 50
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->getSensorConfigSet()Landroidx/collection/ArrayMap;

    move-result-object v0

    .line 51
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 52
    invoke-virtual {v0}, Landroidx/collection/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 53
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    packed-switch v2, :pswitch_data_e4

    goto :goto_11

    :pswitch_25
    const v2, 0x26400c77

    const/4 v3, 0x1

    const/16 v4, 0xd

    const/4 v6, 0x1

    move-object v1, p0

    move-object v5, v7

    .line 79
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    const/4 v3, 0x4

    const/16 v4, 0xe

    .line 80
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    const/high16 v3, 0x10000000

    const/16 v4, 0xf

    .line 81
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    const/high16 v3, 0x20000000

    const/16 v4, 0x10

    .line 82
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    goto :goto_11

    .line 71
    :pswitch_46
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v2

    if-eqz v2, :cond_5c

    .line 72
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x4

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v5, v7

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    goto :goto_11

    :cond_5c
    const v2, 0x26400c76

    const/4 v3, 0x1

    const/16 v4, 0xb

    const/4 v6, 0x1

    move-object v1, p0

    move-object v5, v7

    .line 74
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    const/4 v3, 0x4

    const/16 v4, 0xc

    .line 75
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    goto :goto_11

    :pswitch_6f
    const v2, 0x26400c75

    const/4 v3, 0x1

    const/4 v4, 0x7

    const/4 v6, 0x1

    move-object v1, p0

    move-object v5, v7

    .line 65
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    const/4 v3, 0x4

    const/16 v4, 0x8

    .line 66
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    const/16 v3, 0x10

    const/16 v4, 0x9

    .line 67
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    const/16 v3, 0x40

    const/16 v4, 0xa

    .line 68
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    goto :goto_11

    .line 88
    :pswitch_8f
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/high16 v3, 0x20000000

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v5, v7

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    goto/16 :goto_11

    :pswitch_a1
    const v2, 0x26400c73

    const/4 v3, 0x1

    const/4 v4, 0x5

    const/4 v6, 0x1

    move-object v1, p0

    move-object v5, v7

    .line 61
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    const/4 v3, 0x4

    const/4 v4, 0x6

    .line 62
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    goto/16 :goto_11

    :pswitch_b3
    const v2, 0x26400c72

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v6, 0x1

    move-object v1, p0

    move-object v5, v7

    .line 55
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    const/4 v3, 0x4

    const/4 v4, 0x2

    .line 56
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    const/16 v3, 0x10

    const/4 v4, 0x3

    .line 57
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    const/16 v3, 0x40

    const/4 v4, 0x4

    .line 58
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    goto/16 :goto_11

    .line 85
    :pswitch_d1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/high16 v3, 0x10000000

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v5, v7

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->addSensorFaultConfig(IIILjava/util/ArrayList;Z)V

    goto/16 :goto_11

    :cond_e3
    return-object v7

    :pswitch_data_e4
    .packed-switch 0x26400c71
        :pswitch_d1
        :pswitch_b3
        :pswitch_a1
        :pswitch_8f
        :pswitch_6f
        :pswitch_46
        :pswitch_25
    .end packed-switch
.end method

.method public getDialogContent(Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 227
    sget v1, Lcom/hozonauto/adas/R$string;->adas_fault_disable:I

    invoke-static {v1}, Lcom/hozonauto/commonbase/utils/ResUtil;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_2e

    .line 230
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;

    .line 231
    invoke-virtual {v3}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v1, -0x1

    if-ge v2, v3, :cond_2b

    const-string v3, "/"

    .line 233
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 236
    :cond_2e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDialogType(Ljava/util/List;Ljava/util/List;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;",
            ">;",
            "Ljava/util/List<",
            "Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;",
            ">;)I"
        }
    .end annotation

    if-eqz p1, :cond_a

    .line 129
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    if-eqz p2, :cond_14

    .line 132
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_14

    const/4 p1, 0x2

    return p1

    :cond_14
    const/4 p1, 0x0

    return p1
.end method

.method public isOverTemperature()Z
    .registers 2

    .line 278
    iget-boolean v0, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->mIsOverTemperature:Z

    return v0
.end method

.method public isSensorBlocked()Z
    .registers 2

    .line 270
    iget-boolean v0, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->mIsSensorBlocked:Z

    return v0
.end method

.method public isSensorFault()Z
    .registers 2

    .line 274
    iget-boolean v0, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->mIsSensorFault:Z

    return v0
.end method

.method public resetType()V
    .registers 2

    const/4 v0, 0x0

    .line 260
    iput-boolean v0, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->mIsSensorBlocked:Z

    .line 261
    iput-boolean v0, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->mIsSensorFault:Z

    .line 262
    iput-boolean v0, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->mIsOverTemperature:Z

    return-void
.end method
