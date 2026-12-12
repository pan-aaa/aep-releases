"""Independent ADAS producer hooks: no desktop dependency or vehicle writes."""
def once(text, old, new):
    if text.count(old) != 1: raise RuntimeError('independent seam is not unique: ' + old[:100])
    return text.replace(old, new, 1)

def independent_patch(name, text):
    producer = 'Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;'
    if name == 'VehicleConnection':
        seam = '    invoke-static {v3, v5}, Lcom/hozonauto/systemui/statusbar/policy/VehicleControllerImpl;->access$8702(Lcom/hozonauto/systemui/statusbar/policy/VehicleControllerImpl;Landroid/car/hardware/property/CarPropertyManager;)Landroid/car/hardware/property/CarPropertyManager;'
        text = once(text,seam,seam+'\n\n    invoke-static {v1, v5}, '+producer+'->onCarConnected(Ljava/lang/Object;Landroid/car/hardware/property/CarPropertyManager;)V')
        seam = '.method public onServiceDisconnected(Landroid/content/ComponentName;)V\n    .locals 1'
        text = once(text,seam,seam+'\n\n    invoke-static {p0}, '+producer+'->onCarDisconnected(Ljava/lang/Object;)V')
    elif name == 'SystemUILibControllerImpl':
        seam = '    iput-object p1, p0, Lcom/hozonauto/systemui/statusbar/policy/SystemUILibControllerImpl;->mContext:Landroid/content/Context;'
        text = once(text,seam,seam+'\n\n    invoke-static {p0}, '+producer+'->onControllerReady(Lcom/hozonauto/systemui/statusbar/policy/SystemUILibControllerImpl;)V')
    elif name == 'StatusBarWindowView':
        seam = '    invoke-direct/range {v1 .. v6}, Lc/g/d/x0/s/v1;-><init>(Lcom/hozonauto/systemui/statusbar/car/StatusBarWindowView;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Boolean;)V'
        text = once(text,seam,seam+'\n\n    invoke-static {p0, p1, v7}, '+producer+'->guard(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/Runnable;)Ljava/lang/Runnable;\n\n    move-result-object v7')
    elif name == 'AdasCallback':
        seam = '    invoke-static {v0, v1, v2, v3, v4}, Lcom/hozonauto/systemui/sr/SrStatusBarViews;->applyExtendedSnapshot(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Boolean;)Z'
        text = once(text,seam,'    invoke-static {v0, v1}, '+producer+'->allowRender(Landroid/view/ViewGroup;Ljava/lang/String;)Z\n\n    move-result v5\n\n    if-nez v5, :sr_independent_render_allowed\n\n    return-void\n\n    :sr_independent_render_allowed\n\n'+seam)
    return text
