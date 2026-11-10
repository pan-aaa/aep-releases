.class public Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;
.super Ljava/lang/Object;
.source "AdasSysFaultInfo.java"


# instance fields
.field private position:[I

.field private propertyId:I

.field private title:Ljava/lang/String;

.field private value:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPosition()[I
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->position:[I

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()I
    .registers 2

    .line 29
    iget v0, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->value:I

    return v0
.end method

.method public setPosition([I)V
    .registers 2

    .line 41
    iput-object p1, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->position:[I

    return-void
.end method

.method public setPropertyId(I)V
    .registers 2

    .line 25
    iput p1, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->propertyId:I

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->title:Ljava/lang/String;

    return-void
.end method

.method public setValue(I)V
    .registers 2

    .line 33
    iput p1, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->value:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AdasSysFaultInfo{propertyId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->propertyId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->value:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", position="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->position:[I

    .line 57
    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", title=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
