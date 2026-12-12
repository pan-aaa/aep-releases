.class public final Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Rejected;
.super Ljava/lang/SecurityException;
.source "QqServiceBinding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Rejected"
.end annotation


# instance fields
.field public final reason:I


# direct methods
.method private constructor <init>(I)V
    .registers 4

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "QQ binding rejected: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Rejected;->reason:I

    return-void
.end method

.method synthetic constructor <init>(ILcom/hozonauto/netahome/dockcard/media/QqServiceBinding$1;)V
    .registers 3

    .line 63
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Rejected;-><init>(I)V

    return-void
.end method
