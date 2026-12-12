"""Two reviewed tips seams on native121 hosts; imported by original prepare.py."""
def patched(name, before):
    def once(text, old, new):
        if text.count(old) != 1: raise RuntimeError("named tips seam drift: " + name)
        return text.replace(old, new)
    import re
    if name == "SystemWarnTipsReceiver":
        if re.search(r"\bv1[123]\b", before): raise RuntimeError("receiver parameter aliases require review")
        text = once(before, ".method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V\n    .locals 11",
                    ".method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V\n    .locals 12\n\n    move-object v11, p2")
        text = once(text, ':cond_1\n    const-string v0, "bitmaps"',
                    ':cond_1\n    invoke-static {p2}, Lcom/hozonauto/systemui/sr/SrNamedTips;->nativeIntent(Landroid/content/Intent;)Landroid/content/Intent;\n\n    move-result-object p2\n\n    const-string v0, "bitmaps"')
        call = "    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->setBitmaps([Landroid/graphics/Bitmap;)V"
        text = once(text, call, "    invoke-static {p1, v11}, Lcom/hozonauto/systemui/sr/SrNamedTips;->bind(Landroid/widget/ImageView;Landroid/content/Intent;)V\n\n" + call)
    elif name == "SystemWarnTipsIcon":
        text = once(before, ".method public applySkin()V\n    .locals 2",
                    ".method public applySkin()V\n    .locals 2\n\n    invoke-static {p0}, Lcom/hozonauto/systemui/sr/SrNamedTips;->apply(Landroid/widget/ImageView;)Z\n\n    move-result v0\n\n    if-eqz v0, :named_tips_oem_bitmap\n\n    return-void\n\n    :named_tips_oem_bitmap")
        if ".method protected onConfigurationChanged" in before: raise RuntimeError("unexpected configuration override")
        text += "\n.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V\n    .locals 0\n\n    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->onConfigurationChanged(Landroid/content/res/Configuration;)V\n\n    invoke-static {p0}, Lcom/hozonauto/systemui/sr/SrNamedTips;->configuration(Landroid/widget/ImageView;)V\n\n    return-void\n.end method\n"
    else: raise RuntimeError("unexpected named host " + name)
    return text, before
