.class Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$NameLengthFilter;
.super Ljava/lang/Object;
.source "CommonInputDialogFragment.java"

# interfaces
.implements Landroid/text/InputFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NameLengthFilter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;


# direct methods
.method private constructor <init>(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 147
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$NameLengthFilter;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;)V
    .registers 3

    .line 147
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$NameLengthFilter;-><init>(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)V

    return-void
.end method

.method private getDestStr(Ljava/lang/String;I)Ljava/lang/CharSequence;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "destStr",
            "remainCount"
        }
    .end annotation

    if-eqz p1, :cond_2f

    if-gtz p2, :cond_5

    goto :goto_2f

    .line 187
    :cond_5
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 188
    :goto_c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_2a

    .line 189
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0xff

    if-le v3, v4, :cond_20

    .line 191
    iget-object v4, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$NameLengthFilter;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    iget v4, v4, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mCharCountHanOccupy:I

    add-int/2addr v2, v4

    goto :goto_22

    :cond_20
    add-int/lit8 v2, v2, 0x1

    :goto_22
    if-gt v2, p2, :cond_2a

    .line 193
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 199
    :cond_2a
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2f
    :goto_2f
    const-string p1, ""

    return-object p1
.end method


# virtual methods
.method public filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "source",
            "start",
            "end",
            "dest",
            "dstart",
            "dend"
        }
    .end annotation

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "filter: source="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "   start="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "  end="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "CommonInputDialogFragment"

    invoke-static {p3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "filter: dest="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "   dstart="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, "  dend="

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$NameLengthFilter;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->getStringLength(Ljava/lang/String;)I

    move-result p2

    .line 162
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$NameLengthFilter;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    iget p3, p3, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mMaxLength:I

    if-lt p2, p3, :cond_5d

    const-string p1, ""

    return-object p1

    :cond_5d
    sub-int/2addr p3, p2

    if-eqz p1, :cond_74

    .line 167
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_74

    .line 169
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$NameLengthFilter;->this$0:Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;

    invoke-virtual {p2, p1}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->getStringLength(Ljava/lang/String;)I

    move-result p2

    if-gt p2, p3, :cond_6f

    return-object p1

    .line 172
    :cond_6f
    invoke-direct {p0, p1, p3}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$NameLengthFilter;->getDestStr(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    :cond_74
    const/4 p1, 0x0

    return-object p1
.end method
