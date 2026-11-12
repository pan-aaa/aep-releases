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

    .line 92
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$1;)V
    .registers 3

    .line 92
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 94
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    .line 95
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 11

    .line 97
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->register()Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p2

    .line 98
    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/lang/ref/WeakReference;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p3

    .line 99
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v3, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v2, 0x4c

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 100
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    :try_start_56
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_69} :catch_6a

    goto :goto_71

    :catch_6a
    move-exception v2

    const v2, 0x1080093

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 101
    :goto_71
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImportantForAccessibility(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v5, 0x30

    invoke-static {v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v4

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v6, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v5

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v5, 0xc

    invoke-static {v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v4

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v6, 0x8

    invoke-static {v5, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v5

    invoke-virtual {v1, v4, v3, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 103
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-eqz v6, :cond_cc

    const-string v6, ""

    goto :goto_ce

    :cond_cc
    const-string v6, "\uff08\u539f\u5382\u97f3\u6e90\uff09"

    :goto_ce
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41980000    # 19.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 105
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->capabilitySummary(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;

    move-result-object v4

    .line 106
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-eqz v6, :cond_107

    iget-object v6, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->packageName:Ljava/lang/String;

    goto :goto_109

    :cond_107
    const-string v6, "\u539f\u5382\u97f3\u6e90\uff0c\u6cbf\u7528\u8f66\u673a\u5165\u53e3"

    :goto_109
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v1, Landroid/widget/Button;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    if-eqz p3, :cond_13c

    const-string v2, "\u5df2\u52a0\u5165\n\u79fb\u9664"

    goto :goto_13e

    :cond_13c
    const-string v2, "\u672a\u52a0\u5165\n\u6dfb\u52a0"

    :goto_13e
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v3, 0x64

    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setMinWidth(I)V

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 v3, 0x38

    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setMinHeight(I)V

    .line 109
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz p3, :cond_16c

    const-string p3, "\uff0c\u5df2\u52a0\u5165\uff0c\u70b9\u51fb\u79fb\u9664"

    goto :goto_16e

    :cond_16c
    const-string p3, "\uff0c\u672a\u52a0\u5165\uff0c\u70b9\u51fb\u6dfb\u52a0"

    :goto_16e
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 110
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;

    invoke-direct {p1, p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/16 p3, 0x70

    invoke-static {p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)I

    move-result p2

    invoke-direct {p1, p2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method
