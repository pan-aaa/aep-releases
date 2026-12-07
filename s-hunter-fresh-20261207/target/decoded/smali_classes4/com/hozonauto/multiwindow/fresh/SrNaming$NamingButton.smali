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


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 171
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 172
    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setGravity(I)V

    .line 173
    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 174
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setFocusable(Z)V

    .line 175
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 5

    .line 177
    invoke-super {p0}, Landroid/widget/TextView;->onAttachedToWindow()V

    .line 178
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$100(Landroid/content/Context;)V

    .line 179
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$200(Landroid/widget/TextView;)V

    .line 180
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

    .line 181
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 195
    const-class p1, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter p1

    .line 196
    :try_start_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isAttachedToWindow()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 200
    :cond_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v0

    .line 201
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v2

    aget v2, v2, v0

    .line 202
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    rem-int/lit8 v4, v4, 0x4

    aput v4, v3, v0

    .line 203
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v6

    aget v6, v6, v0

    invoke-static {v3, v4, v5, v2, v6}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 204
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$800()V

    .line 205
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->preference_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v6

    aget v6, v6, v0

    invoke-static {v3, v4, v5, v2, v6}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 206
    nop

    .line 208
    const/4 v3, 0x0

    :try_start_1
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$900()Landroid/content/SharedPreferences;

    move-result-object v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$900()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$1000()[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v0

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v7

    aget v7, v7, v0

    invoke-interface {v4, v6, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v4
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_1

    move v4, v5

    goto :goto_0

    :cond_1
    move v4, v3

    .line 209
    :goto_0
    if-eqz v4, :cond_2

    :try_start_2
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$900()Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$1000()[Ljava/lang/String;

    move-result-object v7

    aget-object v7, v7, v0

    invoke-interface {v6, v7, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v6

    aget v4, v6, v0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-ne v1, v4, :cond_2

    move v3, v5

    goto :goto_1

    .line 210
    :catch_0
    move-exception v1

    move v3, v4

    goto :goto_1

    :catch_1
    move-exception v1

    :cond_2
    :goto_1
    nop

    .line 211
    :try_start_3
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->preference_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eqz v3, :cond_3

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_2

    :cond_3
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    .line 212
    :goto_2
    if-eqz v3, :cond_4

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_3

    :cond_4
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_3
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v5

    aget v0, v5, v0

    .line 211
    invoke-static {v1, v4, v3, v2, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 213
    monitor-exit p1

    .line 214
    return-void

    .line 197
    :cond_5
    :goto_4
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v0, v2, v3, v1, v1}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 198
    monitor-exit p1

    return-void

    .line 213
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method protected onDetachedFromWindow()V
    .locals 5

    .line 183
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setPressed(Z)V

    .line 184
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$600(Landroid/widget/TextView;)V

    .line 185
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

    .line 186
    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    .line 187
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 4

    .line 189
    invoke-super {p0, p1}, Landroid/widget/TextView;->onWindowVisibilityChanged(I)V

    .line 190
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$700()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-nez p1, :cond_0

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_0

    .line 191
    :cond_0
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_0
    if-nez p1, :cond_1

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_1

    :cond_1
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->not_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    .line 192
    :goto_1
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v2

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v3

    aget v2, v2, v3

    .line 190
    const/4 v3, -0x1

    invoke-static {v0, v1, p1, v3, v2}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 193
    :cond_2
    return-void
.end method
