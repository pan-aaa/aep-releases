.class public interface abstract Lics/com/runtime/utils/FieldUtil;
.super Ljava/lang/Object;
.source "FieldUtil.java"


# direct methods
.method public static getOrderedField([Ljava/lang/reflect/Field;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/reflect/Field;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation

    .line 191
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 192
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_10

    .line 193
    aget-object p0, p0, v2

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 198
    :cond_10
    array-length v1, p0

    :goto_11
    if-ge v2, v1, :cond_23

    aget-object v3, p0, v2

    .line 199
    const-class v4, Lics/com/runtime/utils/FieldOrderAnnotation;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v4

    if-eqz v4, :cond_20

    .line 200
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 204
    :cond_23
    sget-object p0, Lics/com/runtime/utils/-$$Lambda$FieldUtil$uYO-3LXJieAoD_58Ip-yPvj8a5U;->INSTANCE:Lics/com/runtime/utils/-$$Lambda$FieldUtil$uYO-3LXJieAoD_58Ip-yPvj8a5U;

    invoke-static {p0}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static synthetic lambda$getOrderedField$0(Ljava/lang/reflect/Field;)I
    .registers 2

    .line 204
    const-class v0, Lics/com/runtime/utils/FieldOrderAnnotation;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p0

    check-cast p0, Lics/com/runtime/utils/FieldOrderAnnotation;

    invoke-interface {p0}, Lics/com/runtime/utils/FieldOrderAnnotation;->order()I

    move-result p0

    return p0
.end method
