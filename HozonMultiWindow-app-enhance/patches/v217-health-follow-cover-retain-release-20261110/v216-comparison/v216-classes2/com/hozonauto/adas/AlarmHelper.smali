.class public Lcom/hozonauto/adas/AlarmHelper;
.super Ljava/lang/Object;
.source "AlarmHelper.java"


# instance fields
.field private mAdasDialogView:Lcom/hozonauto/adas/view/AdasDialogView;

.field private mContext:Landroid/content/Context;

.field private mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

.field private mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

.field private mFullScreenLayoutParams:Landroid/view/WindowManager$LayoutParams;

.field private mWindowManager:Landroid/view/WindowManager;

.field private srDialog:Lcom/hozonauto/adas/view/SRDialog;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    return-void
.end method

.method private hideAdasDialogView()V
    .registers 2

    .line 176
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mAdasDialogView:Lcom/hozonauto/adas/view/AdasDialogView;

    if-eqz v0, :cond_13

    .line 177
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    if-eqz v0, :cond_b

    .line 178
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 180
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mAdasDialogView:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AdasDialogView;->dismissDialog()V

    const/4 v0, 0x0

    .line 181
    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mAdasDialogView:Lcom/hozonauto/adas/view/AdasDialogView;

    :cond_13
    return-void
.end method

.method private hideDialogView()V
    .registers 2

    .line 166
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    if-eqz v0, :cond_7

    .line 167
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 169
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    if-eqz v0, :cond_11

    .line 170
    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->removeMessages()V

    const/4 v0, 0x0

    .line 171
    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    :cond_11
    return-void
.end method

.method private hideFullScreenAlarmView()V
    .registers 3

    .line 158
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mWindowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 159
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    invoke-virtual {v0}, Lcom/hozonauto/adas/view/FullScreenAlarmView;->destroy()V

    .line 160
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 161
    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    :cond_1d
    return-void
.end method

.method private initSrDialog()V
    .registers 3

    .line 199
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    if-nez v0, :cond_d

    .line 200
    new-instance v0, Lcom/hozonauto/adas/view/SRDialog;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/adas/view/SRDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    :cond_d
    return-void
.end method

.method private initWindowManager()V
    .registers 8

    .line 205
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mWindowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_d

    .line 206
    new-instance v0, Lcom/hozonauto/adas/view/SRDialog;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/adas/view/SRDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    .line 208
    :cond_d
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mWindowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_1d

    .line 209
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mWindowManager:Landroid/view/WindowManager;

    .line 211
    :cond_1d
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenLayoutParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_35

    .line 212
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x1

    const/16 v4, 0x7e8

    const v5, 0x40728

    const/4 v6, -0x3

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x30

    .line 223
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    :cond_35
    return-void
.end method


# virtual methods
.method public hideFaultDialogView()V
    .registers 2

    .line 187
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    if-eqz v0, :cond_1e

    .line 188
    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->isFaultDialogShow()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 189
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    if-eqz v0, :cond_11

    .line 190
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 192
    :cond_11
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->showNotification()V

    .line 193
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->removeMessages()V

    const/4 v0, 0x0

    .line 194
    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    :cond_1e
    return-void
.end method

.method public hideView()V
    .registers 1

    .line 149
    invoke-virtual {p0}, Lcom/hozonauto/adas/AlarmHelper;->hideFaultDialogView()V

    .line 150
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->hideFullScreenAlarmView()V

    .line 151
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->hideAdasDialogView()V

    return-void
.end method

.method public synthetic lambda$null$0$AlarmHelper()V
    .registers 1

    .line 104
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->hideDialogView()V

    return-void
.end method

.method public synthetic lambda$null$2$AlarmHelper()V
    .registers 1

    .line 124
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->hideDialogView()V

    return-void
.end method

.method public synthetic lambda$null$4$AlarmHelper()V
    .registers 1

    .line 140
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->hideAdasDialogView()V

    return-void
.end method

