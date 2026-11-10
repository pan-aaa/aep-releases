.class public final enum Lcom/hozonauto/widget/list/FoldListItemView$StyleType;
.super Ljava/lang/Enum;
.source "FoldListItemView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/list/FoldListItemView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "StyleType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/widget/list/FoldListItemView$StyleType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

.field public static final enum ONE:Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

.field public static final enum TWO:Lcom/hozonauto/widget/list/FoldListItemView$StyleType;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 605
    new-instance v0, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    const/4 v1, 0x0

    const-string v2, "ONE"

    invoke-direct {v0, v2, v1}, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;->ONE:Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    .line 606
    new-instance v0, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    const/4 v2, 0x1

    const-string v3, "TWO"

    invoke-direct {v0, v3, v2}, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;->TWO:Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    .line 604
    sget-object v4, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;->ONE:Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    aput-object v4, v3, v1

    aput-object v0, v3, v2

    sput-object v3, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;->$VALUES:[Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "$enum$name",
            "$enum$ordinal"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 604
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/widget/list/FoldListItemView$StyleType;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 604
    const-class v0, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/widget/list/FoldListItemView$StyleType;
    .registers 1

    .line 604
    sget-object v0, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;->$VALUES:[Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    invoke-virtual {v0}, [Lcom/hozonauto/widget/list/FoldListItemView$StyleType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    return-object v0
.end method
