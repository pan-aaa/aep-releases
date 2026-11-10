.class public Lcom/hozonauto/sr/view/RoundCornerDrawable;
.super Landroid/graphics/drawable/BitmapDrawable;
.source "RoundCornerDrawable.java"


# static fields
.field public static filter1:Landroid/graphics/PorterDuffColorFilter;

.field public static filter10:Landroid/graphics/PorterDuffColorFilter;

.field public static filter12:Landroid/graphics/PorterDuffColorFilter;

.field public static filter2:Landroid/graphics/PorterDuffColorFilter;

.field public static filter4:Landroid/graphics/PorterDuffColorFilter;

.field public static filter5:Landroid/graphics/PorterDuffColorFilter;

.field public static filter6:Landroid/graphics/PorterDuffColorFilter;

.field public static filter7:Landroid/graphics/PorterDuffColorFilter;

.field public static filter8:Landroid/graphics/PorterDuffColorFilter;

.field public static filter9:Landroid/graphics/PorterDuffColorFilter;


# instance fields
.field filter11:Landroid/graphics/PorterDuffColorFilter;

.field filter3:Landroid/graphics/PorterDuffColorFilter;

.field private isBigCard:Z

.field leftBottomBitmap:Landroid/graphics/Bitmap;

.field leftBottomBitmapLassieBig:Landroid/graphics/Bitmap;

.field leftBottomBitmapLassieNightBig:Landroid/graphics/Bitmap;

.field leftBottomBitmapLassieNightSmall:Landroid/graphics/Bitmap;

.field leftBottomBitmapLassieSmall:Landroid/graphics/Bitmap;

.field leftBottomBitmapNight:Landroid/graphics/Bitmap;

.field leftTopBitmap:Landroid/graphics/Bitmap;

.field leftTopBitmapLassieBig:Landroid/graphics/Bitmap;

.field leftTopBitmapLassieNightBig:Landroid/graphics/Bitmap;

.field leftTopBitmapLassieNightSmall:Landroid/graphics/Bitmap;

.field leftTopBitmapLassieSmall:Landroid/graphics/Bitmap;

.field leftTopBitmapNight:Landroid/graphics/Bitmap;

.field paint:Landroid/graphics/Paint;

.field rightBottomBitmap:Landroid/graphics/Bitmap;

.field rightBottomBitmapLassieBig:Landroid/graphics/Bitmap;

.field rightBottomBitmapLassieNightBig:Landroid/graphics/Bitmap;

.field rightBottomBitmapLassieNightSmall:Landroid/graphics/Bitmap;

.field rightBottomBitmapLassieSmall:Landroid/graphics/Bitmap;

.field rightBottomBitmapNight:Landroid/graphics/Bitmap;

.field rightTopBitmap:Landroid/graphics/Bitmap;

.field rightTopBitmapLassieBig:Landroid/graphics/Bitmap;

.field rightTopBitmapLassieNightBig:Landroid/graphics/Bitmap;

.field rightTopBitmapLassieNightSmall:Landroid/graphics/Bitmap;

.field rightTopBitmapLassieSmall:Landroid/graphics/Bitmap;

.field rightTopBitmapNight:Landroid/graphics/Bitmap;

.field size:I