.method public synthetic lambda$showAdasDialogView$5$AlarmHelper()V
    .registers 2

    .line 140
    new-instance v0, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$X10ArAl0qwXGl-COcW7eMnTVo6k;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$X10ArAl0qwXGl-COcW7eMnTVo6k;-><init>(Lcom/hozonauto/adas/AlarmHelper;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public synthetic lambda$showDetailDialogAlarmView$3$AlarmHelper()V
    .registers 2

    .line 124
    new-instance v0, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$I9PR6sMoNq7EUVzz-6ACD1DNz7c;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$I9PR6sMoNq7EUVzz-6ACD1DNz7c;-><init>(Lcom/hozonauto/adas/AlarmHelper;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public synthetic lambda$showDialogAlarmView$1$AlarmHelper()V
    .registers 2

    .line 104
    new-instance v0, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$BQ_eZeUDapfo09zOJOc9iWijlIo;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$BQ_eZeUDapfo09zOJOc9iWijlIo;-><init>(Lcom/hozonauto/adas/AlarmHelper;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showAdasDialogView(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 4

    .line 135
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    if-nez v0, :cond_5

    return-void

    .line 138
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mAdasDialogView:Lcom/hozonauto/adas/view/AdasDialogView;

    if-nez v0, :cond_1a

    .line 139
    new-instance v0, Lcom/hozonauto/adas/view/AdasDialogView;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/adas/view/AdasDialogView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mAdasDialogView:Lcom/hozonauto/adas/view/AdasDialogView;

    .line 140
    new-instance v1, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$7pUaHjdFOOrSotjMNvor3RutW-4;

    invoke-direct {v1, p0}, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$7pUaHjdFOOrSotjMNvor3RutW-4;-><init>(Lcom/hozonauto/adas/AlarmHelper;)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/view/AdasDialogView;->setOnDialogListener(Lcom/hozonauto/adas/view/AdasDialogView$IDialogListener;)V

    .line 142
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mAdasDialogView:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/AdasDialogView;->setData(Lcom/hozonauto/adas/AlarmBean;)V

    .line 143
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->initSrDialog()V

    .line 144
    iget-object p1, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mAdasDialogView:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-virtual {p1, v0}, Lcom/hozonauto/adas/view/SRDialog;->init(Landroid/view/View;)V

    .line 145
    iget-object p1, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    invoke-virtual {p1}, Lcom/hozonauto/adas/view/SRDialog;->show()V

    return-void
.end method

.method public showDetailDialogAlarmView()V
    .registers 3

    .line 118
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    if-nez v0, :cond_5

    return-void

    .line 121
    :cond_5
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->hideDialogView()V

    .line 122
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    if-nez v0, :cond_1d

    .line 123
    new-instance v0, Lcom/hozonauto/adas/view/AdasSysFaultView;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/adas/view/AdasSysFaultView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    .line 124
    new-instance v1, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$phlhpm_TGxjos-bJ7Q4slqYjZUk;

    invoke-direct {v1, p0}, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$phlhpm_TGxjos-bJ7Q4slqYjZUk;-><init>(Lcom/hozonauto/adas/AlarmHelper;)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->setOnDialogListener(Lcom/hozonauto/adas/view/AdasSysFaultView$IDialogListener;)V

    .line 126
    :cond_1d
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    if-eqz v0, :cond_24

    .line 127
    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->showFaultDetailDialog()V

    .line 129
    :cond_24
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->initSrDialog()V

    .line 130
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/view/SRDialog;->init(Landroid/view/View;)V

    .line 131
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    invoke-virtual {v0}, Lcom/hozonauto/adas/view/SRDialog;->show()V

    return-void
.end method

.method public showDialogAlarmView()V
    .registers 3

    .line 98
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    if-nez v0, :cond_5

    return-void

    .line 101
    :cond_5
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->hideDialogView()V

    .line 102
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    if-nez v0, :cond_1d

    .line 103
    new-instance v0, Lcom/hozonauto/adas/view/AdasSysFaultView;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/adas/view/AdasSysFaultView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    .line 104
    new-instance v1, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$nEYNqHPdZ3ZpAqDX1oEdQ5_4LQw;

    invoke-direct {v1, p0}, Lcom/hozonauto/adas/-$$Lambda$AlarmHelper$nEYNqHPdZ3ZpAqDX1oEdQ5_4LQw;-><init>(Lcom/hozonauto/adas/AlarmHelper;)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->setOnDialogListener(Lcom/hozonauto/adas/view/AdasSysFaultView$IDialogListener;)V

    .line 106
    :cond_1d
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    if-eqz v0, :cond_24

    .line 107
    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->showFaultDialog()V

    .line 109
    :cond_24
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->initSrDialog()V

    .line 110
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mDialogAlarmView:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/view/SRDialog;->init(Landroid/view/View;)V

    .line 111
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->srDialog:Lcom/hozonauto/adas/view/SRDialog;

    invoke-virtual {v0}, Lcom/hozonauto/adas/view/SRDialog;->show()V

    return-void
.end method

.method public showFullScreenAlarmView(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 4

    .line 84
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_2d

    if-nez p1, :cond_7

    goto :goto_2d

    .line 87
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    if-nez v0, :cond_14

    .line 88
    new-instance v0, Lcom/hozonauto/adas/view/FullScreenAlarmView;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/adas/view/FullScreenAlarmView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    .line 90
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/FullScreenAlarmView;->setData(Lcom/hozonauto/adas/AlarmBean;)V

    .line 91
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->initWindowManager()V

    .line 92
    iget-object p1, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result p1

    if-nez p1, :cond_2d

    .line 93
    iget-object p1, p0, Lcom/hozonauto/adas/AlarmHelper;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2d
    :goto_2d
    return-void
.end method

.method public showMapFullScreenAlarmView(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 4

    .line 45
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_2d

    if-nez p1, :cond_7

    goto :goto_2d

    .line 48
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    if-nez v0, :cond_14

    .line 49
    new-instance v0, Lcom/hozonauto/adas/view/FullScreenAlarmView;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/adas/view/FullScreenAlarmView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    .line 51
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/FullScreenAlarmView;->setMapFullDialogData(Lcom/hozonauto/adas/AlarmBean;)V

    .line 52
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->initWindowManager()V

    .line 53
    iget-object p1, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result p1

    if-nez p1, :cond_2d

    .line 54
    iget-object p1, p0, Lcom/hozonauto/adas/AlarmHelper;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2d
    :goto_2d
    return-void
.end method

.method public showMapFullScreenBgAlarmView(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 4

    .line 67
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_2d

    if-nez p1, :cond_7

    goto :goto_2d

    .line 70
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    if-nez v0, :cond_14

    .line 71
    new-instance v0, Lcom/hozonauto/adas/view/FullScreenAlarmView;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/adas/view/FullScreenAlarmView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    .line 73
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/FullScreenAlarmView;->setMapFullDialogBgData(Lcom/hozonauto/adas/AlarmBean;)V

    .line 74
    invoke-direct {p0}, Lcom/hozonauto/adas/AlarmHelper;->initWindowManager()V

    .line 75
    iget-object p1, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result p1

    if-nez p1, :cond_2d

    .line 76
    iget-object p1, p0, Lcom/hozonauto/adas/AlarmHelper;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenAlarmView:Lcom/hozonauto/adas/view/FullScreenAlarmView;

    iget-object v1, p0, Lcom/hozonauto/adas/AlarmHelper;->mFullScreenLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2d
    :goto_2d
    return-void
.end method
