.class public final synthetic Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$phlhpm_TGxjos-bJ7Q4slqYjZUk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/hozonauto/adas/view/AdasSysFaultView$IDialogListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/adas/AlarmHelper;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/adas/AlarmHelper;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$phlhpm_TGxjos-bJ7Q4slqYjZUk;->f$0:Lcom/hozonauto/adas/AlarmHelper;

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .registers 2

    iget-object v0, p0, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$phlhpm_TGxjos-bJ7Q4slqYjZUk;->f$0:Lcom/hozonauto/adas/AlarmHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/AlarmHelper;->lambda$showDetailDialogAlarmView$3$AlarmHelper()V

    return-void
.end method
