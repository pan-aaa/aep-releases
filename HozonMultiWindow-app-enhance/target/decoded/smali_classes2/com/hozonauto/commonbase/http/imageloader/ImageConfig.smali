.class public Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;
.super Ljava/lang/Object;
.source "ImageConfig.java"


# instance fields
.field protected errorPic:I

.field protected imageView:Landroid/widget/ImageView;

.field protected placeholder:I

.field protected url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getErrorPic()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;->errorPic:I

    return v0
.end method

.method public getImageView()Landroid/widget/ImageView;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;->imageView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getPlaceholder()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;->placeholder:I

    return v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/hozonauto/commonbase/http/imageloader/ImageConfig;->url:Ljava/lang/String;

    return-object v0
.end method
