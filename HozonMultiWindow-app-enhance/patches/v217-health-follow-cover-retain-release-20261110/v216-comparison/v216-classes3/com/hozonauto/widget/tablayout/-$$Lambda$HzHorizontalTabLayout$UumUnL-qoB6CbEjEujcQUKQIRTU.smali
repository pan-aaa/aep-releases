.class public final synthetic Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$UumUnL-qoB6CbEjEujcQUKQIRTU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

.field private final synthetic f$1:I

.field private final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$UumUnL-qoB6CbEjEujcQUKQIRTU;->f$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    iput p2, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$UumUnL-qoB6CbEjEujcQUKQIRTU;->f$1:I

    iput p3, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$UumUnL-qoB6CbEjEujcQUKQIRTU;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$UumUnL-qoB6CbEjEujcQUKQIRTU;->f$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    iget v1, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$UumUnL-qoB6CbEjEujcQUKQIRTU;->f$1:I

    iget v2, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$UumUnL-qoB6CbEjEujcQUKQIRTU;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->lambda$setCurrentPosition$2$HzHorizontalTabLayout(II)V

    return-void
.end method
