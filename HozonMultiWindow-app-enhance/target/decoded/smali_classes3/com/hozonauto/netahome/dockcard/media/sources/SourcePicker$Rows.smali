.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;
.super Landroid/widget/BaseAdapter;
.source "SourcePicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Rows"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;


# direct methods
.method private constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)V
    .registers 2

    .line 91
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$1;)V
    .registers 3

    .line 91
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 92
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 93
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    .line 94
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 21

    .line 96
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/util/ArrayList;

    move-result-object v0

    move/from16 v2, p1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->register()Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v3

    .line 97
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v4

    .line 98
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v6, 0xa

    invoke-static {v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v0

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v7, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v0, v7, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v6, 0x4c

    invoke-static {v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 99
    new-instance v6, Landroid/widget/ImageView;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    :try_start_57
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v8}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_6a} :catch_6b

    goto :goto_72

    :catch_6b
    move-exception v0

    const v0, 0x1080093

    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 100
    :goto_72
    const/4 v0, 0x2

    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setImportantForAccessibility(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v9, 0x30

    invoke-static {v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v8

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v10, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v9

    invoke-direct {v0, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v6

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v9, 0xc

    invoke-static {v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v8

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v10, 0x8

    invoke-static {v9, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v9

    invoke-virtual {v0, v8, v7, v9, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 102
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v9, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41980000    # 19.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v9, 0x0

    invoke-virtual {v8, v9, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    new-instance v6, Landroid/widget/TextView;

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v8

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 104
    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v8

    if-eqz v8, :cond_e2

    move-object v9, v3

    goto :goto_f5

    :cond_e2
    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    iget-object v14, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    iget-object v15, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->browser:Ljava/lang/String;

    iget-object v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->signer:Ljava/lang/String;

    const-string v10, "inspect"

    const/4 v12, -0x1

    const/4 v13, 0x0

    move-object/from16 v16, v8

    invoke-direct/range {v9 .. v16}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    :goto_f5
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    .line 106
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->capabilitySummary(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;

    move-result-object v8

    .line 107
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    invoke-direct {v6, v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    new-instance v0, Landroid/widget/Button;

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v6

    invoke-direct {v0, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    if-eqz v4, :cond_145

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-eqz v6, :cond_142

    const-string v6, "\u5df2\u52a0\u5165\n\u79fb\u9664"

    goto :goto_147

    :cond_142
    const-string v6, "\u5df2\u52a0\u5165"

    goto :goto_147

    :cond_145
    const-string v6, "\u672a\u52a0\u5165\n\u6dfb\u52a0"

    :goto_147
    invoke-virtual {v0, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v7, 0x64

    invoke-static {v6, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setMinWidth(I)V

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v7, 0x38

    invoke-static {v6, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setMinHeight(I)V

    .line 110
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v4, :cond_175

    const-string v4, "\uff0c\u5df2\u52a0\u5165\uff0c\u70b9\u51fb\u79fb\u9664"

    goto :goto_177

    :cond_175
    const-string v4, "\uff0c\u672a\u52a0\u5165\uff0c\u70b9\u51fb\u6dfb\u52a0"

    :goto_177
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 111
    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setEnabled(Z)V

    .line 112
    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v4

    if-nez v4, :cond_1a7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\uff0c\u539f\u5382\u5df2\u52a0\u5165\uff0c\u4fdd\u7559"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 113
    :cond_1a7
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;

    invoke-direct {v2, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v4, 0x70

    invoke-static {v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v3

    invoke-direct {v2, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v5
.end method
