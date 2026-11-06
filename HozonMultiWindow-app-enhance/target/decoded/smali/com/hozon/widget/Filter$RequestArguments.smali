.class Lcom/hozon/widget/Filter$RequestArguments;
.super Ljava/lang/Object;
.source "Filter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/Filter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RequestArguments"
.end annotation


# instance fields
.field constraint:Ljava/lang/CharSequence;

.field listener:Lcom/hozon/widget/Filter$FilterListener;

.field results:Lcom/hozon/widget/Filter$FilterResults;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/Filter$1;)V
    .locals 0

    .line 292
    invoke-direct {p0}, Lcom/hozon/widget/Filter$RequestArguments;-><init>()V

    return-void
.end method
