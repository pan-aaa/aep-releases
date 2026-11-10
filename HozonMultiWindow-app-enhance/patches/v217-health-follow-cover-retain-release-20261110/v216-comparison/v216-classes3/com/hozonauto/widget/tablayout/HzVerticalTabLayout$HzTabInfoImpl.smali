.class public Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;
.super Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;
.source "HzVerticalTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HzTabInfoImpl"
.end annotation


# instance fields
.field public selectedIcon:I

.field public tab:Ljava/lang/String;

.field public type:I

.field public unSelectedIcon:I


# direct methods
.method public constructor <init>(ILjava/lang/String;IIZILjava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "type",
            "tab",
            "selectedIcon",
            "unSelectedIcon",
            "isEnabled",
            "visibility",
            "contentDescription"
        }
    .end annotation

    .line 1446
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;-><init>()V

    const/4 v0, 0x2

    .line 1405
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->type:I

    .line 1447
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->type:I

    .line 1448
    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    .line 1449
    iput p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->selectedIcon:I

    .line 1450
    iput p4, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->unSelectedIcon:I

    .line 1451
    iput-boolean p5, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->isEnabled:Z

    .line 1452
    iput p6, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->visibility:I

    .line 1453
    iput-object p7, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->contentDescription:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIZILjava/lang/String;)V
    .registers 15
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "tab",
            "selectedIcon",
            "unSelectedIcon",
            "isEnabled",
            "visibility",
            "contentDescription"
        }
    .end annotation

    const/4 v1, 0x3

    move-object v0, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    .line 1443
    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;-><init>(ILjava/lang/String;IIZILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZILjava/lang/String;)V
    .registers 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "tab",
            "isEnabled",
            "visibility",
            "contentDescription"
        }
    .end annotation

    const/4 v1, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    .line 1431
    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;-><init>(ILjava/lang/String;IIZILjava/lang/String;)V

    return-void
.end method
