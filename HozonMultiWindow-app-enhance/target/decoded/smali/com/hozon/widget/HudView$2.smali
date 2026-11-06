.class Lcom/hozon/widget/HudView$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "HudView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/HudView;->setVisibility(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/HudView;


# direct methods
.method constructor <init>(Lcom/hozon/widget/HudView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 203
    iput-object p1, p0, Lcom/hozon/widget/HudView$2;->this$0:Lcom/hozon/widget/HudView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 206
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 207
    iget-object p1, p0, Lcom/hozon/widget/HudView$2;->this$0:Lcom/hozon/widget/HudView;

    const/16 v0, 0x8

    invoke-static {p1, v0}, Lcom/hozon/widget/HudView;->access$101(Lcom/hozon/widget/HudView;I)V

    return-void
.end method
