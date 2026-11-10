.class public Lcom/hozonauto/bridge/bean/SkinDataBean;
.super Ljava/lang/Object;
.source "SkinDataBean.java"


# instance fields
.field private cm:Ljava/lang/String;

.field private custom:Ljava/lang/String;

.field private festival:Ljava/lang/String;

.field private selected:Ljava/lang/String;

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 14
    iput-object v0, p0, Lcom/hozonauto/bridge/bean/SkinDataBean;->type:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/hozonauto/bridge/bean/SkinDataBean;->selected:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lcom/hozonauto/bridge/bean/SkinDataBean;->festival:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/hozonauto/bridge/bean/SkinDataBean;->cm:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcom/hozonauto/bridge/bean/SkinDataBean;->custom:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCm()Ljava/lang/String;
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/hozonauto/bridge/bean/SkinDataBean;->cm:Ljava/lang/String;

    return-object v0
.end method

.method public getCustom()Ljava/lang/String;
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/hozonauto/bridge/bean/SkinDataBean;->custom:Ljava/lang/String;

    return-object v0
.end method

.method public getFestival()Ljava/lang/String;
    .registers 2

    .line 48
    iget-object v0, p0, Lcom/hozonauto/bridge/bean/SkinDataBean;->festival:Ljava/lang/String;

    return-object v0
.end method

.method public getSelected()Ljava/lang/String;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/hozonauto/bridge/bean/SkinDataBean;->selected:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    .line 32
    iget-object v0, p0, Lcom/hozonauto/bridge/bean/SkinDataBean;->type:Ljava/lang/String;

    return-object v0
.end method