# direct methods
.method public constructor <init>()V
    .registers 9

    .line 67
    invoke-direct {p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>()V

    const/16 v0, 0x28

    .line 63
    iput v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    const/4 v0, 0x1

    .line 64
    iput-boolean v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->isBigCard:Z

    .line 128
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    .line 68
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/sr/R$drawable;->unity_frame_mask:I

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 69
    iget v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v3, v2, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmap:Landroid/graphics/Bitmap;

    .line 70
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v2, v3, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmap:Landroid/graphics/Bitmap;

    .line 71
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v3, v2, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmap:Landroid/graphics/Bitmap;

    .line 72
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v4, v5

    invoke-static {v1, v2, v4, v5, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmap:Landroid/graphics/Bitmap;

    .line 74
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/sr/R$drawable;->unity_frame_mask:I

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 75
    iget v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    invoke-static {v1, v3, v3, v2, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmapNight:Landroid/graphics/Bitmap;

    .line 76
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v2, v3, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmapNight:Landroid/graphics/Bitmap;

    .line 77
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v3, v2, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmapNight:Landroid/graphics/Bitmap;

    .line 78
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v4, v5

    invoke-static {v1, v2, v4, v5, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmapNight:Landroid/graphics/Bitmap;

    .line 80
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/sr/R$drawable;->unity_frame_mask_lassie_big:I

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 81
    iget v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    invoke-static {v1, v3, v3, v2, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmapLassieBig:Landroid/graphics/Bitmap;

    .line 82
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v2, v3, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmapLassieBig:Landroid/graphics/Bitmap;

    .line 83
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v3, v2, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmapLassieBig:Landroid/graphics/Bitmap;

    .line 84
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v4, v5

    invoke-static {v1, v2, v4, v5, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmapLassieBig:Landroid/graphics/Bitmap;

    .line 85
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/sr/R$drawable;->unity_frame_mask_lassie_small:I

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 86
    iget v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    invoke-static {v1, v3, v3, v2, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmapLassieSmall:Landroid/graphics/Bitmap;

    .line 87
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v2, v3, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmapLassieSmall:Landroid/graphics/Bitmap;

    .line 88
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v3, v2, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmapLassieSmall:Landroid/graphics/Bitmap;

    .line 89
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v4, v5

    invoke-static {v1, v2, v4, v5, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmapLassieSmall:Landroid/graphics/Bitmap;

    .line 91
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/sr/R$drawable;->unity_frame_mask_lassie_night_big:I

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 92
    iget v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    invoke-static {v1, v3, v3, v2, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmapLassieNightBig:Landroid/graphics/Bitmap;

    .line 93
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v2, v3, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmapLassieNightBig:Landroid/graphics/Bitmap;

    .line 94
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v3, v2, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmapLassieNightBig:Landroid/graphics/Bitmap;

    .line 95
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v4, v5

    invoke-static {v1, v2, v4, v5, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmapLassieNightBig:Landroid/graphics/Bitmap;

    .line 96
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/sr/R$drawable;->unity_frame_mask_lassie_night_small:I

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 97
    iget v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    invoke-static {v1, v3, v3, v2, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmapLassieNightSmall:Landroid/graphics/Bitmap;

    .line 98
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v2, v3, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmapLassieNightSmall:Landroid/graphics/Bitmap;

    .line 99
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-static {v1, v3, v2, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmapLassieNightSmall:Landroid/graphics/Bitmap;

    .line 100
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v4, v5

    invoke-static {v1, v2, v4, v5, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmapLassieNightSmall:Landroid/graphics/Bitmap;

    .line 103
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "muitiWindowSrSize"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 104
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "init multiWindowSrSize="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "zzy"

    invoke-static {v4, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1de

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1dd

    goto :goto_1de

    :cond_1dd
    move v0, v3

    :cond_1de
    :goto_1de
    iput-boolean v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->isBigCard:Z

    .line 106
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 108
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0x31

    const/16 v2, 0x11

    const/16 v3, 0x1a

    const/16 v4, 0xff

    invoke-static {v4, v3, v2, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter1:Landroid/graphics/PorterDuffColorFilter;

    .line 109
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0x2e

    const/16 v5, 0x17

    invoke-static {v4, v5, v2, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v6}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter2:Landroid/graphics/PorterDuffColorFilter;

    .line 110
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0x33

    const/16 v6, 0x12

    invoke-static {v4, v3, v6, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter3:Landroid/graphics/PorterDuffColorFilter;

    .line 111
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0x30

    invoke-static {v4, v5, v6, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter4:Landroid/graphics/PorterDuffColorFilter;

    .line 112
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0x32

    invoke-static {v4, v3, v6, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter5:Landroid/graphics/PorterDuffColorFilter;

    .line 113
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0x2f

    invoke-static {v4, v5, v2, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter6:Landroid/graphics/PorterDuffColorFilter;

    .line 115
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0xc1

    const/16 v2, 0xd7

    const/16 v3, 0xf5

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter7:Landroid/graphics/PorterDuffColorFilter;

    .line 116
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0xb3

    const/16 v2, 0xdb

    const/16 v3, 0xf8

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter8:Landroid/graphics/PorterDuffColorFilter;

    .line 117
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0xbe

    const/16 v2, 0xd4

    const/16 v3, 0xf2

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter9:Landroid/graphics/PorterDuffColorFilter;

    .line 118
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0xae

    const/16 v2, 0xd8

    const/16 v3, 0xf4

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter10:Landroid/graphics/PorterDuffColorFilter;

    .line 119
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0xbd

    const/16 v2, 0xd2

    const/16 v3, 0xef

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter11:Landroid/graphics/PorterDuffColorFilter;

    .line 120
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/16 v1, 0xaa

    const/16 v2, 0xd5

    const/16 v3, 0xf0

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter12:Landroid/graphics/PorterDuffColorFilter;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 147
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->shouldLoadNightMode(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_134

    .line 148
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isLassieMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_ee

    .line 149
    iget-boolean v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->isBigCard:Z

    if-eqz v0, :cond_84

    .line 150
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter1:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 151
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmapLassieNightBig:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 152
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter2:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 153
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmapLassieNightBig:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 154
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter3:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 155
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmapLassieNightBig:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 156
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter4:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 157
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmapLassieNightBig:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto/16 :goto_259

    .line 159
    :cond_84
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter1:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 160
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmapLassieNightSmall:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 161
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter2:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 162
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmapLassieNightSmall:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 163
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter5:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 164
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmapLassieNightSmall:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 165
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter6:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 166
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmapLassieNightSmall:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto/16 :goto_259

    .line 169
    :cond_ee
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmapNight:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 170
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmapNight:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v0, v3, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 171
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmapNight:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 172
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmapNight:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto/16 :goto_259

    .line 175
    :cond_134
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isLassieMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_215

    .line 176
    iget-boolean v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->isBigCard:Z

    if-eqz v0, :cond_1ac

    .line 177
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter7:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 178
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmapLassieBig:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 179
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter8:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 180
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmapLassieBig:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 181
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter11:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 182
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmapLassieBig:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 183
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter12:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 184
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmapLassieBig:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto/16 :goto_259

    .line 186
    :cond_1ac
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter7:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 187
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmapLassieSmall:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 188
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter8:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 189
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmapLassieSmall:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 190
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter9:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 191
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmapLassieSmall:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 192
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter10:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 193
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmapLassieSmall:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_259

    .line 196
    :cond_215
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftTopBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 197
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightTopBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v0, v3, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 198
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->leftBottomBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 199
    iget-object v0, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->rightBottomBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget v3, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget v4, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->size:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :goto_259
    return-void
.end method

.method public updateCardAnimator(Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;)V
    .registers 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 125
    iget-boolean p1, p1, Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;->isSrBig:Z

    iput-boolean p1, p0, Lcom/hozonauto/sr/view/RoundCornerDrawable;->isBigCard:Z

    return-void
.end method
