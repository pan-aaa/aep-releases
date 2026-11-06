.class public interface abstract annotation Lcom/hozon/widget/HudDialog$HUDType;
.super Ljava/lang/Object;
.source "HudDialog.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/HudDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "HUDType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final TYPE_LOADING:I = 0x1

.field public static final TYPE_NORMAL:I = 0x0

.field public static final TYPE_TEXT:I = 0x2
