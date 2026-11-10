.class public Lics/com/serialization/common/Stack;
.super Ljava/lang/Object;
.source "Stack.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private mElements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TE;>;"
        }
    .end annotation
.end field

.field private mSize:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Lics/com/serialization/common/Stack;->mSize:I

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lics/com/serialization/common/Stack;->mElements:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 148
    iput v0, p0, Lics/com/serialization/common/Stack;->mSize:I

    .line 149
    iget-object v0, p0, Lics/com/serialization/common/Stack;->mElements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public pop()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 63
    iget v0, p0, Lics/com/serialization/common/Stack;->mSize:I

    if-eqz v0, :cond_10

    .line 66
    iget-object v1, p0, Lics/com/serialization/common/Stack;->mElements:Ljava/util/List;

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lics/com/serialization/common/Stack;->mSize:I

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 64
    :cond_10
    new-instance v0, Ljava/util/EmptyStackException;

    invoke-direct {v0}, Ljava/util/EmptyStackException;-><init>()V

    throw v0
.end method

.method public push(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lics/com/serialization/common/Stack;->mElements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lics/com/serialization/common/Stack;->mSize:I

    if-le v0, v1, :cond_10

    .line 50
    iget-object v0, p0, Lics/com/serialization/common/Stack;->mElements:Ljava/util/List;

    invoke-interface {v0, v1, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_15

    .line 52
    :cond_10
    iget-object v0, p0, Lics/com/serialization/common/Stack;->mElements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    :goto_15
    iget p1, p0, Lics/com/serialization/common/Stack;->mSize:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lics/com/serialization/common/Stack;->mSize:I

    return-void
.end method
