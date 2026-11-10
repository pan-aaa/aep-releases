.class public final Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;
.super Ljava/lang/Object;
.source "MapAlarmFullViewBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final alarmCenterBigRl:Landroid/widget/RelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmFullBg:Landroid/widget/RelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmFullBgIv:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmFullBgIvLeft:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmFullContent:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmFullIv:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final alarmFullTitle:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroid/widget/RelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/widget/RelativeLayout;Landroid/widget/RelativeLayout;Landroid/widget/RelativeLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .registers 9
    .param p1    # Landroid/widget/RelativeLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/widget/RelativeLayout;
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
    .param p5    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p7    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p8    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->rootView:Landroid/widget/RelativeLayout;

    .line 49
    iput-object p2, p0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmCenterBigRl:Landroid/widget/RelativeLayout;

    .line 50
    iput-object p3, p0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullBg:Landroid/widget/RelativeLayout;

    .line 51
    iput-object p4, p0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullBgIv:Landroid/widget/ImageView;

    .line 52
    iput-object p5, p0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullBgIvLeft:Landroid/widget/ImageView;

    .line 53
    iput-object p6, p0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullContent:Landroid/widget/TextView;

    .line 54
    iput-object p7, p0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullIv:Landroid/widget/ImageView;

    .line 55
    iput-object p8, p0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullTitle:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;
    .registers 11
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 85
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_center_big_rl:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/RelativeLayout;

    if-eqz v3, :cond_69

    .line 90
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_full_bg:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/RelativeLayout;

    if-eqz v4, :cond_66

    .line 95
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_full_bg_iv:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/ImageView;

    if-eqz v5, :cond_63

    .line 100
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_full_bg_iv_left:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/ImageView;

    if-eqz v6, :cond_60

    .line 105
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_full_content:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_5d

    .line 110
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_full_iv:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/ImageView;

    if-eqz v8, :cond_5a

    .line 115
    sget v0, Lcom/hozonauto/adas/R$id;->alarm_full_title:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_57

    .line 120
    new-instance v0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    move-object v2, p0

    check-cast v2, Landroid/widget/RelativeLayout;

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;-><init>(Landroid/widget/RelativeLayout;Landroid/widget/RelativeLayout;Landroid/widget/RelativeLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    return-object v0

    :cond_57
    const-string p0, "alarmFullTitle"

    goto :goto_6b

    :cond_5a
    const-string p0, "alarmFullIv"

    goto :goto_6b

    :cond_5d
    const-string p0, "alarmFullContent"

    goto :goto_6b

    :cond_60
    const-string p0, "alarmFullBgIvLeft"

    goto :goto_6b

    :cond_63
    const-string p0, "alarmFullBgIv"

    goto :goto_6b

    :cond_66
    const-string p0, "alarmFullBg"

    goto :goto_6b

    :cond_69
    const-string p0, "alarmCenterBigRl"

    .line 123
    :goto_6b
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 18
    invoke-virtual {p0}, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->getRoot()Landroid/widget/RelativeLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/RelativeLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->rootView:Landroid/widget/RelativeLayout;

    return-object v0
.end method
