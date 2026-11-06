.class public Lcom/hozon/mediasdk/MediaSdkConstant$State;
.super Ljava/lang/Object;
.source "MediaSdkConstant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/mediasdk/MediaSdkConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "State"
.end annotation


# static fields
.field public static final A2DP_CONNECTED:I = 0x16

.field public static final BT_CONNECTED_A2DP_DISCONNECTED:I = 0x15

.field public static final BT_DISCONNECTED:I = 0x14

.field public static final USB_HAS_MUSIC:I = 0xe

.field public static final USB_INSERTED:I = 0xb

.field public static final USB_NO_INSERT:I = 0xa

.field public static final USB_NO_MUSIC:I = 0xd

.field public static final USB_SCANNING:I = 0xc


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
