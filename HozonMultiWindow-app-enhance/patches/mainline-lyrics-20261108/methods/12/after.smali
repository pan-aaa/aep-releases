.method public getSourceName(I)Ljava/lang/String;
    .locals 1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->externalName(I)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :sources_oem_name
    return-object v0
    :sources_oem_name
    packed-switch p1, :pswitch_data_0

    const-string p1, ""

    return-object p1

    .line 123
    :pswitch_0
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_yun_ting:I

    goto :goto_0

    .line 120
    :pswitch_1
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_bili:I

    goto :goto_0

    .line 126
    :pswitch_2
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_netease:I

    goto :goto_0

    .line 114
    :pswitch_3
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_vohico:I

    goto :goto_0

    .line 117
    :pswitch_4
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_xima:I

    goto :goto_0

    .line 99
    :pswitch_5
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_qq:I

    goto :goto_0

    .line 108
    :pswitch_6
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_mini_programe:I

    goto :goto_0

    .line 111
    :pswitch_7
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_fm:I

    goto :goto_0

    .line 105
    :pswitch_8
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_usb:I

    goto :goto_0

    .line 102
    :pswitch_9
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_bt:I

    .line 133
    :goto_0
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method