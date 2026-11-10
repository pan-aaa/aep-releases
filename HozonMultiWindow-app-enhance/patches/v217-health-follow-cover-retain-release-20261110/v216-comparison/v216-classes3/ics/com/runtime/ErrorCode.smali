.class public Lics/com/runtime/ErrorCode;
.super Ljava/lang/Object;
.source "ErrorCode.java"


# static fields
.field public static final DOMAIN_VALUE_TYPE:I = 0x8

.field public static final ERROR_CODE_TYPE:I = 0x4

.field public static final STRUCT_LENGTH_BYTES:I = 0xc

.field public static final STRUCT_LENGTH_TYPE:I = 0x2

.field public static final SUPPORT_DATA_TYPE:I = 0x0

.field public static final UNION_LENGTH_BYTES:I = 0xe

.field public static final UNION_LENGTH_TYPE:I = 0x4

.field public static final UNION_TYPE_TYPE:I = 0x1


# instance fields
.field public code:Ljava/lang/Object;

.field public id:Ljava/lang/Long;

.field public message:Ljava/lang/String;

.field public supportData:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V
    .registers 4

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    .line 67
    iput-object p3, p0, Lics/com/runtime/ErrorCode;->message:Ljava/lang/String;

    .line 68
    iput-object p2, p0, Lics/com/runtime/ErrorCode;->id:Ljava/lang/Long;

    const/4 p1, 0x0

    .line 69
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lics/com/runtime/ErrorCode;->supportData:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 5

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p1, p0, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    .line 74
    iput-object p3, p0, Lics/com/runtime/ErrorCode;->message:Ljava/lang/String;

    .line 75
    iput-object p4, p0, Lics/com/runtime/ErrorCode;->supportData:Ljava/lang/Integer;

    .line 76
    iput-object p2, p0, Lics/com/runtime/ErrorCode;->id:Ljava/lang/Long;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 52
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lics/com/runtime/ErrorCode;->supportData:Ljava/lang/Integer;

    .line 53
    iput-object p1, p0, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    .line 54
    iput-object p2, p0, Lics/com/runtime/ErrorCode;->message:Ljava/lang/String;

    const-wide/16 p1, 0x0

    .line 55
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lics/com/runtime/ErrorCode;->id:Ljava/lang/Long;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 4

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    .line 60
    iput-object p2, p0, Lics/com/runtime/ErrorCode;->message:Ljava/lang/String;

    .line 61
    iput-object p3, p0, Lics/com/runtime/ErrorCode;->supportData:Ljava/lang/Integer;

    const-wide/16 p1, 0x0

    .line 62
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lics/com/runtime/ErrorCode;->id:Ljava/lang/Long;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 133
    :cond_4
    instance-of v1, p1, Lics/com/runtime/ErrorCode;

    if-nez v1, :cond_9

    return v0

    :cond_9
    const/4 v1, 0x1

    if-ne p1, p0, :cond_d

    return v1

    .line 141
    :cond_d
    check-cast p1, Lics/com/runtime/ErrorCode;

    .line 142
    iget-object v2, p0, Lics/com/runtime/ErrorCode;->message:Ljava/lang/String;

    iget-object v3, p1, Lics/com/runtime/ErrorCode;->message:Ljava/lang/String;

    invoke-static {v2, v3}, Lics/com/runtime/utils/StringUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1a

    return v0

    .line 145
    :cond_1a
    iget-object v2, p0, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    iget-object v3, p1, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    invoke-static {v2, v3}, Lics/com/runtime/utils/ObjectUtil;->isEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    return v0

    .line 149
    :cond_25
    iget-object v2, p0, Lics/com/runtime/ErrorCode;->id:Ljava/lang/Long;

    iget-object v3, p1, Lics/com/runtime/ErrorCode;->id:Ljava/lang/Long;

    invoke-virtual {v2, v3}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a

    iget-object v2, p0, Lics/com/runtime/ErrorCode;->supportData:Ljava/lang/Integer;

    iget-object p1, p1, Lics/com/runtime/ErrorCode;->supportData:Ljava/lang/Integer;

    .line 150
    invoke-virtual {v2, p1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3a

    move v0, v1

    :cond_3a
    return v0
.end method

.method public varargs getAllMessage([Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_5

    new-array p1, v0, [Ljava/lang/Object;

    .line 116
    :cond_5
    :goto_5
    array-length v1, p1

    if-ge v0, v1, :cond_1c

    .line 117
    aget-object v1, p1, v0

    if-nez v1, :cond_11

    const-string v1, "null"

    .line 118
    aput-object v1, p1, v0

    goto :goto_19

    .line 120
    :cond_11
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    :goto_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 124
    :cond_1c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lics/com/runtime/ErrorCode;->message:Ljava/lang/String;

    invoke-static {v1, p1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getCode()Ljava/lang/Object;
    .registers 2

    .line 80
    iget-object v0, p0, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    return-object v0
.end method

.method public getId()Ljava/lang/Long;
    .registers 2

    .line 92
    iget-object v0, p0, Lics/com/runtime/ErrorCode;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    .line 84
    iget-object v0, p0, Lics/com/runtime/ErrorCode;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getSupportData()Ljava/lang/Integer;
    .registers 2

    .line 88
    iget-object v0, p0, Lics/com/runtime/ErrorCode;->supportData:Ljava/lang/Integer;

    return-object v0
.end method

.method public setCode(Ljava/lang/Object;)V
    .registers 2

    .line 96
    iput-object p1, p0, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    return-void
.end method

.method public setId(Ljava/lang/Long;)V
    .registers 2

    .line 108
    iput-object p1, p0, Lics/com/runtime/ErrorCode;->id:Ljava/lang/Long;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .registers 2

    .line 100
    iput-object p1, p0, Lics/com/runtime/ErrorCode;->message:Ljava/lang/String;

    return-void
.end method

.method public setSupportData(Ljava/lang/Integer;)V
    .registers 2

    .line 104
    iput-object p1, p0, Lics/com/runtime/ErrorCode;->supportData:Ljava/lang/Integer;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lics/com/runtime/ErrorCode;->id:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", message={"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lics/com/runtime/ErrorCode;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, supportData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lics/com/runtime/ErrorCode;->supportData:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
