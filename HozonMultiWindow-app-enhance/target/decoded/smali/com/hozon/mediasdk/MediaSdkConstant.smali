.class public Lcom/hozon/mediasdk/MediaSdkConstant;
.super Ljava/lang/Object;
.source "MediaSdkConstant.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/mediasdk/MediaSdkConstant$PlayState;,
        Lcom/hozon/mediasdk/MediaSdkConstant$State;,
        Lcom/hozon/mediasdk/MediaSdkConstant$AudioSourceName;,
        Lcom/hozon/mediasdk/MediaSdkConstant$AudioSource;,
        Lcom/hozon/mediasdk/MediaSdkConstant$ControlType;
    }
.end annotation


# static fields
.field public static final KEY_EXTRA_AUDIO_FOCUSED:Ljava/lang/String; = "key_extra_audio_focused"

.field public static final KEY_EXTRA_HAS_AUDIO_STREAM:Ljava/lang/String; = "key_extra_has_audio_stream"

.field public static final KEY_EXTRA_PLAY_STATE:Ljava/lang/String; = "key_extra_play_state"

.field public static final KEY_EXTRA_PROGRESS:Ljava/lang/String; = "key_extra_progress"

.field public static final NOT_SUPPORT_CODE:I = -0x64

.field public static final REPEAT_MODE_LOOP:I = 0x2

.field public static final REPEAT_MODE_RANDOM:I = 0x3

.field public static final REPEAT_MODE_SINGLE:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
