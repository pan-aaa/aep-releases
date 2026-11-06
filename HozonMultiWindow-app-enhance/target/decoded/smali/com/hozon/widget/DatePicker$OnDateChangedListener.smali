.class public interface abstract Lcom/hozon/widget/DatePicker$OnDateChangedListener;
.super Ljava/lang/Object;
.source "DatePicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/DatePicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnDateChangedListener"
.end annotation


# virtual methods
.method public abstract onDateChanged(Lcom/hozon/widget/DatePicker;III)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "year",
            "monthOfYear",
            "dayOfMonth"
        }
    .end annotation
.end method
