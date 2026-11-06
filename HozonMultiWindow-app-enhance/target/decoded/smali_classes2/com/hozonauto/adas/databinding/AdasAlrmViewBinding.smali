.class public final Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;
.super Ljava/lang/Object;
.source "AdasAlrmViewBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final adasAlarmRightBtn:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmBottomRl:Landroid/widget/RelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmCenterImage:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmCenterRl:Landroid/widget/LinearLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmCenterText:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmCenterTitle:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmFullBg:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmImage:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmMask:Landroid/view/View;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmText:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroid/view/View;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/RelativeLayout;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/view/View;Landroid/widget/TextView;)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/widget/RelativeLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Landroid/widget/LinearLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p7    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p8    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p9    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p10    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p11    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->rootView:Landroid/view/View;

    .line 58
    iput-object p2, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->adasAlarmRightBtn:Landroid/widget/TextView;

    .line 59
    iput-object p3, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmBottomRl:Landroid/widget/RelativeLayout;

    .line 60
    iput-object p4, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterImage:Landroid/widget/ImageView;

    .line 61
    iput-object p5, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterRl:Landroid/widget/LinearLayout;

    .line 62
    iput-object p6, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterText:Landroid/widget/TextView;

    .line 63
    iput-object p7, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterTitle:Landroid/widget/TextView;

    .line 64
    iput-object p8, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmFullBg:Landroid/widget/ImageView;

    .line 65
    iput-object p9, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmImage:Landroid/widget/ImageView;

    .line 66
    iput-object p10, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmMask:Landroid/view/View;

    .line 67
    iput-object p11, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmText:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;
    .locals 13
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 92
    sget v0, Lcom/hozonauto/adas/R$id;->adas_alarm_right_btn:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_9

    .line 97
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_bottom_rl:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/RelativeLayout;

    if-eqz v4, :cond_8

    .line 102
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_center_image:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/ImageView;

    if-eqz v5, :cond_7

    .line 107
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_center_rl:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/LinearLayout;

    if-eqz v6, :cond_6

    .line 112
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_center_text:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_5

    .line 117
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_center_title:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/TextView;

    if-eqz v8, :cond_4

    .line 122
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_full_bg:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/ImageView;

    if-eqz v9, :cond_3

    .line 127
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_image:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/widget/ImageView;

    if-eqz v10, :cond_2

    .line 132
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_mask:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    if-eqz v11, :cond_1

    .line 137
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_text:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/widget/TextView;

    if-eqz v12, :cond_0

    .line 142
    new-instance v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v12}, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;-><init>(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/RelativeLayout;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/view/View;Landroid/widget/TextView;)V

    return-object v0

    :cond_0
    const-string p0, "alarmText"

    goto :goto_0

    :cond_1
    const-string p0, "alarmMask"

    goto :goto_0

    :cond_2
    const-string p0, "alarmImage"

    goto :goto_0

    :cond_3
    const-string p0, "alarmFullBg"

    goto :goto_0

    :cond_4
    const-string p0, "alarmCenterTitle"

    goto :goto_0

    :cond_5
    const-string p0, "alarmCenterText"

    goto :goto_0

    :cond_6
    const-string p0, "alarmCenterRl"

    goto :goto_0

    :cond_7
    const-string p0, "alarmCenterImage"

    goto :goto_0

    :cond_8
    const-string p0, "alarmBottomRl"

    goto :goto_0

    :cond_9
    const-string p0, "adasAlarmRightBtn"

    .line 146
    :goto_0
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getRoot()Landroid/view/View;
    .locals 1
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->rootView:Landroid/view/View;

    return-object v0
.end method
