.method public run()V
    .locals 3

    .line 123
    iget-object v0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;->val$source:Ljava/lang/String;

    iget-object v1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;->val$data:Ljava/lang/Object;

    # turn_diag_begin
    const/16 v2, 0x1f
    invoke-static {v2, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->bridge(ILjava/lang/String;Ljava/lang/Object;)V
    # turn_diag_end
    invoke-static {v0, v1}, Lcom/hozonauto/unitymessage/AndroidToUnity;->SendObjToUnity(Ljava/lang/String;Ljava/lang/Object;)V
    # turn_diag_begin
    const/16 v2, 0x20
    invoke-static {v2, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->bridge(ILjava/lang/String;Ljava/lang/Object;)V
    # turn_diag_end

    return-void
.end method
