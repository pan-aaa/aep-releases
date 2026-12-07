.class public final Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;
.super Landroid/widget/TextView;
.source "SrNaming.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/SrNaming;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NamingButton"
.end annotation


# instance fields
.field private lastVisible:Z

.field private visibilityKnown:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 176
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 177
    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setGravity(I)V

    .line 178
    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setFocusable(Z)V

    .line 180
    return-void
.end method

.method private recordVisibility()V
    .locals 6

    .line 204
    const-class v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v0

    .line 205
    :try_start_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 206
    :cond_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isShown()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getWindowVisibility()I

    move-result v1

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 207
    :goto_0
    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->visibilityKnown:Z

    if-eqz v3, :cond_2

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->lastVisible:Z

    if-ne v1, v3, :cond_2

    monitor-exit v0

    return-void

    .line 208
    :cond_2
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->visibilityKnown:Z

    .line 209
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->lastVisible:Z

    .line 210
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eqz v1, :cond_3

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_1

    :cond_3
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    .line 211
    :goto_1
    if-eqz v1, :cond_4

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_2

    :cond_4
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->not_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_2
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v4

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v5

    aget v4, v4, v5

    .line 210
    const/4 v5, -0x1

    invoke-static {v2, v3, v1, v5, v4}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 212
    monitor-exit v0

    .line 213
    return-void

    .line 212
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 5

    .line 182
    invoke-super {p0}, Landroid/widget/TextView;->onAttachedToWindow()V

    .line 183
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$100(Landroid/content/Context;)V

    .line 184
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$200(Landroid/widget/TextView;)V

    .line 185
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_attach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v3

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v4

    aget v3, v3, v4

    const/4 v4, -0x1

    invoke-static {v0, v1, v2, v4, v3}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 186
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->recordVisibility()V

    .line 187
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 215
    const-class p1, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter p1

    .line 216
    :try_start_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 220
    :cond_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v0

    .line 221
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v1

    aget v1, v1, v0

    .line 222
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    rem-int/lit8 v3, v3, 0x4

    aput v3, v2, v0

    .line 223
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v5

    aget v5, v5, v0

    invoke-static {v2, v3, v4, v1, v5}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 224
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$700()V

    .line 225
    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$800(II)V

    .line 226
    monitor-exit p1

    .line 227
    return-void

    .line 217
    :cond_1
    :goto_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v3, -0x1

    invoke-static {v0, v1, v2, v3, v3}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 218
    monitor-exit p1

    return-void

    .line 226
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method protected onDetachedFromWindow()V
    .locals 5

    .line 189
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->visibilityKnown:Z

    .line 190
    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setPressed(Z)V

    .line 191
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$600(Landroid/widget/TextView;)V

    .line 192
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_detach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v3

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v4

    aget v3, v3, v4

    const/4 v4, -0x1

    invoke-static {v0, v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 193
    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    .line 194
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 200
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onVisibilityChanged(Landroid/view/View;I)V

    .line 201
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->recordVisibility()V

    .line 202
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 196
    invoke-super {p0, p1}, Landroid/widget/TextView;->onWindowVisibilityChanged(I)V

    .line 197
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->recordVisibility()V

    .line 198
    return-void
.end method
