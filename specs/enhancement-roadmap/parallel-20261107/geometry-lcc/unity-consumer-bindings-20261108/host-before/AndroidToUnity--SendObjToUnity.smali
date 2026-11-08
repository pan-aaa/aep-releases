.method public static SendObjToUnity(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 38
    sget-object v0, Lcom/hozonauto/unitymessage/AndroidToUnity;->sendObjectToUnity:Lcom/hozonauto/unitymessage/SendObjectToUnity;

    if-eqz v0, :cond_0

    .line 40
    invoke-interface {v0, p0, p1}, Lcom/hozonauto/unitymessage/SendObjectToUnity;->SendMsgToUnity(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 44
    :cond_0
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "sendObjectToUnity is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 49
    :cond_1
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "intent or message is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
