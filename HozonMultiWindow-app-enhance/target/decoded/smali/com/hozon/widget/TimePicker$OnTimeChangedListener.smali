.class public interface abstract Lcom/hozon/widget/TimePicker$OnTimeChangedListener;
.super Ljava/lang/Object;
.source "TimePicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/TimePicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnTimeChangedListener"
.end annotation


# virtual methods
.method public abstract onTimeChanged(Lcom/hozon/widget/TimePicker;II)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "hourOfDay",
            "minute"
        }
    .end annotation
.end method
