.class Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;
.super Ljava/lang/Object;
.source "ConfigChangedHelper.java"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/utils/ConfigChangedHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/utils/ConfigChangedHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/utils/ConfigChangedHelper;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 50
    iput-object p1, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;->this$0:Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4
    .param p1    # Landroid/content/res/Configuration;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged uiMode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " fontScale:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/content/res/Configuration;->fontScale:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConfigChangedHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    iget-object v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;->this$0:Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->access$000(Lcom/hozonauto/widget/utils/ConfigChangedHelper;)F

    move-result v0

    iget v1, p1, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_4d

    .line 55
    iget-object v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;->this$0:Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->access$002(Lcom/hozonauto/widget/utils/ConfigChangedHelper;F)F

    .line 56
    iget-object v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;->this$0:Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->access$100(Lcom/hozonauto/widget/utils/ConfigChangedHelper;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/widget/utils/ConfigChangedHelper$ConfigChangedListener;

    .line 57
    invoke-interface {v1}, Lcom/hozonauto/widget/utils/ConfigChangedHelper$ConfigChangedListener;->fontScaleChanged()V

    goto :goto_3d

    .line 60
    :cond_4d
    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    if-ne p1, v0, :cond_57

    const/4 p1, 0x1

    goto :goto_58

    :cond_57
    const/4 p1, 0x0

    .line 61
    :goto_58
    iget-object v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;->this$0:Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->access$200(Lcom/hozonauto/widget/utils/ConfigChangedHelper;)Z

    move-result v0

    if-eq v0, p1, :cond_7f

    .line 62
    iget-object v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;->this$0:Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    invoke-static {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->access$202(Lcom/hozonauto/widget/utils/ConfigChangedHelper;Z)Z

    .line 63
    iget-object p1, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;->this$0:Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    invoke-static {p1}, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->access$100(Lcom/hozonauto/widget/utils/ConfigChangedHelper;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/utils/ConfigChangedHelper$ConfigChangedListener;

    .line 64
    invoke-interface {v0}, Lcom/hozonauto/widget/utils/ConfigChangedHelper$ConfigChangedListener;->themeChanged()V

    goto :goto_6f

    .line 67
    :cond_7f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " onConfigurationChanged defaultFontScale:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;->this$0:Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->access$000(Lcom/hozonauto/widget/utils/ConfigChangedHelper;)F

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " isNightMode:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/widget/utils/ConfigChangedHelper$1;->this$0:Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    invoke-static {v0}, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->access$200(Lcom/hozonauto/widget/utils/ConfigChangedHelper;)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ConfigChangedManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onLowMemory()V
    .registers 1

    return-void
.end method
