.class public final synthetic Lcom/hozonauto/widget/list/-$$Lambda$SeekbarListItemView$bRGWccdYbobtxD75j9kO-4MOAPw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/list/SeekbarListItemView;

.field private final synthetic f$1:Lcom/hozonauto/widget/interfaces/IOnItemClickListener;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/list/SeekbarListItemView;Lcom/hozonauto/widget/interfaces/IOnItemClickListener;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/list/-$$Lambda$SeekbarListItemView$bRGWccdYbobtxD75j9kO-4MOAPw;->f$0:Lcom/hozonauto/widget/list/SeekbarListItemView;

    iput-object p2, p0, Lcom/hozonauto/widget/list/-$$Lambda$SeekbarListItemView$bRGWccdYbobtxD75j9kO-4MOAPw;->f$1:Lcom/hozonauto/widget/interfaces/IOnItemClickListener;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/widget/list/-$$Lambda$SeekbarListItemView$bRGWccdYbobtxD75j9kO-4MOAPw;->f$0:Lcom/hozonauto/widget/list/SeekbarListItemView;

    iget-object v1, p0, Lcom/hozonauto/widget/list/-$$Lambda$SeekbarListItemView$bRGWccdYbobtxD75j9kO-4MOAPw;->f$1:Lcom/hozonauto/widget/interfaces/IOnItemClickListener;

    invoke-virtual {v0, v1, p1}, Lcom/hozonauto/widget/list/SeekbarListItemView;->lambda$setOnItemClickListener$2$SeekbarListItemView(Lcom/hozonauto/widget/interfaces/IOnItemClickListener;Landroid/view/View;)V

    return-void
.end method
