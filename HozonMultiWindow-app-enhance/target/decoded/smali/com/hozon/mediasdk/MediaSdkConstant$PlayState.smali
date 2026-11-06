.class public Lcom/hozon/mediasdk/MediaSdkConstant$PlayState;
.super Ljava/lang/Object;
.source "MediaSdkConstant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/mediasdk/MediaSdkConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PlayState"
.end annotation


# static fields
.field public static final BUFFERING:I = 0x3

.field public static final PAUSED:I = 0x2

.field public static final PLAYING:I = 0x1

.field public static final UNKNOWN:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
