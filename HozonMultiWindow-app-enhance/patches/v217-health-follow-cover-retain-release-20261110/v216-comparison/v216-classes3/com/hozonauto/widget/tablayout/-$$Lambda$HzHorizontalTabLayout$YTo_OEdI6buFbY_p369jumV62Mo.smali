.class public final synthetic Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$YTo_OEdI6buFbY_p369jumV62Mo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

.field private final synthetic f$1:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$YTo_OEdI6buFbY_p369jumV62Mo;->f$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$YTo_OEdI6buFbY_p369jumV62Mo;->f$1:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$YTo_OEdI6buFbY_p369jumV62Mo;->f$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$YTo_OEdI6buFbY_p369jumV62Mo;->f$1:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    invoke-virtual {v0, v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->lambda$onConfigurationChanged$4$HzHorizontalTabLayout(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;)V

    return-void
.end method
