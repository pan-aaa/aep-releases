.class public Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabTitleInfoImpl;
.super Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;
.source "HzVerticalTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HzTabTitleInfoImpl"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;IIILjava/lang/String;)V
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
            "title",
            "selectedIcon",
            "unSelectedIcon",
            "visibility",
            "contentDescription"
        }
    .end annotation

    const/4 v1, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v6, p4

    move-object v7, p5

    .line 1483
    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;-><init>(ILjava/lang/String;IIZILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "title",
            "visibility",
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

    .line 1471
    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;-><init>(ILjava/lang/String;IIZILjava/lang/String;)V

    return-void
.end method
