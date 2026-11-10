.class public Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;
.super Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;
.source "HzFixedTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HzTabInfoImpl"
.end annotation


# instance fields
.field public msg:Ljava/lang/String;

.field public selectedIcon:I

.field public tab:Ljava/lang/String;

.field public type:I

.field public unSelectedIcon:I


# direct methods
.method public constructor <init>(IIZLjava/lang/String;)V
    .registers 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "selectedIcon",
            "unSelectedIcon",
            "isEnabled",
            "contentDescription"
        }
    .end annotation

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    .line 1350
    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;-><init>(ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/String;)V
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
            "msg",
            "selectedIcon",
            "unSelectedIcon",
            "isEnabled",
            "contentDescription"
        }
    .end annotation

    .line 1377
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;-><init>()V

    const/4 v0, 0x0

    .line 1310
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->type:I

    .line 1378
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->type:I

    .line 1379
    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    .line 1380
    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->msg:Ljava/lang/String;

    .line 1381
    iput p4, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->selectedIcon:I

    .line 1382
    iput p5, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->unSelectedIcon:I

    .line 1383
    iput-boolean p6, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->isEnabled:Z

    .line 1384
    iput-object p7, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->contentDescription:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIZLjava/lang/String;)V
    .registers 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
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
            "contentDescription"
        }
    .end annotation

    const/4 v1, 0x2

    const/4 v3, 0x0

    move-object v0, p0

    move-object v2, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    .line 1362
    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;-><init>(ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "tab",
            "msg",
            "isEnabled"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1370
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;-><init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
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
            "msg",
            "isEnabled",
            "contentDescription"
        }
    .end annotation

    const/4 v1, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v6, p3

    move-object v7, p4

    .line 1374
    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;-><init>(ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "tab",
            "isEnabled",
            "contentDescription"
        }
    .end annotation

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    move v6, p2

    move-object v7, p3

    .line 1338
    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;-><init>(ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/String;)V

    return-void
.end method
