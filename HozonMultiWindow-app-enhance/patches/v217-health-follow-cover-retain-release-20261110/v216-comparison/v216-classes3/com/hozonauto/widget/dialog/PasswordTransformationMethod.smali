.class public Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;
.super Ljava/lang/Object;
.source "PasswordTransformationMethod.java"

# interfaces
.implements Landroid/text/method/TransformationMethod;
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$ViewReference;,
        Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$Visible;,
        Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;
    }
.end annotation


# static fields
.field private static DOT:C = '*'

.field private static sInstance:Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()C
    .registers 1

    .line 19
    sget-char v0, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;->DOT:C

    return v0
.end method

.method public static getInstance()Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;
    .registers 1

    .line 47
    sget-object v0, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;->sInstance:Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;

    if-eqz v0, :cond_5

    return-object v0

    .line 50
    :cond_5
    new-instance v0, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;

    invoke-direct {v0}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;-><init>()V

    sput-object v0, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;->sInstance:Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;

    return-object v0
.end method

.method private static removeVisibleSpans(Landroid/text/Spannable;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sp"
        }
    .end annotation

    .line 116
    invoke-interface {p0}, Landroid/text/Spannable;->length()I

    move-result v0

    const-class v1, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$Visible;

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$Visible;

    .line 117
    :goto_d
    array-length v1, v0

    if-ge v2, v1, :cond_18

    .line 118
    aget-object v1, v0, v2

    invoke-interface {p0, v1}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_18
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "count",
            "after"
        }
    .end annotation

    return-void
.end method

.method public getTransformation(Ljava/lang/CharSequence;Landroid/view/View;)Ljava/lang/CharSequence;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "source",
            "view"
        }
    .end annotation

    .line 22
    instance-of v0, p1, Landroid/text/Spannable;

    if-eqz v0, :cond_2d

    .line 23
    move-object v0, p1

    check-cast v0, Landroid/text/Spannable;

    .line 31
    invoke-interface {v0}, Landroid/text/Spannable;->length()I

    move-result v1

    const-class v2, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$ViewReference;

    const/4 v3, 0x0

    invoke-interface {v0, v3, v1, v2}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$ViewReference;

    move v2, v3

    .line 33
    :goto_15
    array-length v4, v1

    if-ge v2, v4, :cond_20

    .line 34
    aget-object v4, v1, v2

    invoke-interface {v0, v4}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 37
    :cond_20
    invoke-static {v0}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;->removeVisibleSpans(Landroid/text/Spannable;)V

    .line 39
    new-instance v1, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$ViewReference;

    invoke-direct {v1, p2}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$ViewReference;-><init>(Landroid/view/View;)V

    const/16 p2, 0x22

    invoke-interface {v0, v1, v3, v3, p2}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 43
    :cond_2d
    new-instance p2, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;

    invoke-direct {p2, p1}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod$PasswordCharSequence;-><init>(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public onFocusChanged(Landroid/view/View;Ljava/lang/CharSequence;ZILandroid/graphics/Rect;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "sourceText",
            "focused",
            "direction",
            "previouslyFocusedRect"
        }
    .end annotation

    if-nez p3, :cond_b

    .line 107
    instance-of p1, p2, Landroid/text/Spannable;

    if-eqz p1, :cond_b

    .line 108
    check-cast p2, Landroid/text/Spannable;

    .line 110
    invoke-static {p2}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;->removeVisibleSpans(Landroid/text/Spannable;)V

    :cond_b
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "before",
            "count"
        }
    .end annotation

    .line 61
    instance-of p1, p1, Landroid/text/Spannable;

    return-void
.end method
