.class public final synthetic Lcom/hozonauto/sr/view/-$$Lambda$LeftCardWarnViewHelper$z5Kd0B-ansQpITd9p33dUwnV60U;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:[I


# direct methods
.method public synthetic constructor <init>([I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/sr/view/-$$Lambda$LeftCardWarnViewHelper$z5Kd0B-ansQpITd9p33dUwnV60U;->f$0:[I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/hozonauto/sr/view/-$$Lambda$LeftCardWarnViewHelper$z5Kd0B-ansQpITd9p33dUwnV60U;->f$0:[I

    invoke-static {v0}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->lambda$setAdasIds$0([I)V

    return-void
.end method
