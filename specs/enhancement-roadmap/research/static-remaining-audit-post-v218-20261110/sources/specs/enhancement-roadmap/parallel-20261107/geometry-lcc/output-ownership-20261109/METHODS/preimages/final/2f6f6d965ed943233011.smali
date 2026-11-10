.method public static SendObjToUnity(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    if-eqz p0, :cond_14

    if-eqz p1, :cond_14

    .line 38
    sget-object v0, Lcom/hozonauto/unitymessage/AndroidToUnity;->sendObjectToUnity:Lcom/hozonauto/unitymessage/SendObjectToUnity;

    if-eqz v0, :cond_c

    .line 40
    invoke-interface {v0, p0, p1}, Lcom/hozonauto/unitymessage/SendObjectToUnity;->SendMsgToUnity(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1b

    .line 44
    :cond_c
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "sendObjectToUnity is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1b

    .line 49
    :cond_14
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "intent or message is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1b
    return-void
.end method
