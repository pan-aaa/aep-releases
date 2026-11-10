.class public Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;
.super Ljava/lang/Object;
.source "ReCommendBgBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/http/ReCommendBgBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BgBean"
.end annotation


# instance fields
.field private day_control_big:Ljava/lang/String;

.field private day_control_small:Ljava/lang/String;

.field private day_life_big:Ljava/lang/String;

.field private day_life_small:Ljava/lang/String;

.field private night_control_big:Ljava/lang/String;

.field private night_control_small:Ljava/lang/String;

.field private night_life_big:Ljava/lang/String;

.field private night_life_small:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDay_control_big()Ljava/lang/String;
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_control_big:Ljava/lang/String;

    return-object v0
.end method

.method public getDay_control_small()Ljava/lang/String;
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_control_small:Ljava/lang/String;

    return-object v0
.end method

.method public getDay_life_big()Ljava/lang/String;
    .registers 2

    .line 67
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_life_big:Ljava/lang/String;

    return-object v0
.end method

.method public getDay_life_small()Ljava/lang/String;
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_life_small:Ljava/lang/String;

    return-object v0
.end method

.method public getNight_control_big()Ljava/lang/String;
    .registers 2

    .line 83
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_control_big:Ljava/lang/String;

    return-object v0
.end method

.method public getNight_control_small()Ljava/lang/String;
    .registers 2

    .line 91
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_control_small:Ljava/lang/String;

    return-object v0
.end method

.method public getNight_life_big()Ljava/lang/String;
    .registers 2

    .line 99
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_life_big:Ljava/lang/String;

    return-object v0
.end method

.method public getNight_life_small()Ljava/lang/String;
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_life_small:Ljava/lang/String;

    return-object v0
.end method

.method public setDay_control_big(Ljava/lang/String;)V
    .registers 2

    .line 55
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_control_big:Ljava/lang/String;

    return-void
.end method

.method public setDay_control_small(Ljava/lang/String;)V
    .registers 2

    .line 63
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_control_small:Ljava/lang/String;

    return-void
.end method

.method public setDay_life_big(Ljava/lang/String;)V
    .registers 2

    .line 71
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_life_big:Ljava/lang/String;

    return-void
.end method

.method public setDay_life_small(Ljava/lang/String;)V
    .registers 2

    .line 79
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_life_small:Ljava/lang/String;

    return-void
.end method

.method public setNight_control_big(Ljava/lang/String;)V
    .registers 2

    .line 87
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_control_big:Ljava/lang/String;

    return-void
.end method

.method public setNight_control_small(Ljava/lang/String;)V
    .registers 2

    .line 95
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_control_small:Ljava/lang/String;

    return-void
.end method

.method public setNight_life_big(Ljava/lang/String;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_life_big:Ljava/lang/String;

    return-void
.end method

.method public setNight_life_small(Ljava/lang/String;)V
    .registers 2

    .line 111
    iput-object p1, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_life_small:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BgBean{day_control_big=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_control_big:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", day_control_small=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_control_small:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", day_life_big=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_life_big:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", day_life_small=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->day_life_small:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", night_control_big=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_control_big:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", night_control_small=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_control_small:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", night_life_big=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_life_big:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", night_life_small=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/commonbase/http/ReCommendBgBean$BgBean;->night_life_small:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
