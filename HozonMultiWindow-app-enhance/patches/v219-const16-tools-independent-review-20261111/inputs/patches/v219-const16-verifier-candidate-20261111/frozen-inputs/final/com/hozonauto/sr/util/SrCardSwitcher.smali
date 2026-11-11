.class public Lcom/hozonauto/sr/util/SrCardSwitcher;
.super Ljava/lang/Object;
.source "SrCardSwitcher.java"


# direct methods
.method public static closeFaultCard(Landroid/car/hardware/CarPropertyValue;Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;)V
    .registers 12

    if-nez p0, :cond_3

    return-void

    .line 38
    :cond_3
    move-object v9, p0

    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    .line 39
    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 40
    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p0

    const/4 v2, 0x5

    const/4 v3, 0x3

    const/4 v4, 0x4

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    sparse-switch v0, :sswitch_data_d2

    packed-switch v0, :pswitch_data_fc

    packed-switch v0, :pswitch_data_118

    move v2, v6

    goto/16 :goto_8c

    :pswitch_28
    if-ne v1, v7, :cond_89

    goto/16 :goto_8a

    :pswitch_2c
    if-eq v1, v7, :cond_33

    if-ne v1, v5, :cond_31

    goto :goto_33

    :cond_31
    move v2, v6

    goto :goto_34

    :cond_33
    :goto_33
    move v2, v7

    :goto_34
    if-eq v1, v3, :cond_38

    if-ne v1, v4, :cond_39

    :cond_38
    move v6, v7

    :cond_39
    move v8, v6

    move v6, v2

    move v2, v8

    goto/16 :goto_8c

    :sswitch_3e
    if-ne p0, v7, :cond_42

    if-eq v1, v7, :cond_8a

    :cond_42
    if-ne p0, v4, :cond_89

    if-ne v1, v7, :cond_89

    goto :goto_8a

    :sswitch_47
    if-ne p0, v7, :cond_4b

    if-eq v1, v5, :cond_8a

    :cond_4b
    if-ne p0, v4, :cond_89

    if-ne v1, v5, :cond_89

    goto :goto_8a

    :sswitch_50
    const/16 v2, 0x10

    if-ne p0, v2, :cond_56

    if-eq v1, v5, :cond_8a

    :cond_56
    const/16 v2, 0x40

    if-ne p0, v2, :cond_89

    if-ne v1, v5, :cond_89

    goto :goto_8a

    :sswitch_5d
    if-eq v1, v5, :cond_8a

    if-ne v1, v3, :cond_89

    goto :goto_8a

    :sswitch_62
    if-eq v1, v7, :cond_8a

    if-ne v1, v5, :cond_89

    goto :goto_8a

    :sswitch_67
    if-eq v1, v5, :cond_8a

    if-eq v1, v3, :cond_8a

    if-eq v1, v4, :cond_8a

    const/4 v2, 0x7

    if-ne v1, v2, :cond_89

    goto :goto_8a

    :sswitch_71
    if-eq v1, v5, :cond_8a

    if-eq v1, v3, :cond_8a

    if-eq v1, v4, :cond_8a

    if-ne v1, v2, :cond_89

    goto :goto_8a

    :sswitch_7a
    if-ne v1, v2, :cond_89

    goto :goto_8a

    :sswitch_7d
    if-ne v1, v5, :cond_89

    goto :goto_8a

    :sswitch_80
    if-eq v1, v7, :cond_8a

    if-eq v1, v5, :cond_8a

    if-eq v1, v3, :cond_8a

    if-ne v1, v4, :cond_89

    goto :goto_8a

    :cond_89
    move v7, v6

    :cond_8a
    :goto_8a
    move v2, v6

    move v6, v7

    :goto_8c
    invoke-static {v9, v6, v2, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->decision(Landroid/car/hardware/CarPropertyValue;ZZLjava/lang/Object;)V

    if-nez v6, :cond_93

    if-eqz v2, :cond_d0

    :cond_93
    if-eqz p1, :cond_a2

    .line 96
    const/16 v8, 0x10

    invoke-static {v9, v8, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V

    invoke-interface {p1, v2}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;->onSrCardSwitch(Z)V

    const/16 v8, 0x11

    invoke-static {v9, v8, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V

    .line 98
    :cond_a2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "closeFaultCard:propertyId="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " areaId="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " value="

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " isOnPDCStatus="

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SrCardSwitcher"

    invoke-static {p1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d0
    return-void

    nop

    :sswitch_data_d2
    .sparse-switch
        0x21400803 -> :sswitch_80
        0x21400823 -> :sswitch_7d
        0x2140082d -> :sswitch_7a
        0x21400830 -> :sswitch_71
        0x21400844 -> :sswitch_67
        0x2140087e -> :sswitch_62
        0x214008f4 -> :sswitch_5d
        0x2340080c -> :sswitch_50
        0x26400810 -> :sswitch_47
        0x26400826 -> :sswitch_3e
    .end sparse-switch

    :pswitch_data_fc
    .packed-switch 0x2140086f
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
    .end packed-switch

    :pswitch_data_118
    .packed-switch 0x21401803
        :pswitch_28
        :pswitch_28
    .end packed-switch
.end method

.method public static getPropertyIdMap()Ljava/util/HashMap;
    .registers 3

    .line 103
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const v1, 0x2140087e

    .line 104
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21401803

    .line 105
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21401804

    .line 106
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x26400810

    .line 107
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x2340080c

    .line 108
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x26400826

    .line 109
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400830

    .line 110
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x214008f4

    .line 111
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400844

    .line 112
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x2140082d

    .line 113
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400823

    .line 114
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400803

    .line 115
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400871

    .line 116
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x2140086f

    .line 117
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400875

    .line 118
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400876

    .line 119
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400873

    .line 120
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400872

    .line 121
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400878

    .line 122
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400879

    .line 123
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400877

    .line 124
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400870

    .line 125
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x2140087a

    .line 126
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x21400874

    .line 127
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
