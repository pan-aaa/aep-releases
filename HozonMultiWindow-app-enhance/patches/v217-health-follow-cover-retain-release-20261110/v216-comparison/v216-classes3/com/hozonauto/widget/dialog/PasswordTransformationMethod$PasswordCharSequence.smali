.class Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;
.super Ljava/lang/Object;
.source "PasswordTransformationMethod.java"

# interfaces
.implements Ljava/lang/CharSequence;
.implements Landroid/text/GetChars;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PasswordCharSequence"
.end annotation


# instance fields
.field private mSource:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "source"
        }
    .end annotation

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;->mSource:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public charAt(I)C
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "i"
        }
    .end annotation

    .line 133
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;->mSource:Ljava/lang/CharSequence;

    instance-of p1, p1, Landroid/text/Spanned;

    .line 157
    invoke-static {}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;->access$000()C

    move-result p1

    return p1
.end method

.method public getChars(II[CI)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "start",
            "end",
            "dest",
            "off"
        }
    .end annotation

    .line 172
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;->mSource:Ljava/lang/CharSequence;

    invoke-static {v0, p1, p2, p3, p4}, Landroid/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    .line 178
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;->mSource:Ljava/lang/CharSequence;

    instance-of v0, v0, Landroid/text/Spanned;

    move v0, p1

    :goto_a
    if-ge v0, p2, :cond_1d

    const/4 v1, -0x1

    if-lt v0, v1, :cond_11

    if-lt v0, v1, :cond_1a

    :cond_11
    sub-int v1, v0, p1

    add-int/2addr v1, p4

    .line 209
    invoke-static {}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;->access$000()C

    move-result v2

    aput-char v2, p3, v1

    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_1d
    return-void
.end method

.method public length()I
    .registers 2

    .line 129
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;->mSource:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "start",
            "end"
        }
    .end annotation

    sub-int v0, p2, p1

    .line 161
    new-array v0, v0, [C

    const/4 v1, 0x0

    .line 163
    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;->getChars(II[CI)V

    .line 164
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([C)V

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 168
    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
