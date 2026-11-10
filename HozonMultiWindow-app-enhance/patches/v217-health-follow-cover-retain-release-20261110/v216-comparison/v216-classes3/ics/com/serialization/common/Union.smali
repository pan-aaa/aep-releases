.class public Lics/com/serialization/common/Union;
.super Ljava/lang/Object;
.source "Union.java"


# instance fields
.field private index:I

.field private value:Ljava/lang/Object;


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 2

    .line 103
    invoke-static {p0, p1}, Lics/com/runtime/utils/ObjectUtil;->isEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getIndex()I
    .registers 2

    .line 64
    iget v0, p0, Lics/com/serialization/common/Union;->index:I

    return v0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 2

    .line 60
    iget-object v0, p0, Lics/com/serialization/common/Union;->value:Ljava/lang/Object;

    return-object v0
.end method
