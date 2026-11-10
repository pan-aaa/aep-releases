.class public final Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;
.super Ljava/lang/Object;
.source "SmallFaultCardLayoutBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final backSeatLayout:Landroid/widget/RelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final beltCarModel:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final beltLayout:Landroidx/constraintlayout/widget/ConstraintLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroid/widget/FrameLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatLb:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatLf:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatMb:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatRb:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final seatRf:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tireAbnormalLb:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tireAbnormalLf:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tireAbnormalRb:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tireAbnormalRf:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tireCarModel:Landroid/widget/ImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tireLayout:Landroidx/constraintlayout/widget/ConstraintLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tirepressureLb:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tirepressureLf:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tirepressureRb:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tirepressureRf:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tiretempLb:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tiretempLf:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tiretempRb:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final tiretempRf:Landroid/widget/TextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/widget/FrameLayout;Landroid/widget/RelativeLayout;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 26
    .param p1    # Landroid/widget/FrameLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/widget/RelativeLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroidx/constraintlayout/widget/ConstraintLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p7    # Landroid/widget/ImageView;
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
    .param p10    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p11    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p12    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p13    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p14    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p15    # Landroidx/constraintlayout/widget/ConstraintLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p16    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p17    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p18    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p19    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p20    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p21    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p22    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p23    # Landroid/widget/TextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    move-object v0, p0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 101
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->rootView:Landroid/widget/FrameLayout;

    move-object v1, p2

    .line 102
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->backSeatLayout:Landroid/widget/RelativeLayout;

    move-object v1, p3

    .line 103
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->beltCarModel:Landroid/widget/ImageView;

    move-object v1, p4

    .line 104
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->beltLayout:Landroidx/constraintlayout/widget/ConstraintLayout;

    move-object v1, p5

    .line 105
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatLb:Landroid/widget/ImageView;

    move-object v1, p6

    .line 106
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatLf:Landroid/widget/ImageView;

    move-object v1, p7

    .line 107
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatMb:Landroid/widget/ImageView;

    move-object v1, p8

    .line 108
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatRb:Landroid/widget/ImageView;

    move-object v1, p9

    .line 109
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatRf:Landroid/widget/ImageView;

    move-object v1, p10

    .line 110
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalLb:Landroid/widget/ImageView;

    move-object v1, p11

    .line 111
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalLf:Landroid/widget/ImageView;

    move-object v1, p12

    .line 112
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalRb:Landroid/widget/ImageView;

    move-object v1, p13

    .line 113
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalRf:Landroid/widget/ImageView;

    move-object/from16 v1, p14

    .line 114
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireCarModel:Landroid/widget/ImageView;

    move-object/from16 v1, p15

    .line 115
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireLayout:Landroidx/constraintlayout/widget/ConstraintLayout;

    move-object/from16 v1, p16

    .line 116
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLb:Landroid/widget/TextView;

    move-object/from16 v1, p17

    .line 117
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLf:Landroid/widget/TextView;

    move-object/from16 v1, p18

    .line 118
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRb:Landroid/widget/TextView;

    move-object/from16 v1, p19

    .line 119
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRf:Landroid/widget/TextView;

    move-object/from16 v1, p20

    .line 120
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLb:Landroid/widget/TextView;

    move-object/from16 v1, p21

    .line 121
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLf:Landroid/widget/TextView;

    move-object/from16 v1, p22

    .line 122
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRb:Landroid/widget/TextView;

    move-object/from16 v1, p23

    .line 123
    iput-object v1, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRf:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;
    .registers 27
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    move-object/from16 v0, p0

    const v1, 0x7f090091

    .line 153
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/RelativeLayout;

    if-eqz v4, :cond_15d

    const v1, 0x7f090098

    .line 158
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/ImageView;

    if-eqz v5, :cond_15a

    const v1, 0x7f090099

    .line 163
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v6, :cond_157

    const v1, 0x7f0902ad

    .line 168
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/ImageView;

    if-eqz v7, :cond_154

    const v1, 0x7f0902a8

    .line 173
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/ImageView;

    if-eqz v8, :cond_151

    const v1, 0x7f0902af

    .line 178
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/ImageView;

    if-eqz v9, :cond_14e

    const v1, 0x7f0902a9

    .line 183
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/ImageView;

    if-eqz v10, :cond_14b

    const v1, 0x7f0902aa

    .line 188
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Landroid/widget/ImageView;

    if-eqz v11, :cond_148

    const v1, 0x7f09033f

    .line 193
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Landroid/widget/ImageView;

    if-eqz v12, :cond_145

    const v1, 0x7f090340

    .line 198
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Landroid/widget/ImageView;

    if-eqz v13, :cond_142

    const v1, 0x7f090341

    .line 203
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Landroid/widget/ImageView;

    if-eqz v14, :cond_13f

    const v1, 0x7f090342

    .line 208
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Landroid/widget/ImageView;

    if-eqz v15, :cond_13c

    const v1, 0x7f090343

    .line 213
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Landroid/widget/ImageView;

    if-eqz v16, :cond_139

    const v1, 0x7f090344

    .line 218
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v17, :cond_136

    const v1, 0x7f090348

    .line 223
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v18, v1

    check-cast v18, Landroid/widget/TextView;

    if-eqz v18, :cond_133

    const v1, 0x7f090345

    .line 228
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v19, v1

    check-cast v19, Landroid/widget/TextView;

    if-eqz v19, :cond_130

    const v1, 0x7f090346

    .line 233
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v20, v1

    check-cast v20, Landroid/widget/TextView;

    if-eqz v20, :cond_12d

    const v1, 0x7f090347

    .line 238
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v21, v1

    check-cast v21, Landroid/widget/TextView;

    if-eqz v21, :cond_12a

    const v1, 0x7f09034c

    .line 243
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v22, v1

    check-cast v22, Landroid/widget/TextView;

    if-eqz v22, :cond_127

    const v1, 0x7f090349

    .line 248
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v23, v1

    check-cast v23, Landroid/widget/TextView;

    if-eqz v23, :cond_124

    const v1, 0x7f09034a

    .line 253
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v24, v1

    check-cast v24, Landroid/widget/TextView;

    if-eqz v24, :cond_121

    const v1, 0x7f09034b

    .line 258
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v25, v1

    check-cast v25, Landroid/widget/TextView;

    if-eqz v25, :cond_11e

    .line 263
    new-instance v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-object v2, v1

    move-object v3, v0

    check-cast v3, Landroid/widget/FrameLayout;

    invoke-direct/range {v2 .. v25}, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;-><init>(Landroid/widget/FrameLayout;Landroid/widget/RelativeLayout;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v1

    :cond_11e
    const-string v0, "tiretempRf"

    goto :goto_15f

    :cond_121
    const-string v0, "tiretempRb"

    goto :goto_15f

    :cond_124
    const-string v0, "tiretempLf"

    goto :goto_15f

    :cond_127
    const-string v0, "tiretempLb"

    goto :goto_15f

    :cond_12a
    const-string v0, "tirepressureRf"

    goto :goto_15f

    :cond_12d
    const-string v0, "tirepressureRb"

    goto :goto_15f

    :cond_130
    const-string v0, "tirepressureLf"

    goto :goto_15f

    :cond_133
    const-string v0, "tirepressureLb"

    goto :goto_15f

    :cond_136
    const-string v0, "tireLayout"

    goto :goto_15f

    :cond_139
    const-string v0, "tireCarModel"

    goto :goto_15f

    :cond_13c
    const-string v0, "tireAbnormalRf"

    goto :goto_15f

    :cond_13f
    const-string v0, "tireAbnormalRb"

    goto :goto_15f

    :cond_142
    const-string v0, "tireAbnormalLf"

    goto :goto_15f

    :cond_145
    const-string v0, "tireAbnormalLb"

    goto :goto_15f

    :cond_148
    const-string v0, "seatRf"

    goto :goto_15f

    :cond_14b
    const-string v0, "seatRb"

    goto :goto_15f

    :cond_14e
    const-string v0, "seatMb"

    goto :goto_15f

    :cond_151
    const-string v0, "seatLf"

    goto :goto_15f

    :cond_154
    const-string v0, "seatLb"

    goto :goto_15f

    :cond_157
    const-string v0, "beltLayout"

    goto :goto_15f

    :cond_15a
    const-string v0, "beltCarModel"

    goto :goto_15f

    :cond_15d
    const-string v0, "backSeatLayout"

    .line 268
    :goto_15f
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;
    .registers 5
    .param p0    # Landroid/view/LayoutInflater;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    const v0, 0x7f0c00b6

    const/4 v1, 0x0

    .line 140
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 142
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 144
    :cond_d
    invoke-static {p0}, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->bind(Landroid/view/View;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 20
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/FrameLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 129
    iget-object v0, p0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->rootView:Landroid/widget/FrameLayout;

    return-object v0
.end method
