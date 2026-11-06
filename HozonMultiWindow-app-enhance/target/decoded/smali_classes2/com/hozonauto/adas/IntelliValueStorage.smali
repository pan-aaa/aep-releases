.class public Lcom/hozonauto/adas/IntelliValueStorage;
.super Ljava/lang/Object;
.source "IntelliValueStorage.java"


# instance fields
.field private mAccSetSpeed:I

.field private mAccState:I

.field private mCcsSpeed:I

.field private mCcsState:I

.field private mNnpState:I

.field private mPilotState:I

.field public mPulseSpeed:F

.field private mTsrForbidSign:I

.field private mTsrLeftLight:I

.field public mTsrLimitSpeed:I

.field private mTsrLimitWarn:I

.field private mTsrRightLight:I

.field private mTsrStraightLight:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAccSetSpeed()I
    .locals 1

    .line 197
    iget v0, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mAccSetSpeed:I

    return v0
.end method

.method public getCcsSpeed()I
    .locals 1

    .line 217
    iget v0, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mCcsSpeed:I

    return v0
.end method

.method public getTsrForbidSign()I
    .locals 1

    .line 201
    iget v0, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrForbidSign:I

    return v0
.end method

.method public getTsrLeftLight()I
    .locals 1

    .line 209
    iget v0, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrLeftLight:I

    return v0
.end method

.method public getTsrRightLight()I
    .locals 1

    .line 213
    iget v0, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrRightLight:I

    return v0
.end method

.method public getTsrStraightLight()I
    .locals 1

    .line 205
    iget v0, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrStraightLight:I

    return v0
.end method

.method public isAccActive()Z
    .locals 2

    .line 189
    iget v0, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mAccState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isAccOff()Z
    .locals 1

    .line 193
    iget v0, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mAccState:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isNnpActive()Z
    .locals 2

    .line 177
    iget v0, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mNnpState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPilotActive()Z
    .locals 2

    .line 181
    iget v0, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mPilotState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isValueChange(Landroid/car/hardware/CarPropertyValue;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 51
    :cond_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v1

    const-string v2, "Intelli_Storage"

    const/4 v3, 0x1

    sparse-switch v1, :sswitch_data_0

    :goto_0
    move v0, v3

    goto/16 :goto_1

    .line 116
    :sswitch_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v1

    if-ne v1, v3, :cond_1

    .line 118
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 119
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TSR\u5de6\u8f6c\u4fe1\u53f7\u706f  ---  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrLeftLight:I

    if-eq v1, p1, :cond_2

    .line 121
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrLeftLight:I

    goto :goto_0

    .line 124
    :cond_1
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v1

    const/4 v4, 0x4

    if-ne v1, v4, :cond_2

    .line 126
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TSR\u53f3\u8f6c\u4fe1\u53f7\u706f  ---  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrRightLight:I

    if-eq v1, p1, :cond_2

    .line 129
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrRightLight:I

    goto :goto_0

    .line 72
    :sswitch_1
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 73
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mPulseSpeed:F

    cmpl-float v1, v1, p1

    if-eqz v1, :cond_2

    .line 74
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mPulseSpeed:F

    goto :goto_0

    .line 136
    :sswitch_2
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PILOT/NNP\u72b6\u6001  ---PILOT--"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mPilotState:I

    if-eq v1, p1, :cond_2

    .line 139
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mPilotState:I

    goto/16 :goto_0

    .line 145
    :sswitch_3
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 146
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PILOT/NNP\u72b6\u6001  ---NNP--"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mNnpState:I

    if-eq v1, p1, :cond_2

    .line 148
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mNnpState:I

    goto/16 :goto_0

    .line 63
    :sswitch_4
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACC\u8bbe\u5b9a\u901f\u5ea6  ---  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mAccSetSpeed:I

    if-eq v1, p1, :cond_2

    .line 66
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mAccSetSpeed:I

    goto/16 :goto_0

    .line 54
    :sswitch_5
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACC\u72b6\u6001  ---  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mAccState:I

    if-eq v1, p1, :cond_2

    .line 57
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mAccState:I

    goto/16 :goto_0

    .line 98
    :sswitch_6
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TSR\u9650\u901f\u62a5\u8b66  ---  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrLimitWarn:I

    if-eq v1, p1, :cond_2

    .line 101
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrLimitWarn:I

    goto/16 :goto_0

    .line 107
    :sswitch_7
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TSR\u76f4\u884c\u4fe1\u53f7\u706f  ---  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrStraightLight:I

    if-eq v1, p1, :cond_2

    .line 110
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrStraightLight:I

    goto/16 :goto_0

    .line 89
    :sswitch_8
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 90
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TSR\u7981\u6b62\u6807\u5fd7  ---  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrForbidSign:I

    if-eq v1, p1, :cond_2

    .line 92
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrForbidSign:I

    goto/16 :goto_0

    .line 80
    :sswitch_9
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TSR\u9650\u901f\u6807\u5fd7  ---  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrLimitSpeed:I

    if-eq v1, p1, :cond_2

    .line 83
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrLimitSpeed:I

    goto/16 :goto_0

    .line 162
    :sswitch_a
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 163
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CCS\u76ee\u6807\u8f66\u901f  ---  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mCcsSpeed:I

    if-eq v1, p1, :cond_2

    .line 165
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mCcsSpeed:I

    goto/16 :goto_0

    .line 153
    :sswitch_b
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 154
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CCS\u72b6\u6001  ---CCS--"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    iget v1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mCcsState:I

    if-eq v1, p1, :cond_2

    .line 156
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mCcsState:I

    goto/16 :goto_0

    :cond_2
    :goto_1
    return v0

    :sswitch_data_0
    .sparse-switch
        0x21400695 -> :sswitch_b
        0x21400696 -> :sswitch_a
        0x21400814 -> :sswitch_9
        0x21400815 -> :sswitch_8
        0x21400816 -> :sswitch_7
        0x21400819 -> :sswitch_6
        0x21400830 -> :sswitch_5
        0x21400836 -> :sswitch_4
        0x21400844 -> :sswitch_3
        0x214008f4 -> :sswitch_2
        0x2160064d -> :sswitch_1
        0x26400817 -> :sswitch_0
    .end sparse-switch
.end method

.method public setAccSetSpeed(I)V
    .locals 0

    .line 221
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mAccSetSpeed:I

    return-void
.end method

.method public setCcsSpeed(I)V
    .locals 0

    .line 225
    iput p1, p0, Lcom/hozonauto/adas/IntelliValueStorage;->mCcsSpeed:I

    return-void
.end method
