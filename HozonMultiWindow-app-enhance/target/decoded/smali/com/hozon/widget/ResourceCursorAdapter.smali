.class public abstract Lcom/hozon/widget/ResourceCursorAdapter;
.super Lcom/hozon/widget/CursorAdapter;
.source "ResourceCursorAdapter.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDropDownInflater:Landroid/view/LayoutInflater;

.field private mDropDownLayout:I

.field private mInflater:Landroid/view/LayoutInflater;

.field private mLayout:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/database/Cursor;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "layout",
            "c"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 56
    invoke-direct {p0, p1, p3}, Lcom/hozon/widget/CursorAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;)V

    .line 57
    iput-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mContext:Landroid/content/Context;

    .line 58
    iput p2, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownLayout:I

    iput p2, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mLayout:I

    const-string p2, "layout_inflater"

    .line 59
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 60
    iput-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILandroid/database/Cursor;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "layout",
            "c",
            "flags"
        }
    .end annotation

    .line 99
    invoke-direct {p0, p1, p3, p4}, Lcom/hozon/widget/CursorAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;I)V

    .line 100
    iput p2, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownLayout:I

    iput p2, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mLayout:I

    const-string p2, "layout_inflater"

    .line 101
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 102
    iput-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILandroid/database/Cursor;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "layout",
            "c",
            "autoRequery"
        }
    .end annotation

    .line 80
    invoke-direct {p0, p1, p3, p4}, Lcom/hozon/widget/CursorAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Z)V

    .line 81
    iput-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mContext:Landroid/content/Context;

    .line 82
    iput p2, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownLayout:I

    iput p2, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mLayout:I

    const-string p2, "layout_inflater"

    .line 83
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 84
    iput-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownInflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public newDropDownView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "cursor",
            "parent"
        }
    .end annotation

    .line 143
    iget-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownInflater:Landroid/view/LayoutInflater;

    iget p2, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownLayout:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "cursor",
            "parent"
        }
    .end annotation

    .line 138
    iget-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mInflater:Landroid/view/LayoutInflater;

    iget p2, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mLayout:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public setDropDownViewResource(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dropDownLayout"
        }
    .end annotation

    .line 161
    iput p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownLayout:I

    return-void
.end method

.method public setDropDownViewTheme(Landroid/content/res/Resources$Theme;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "theme"
        }
    .end annotation

    .line 118
    invoke-super {p0, p1}, Lcom/hozon/widget/CursorAdapter;->setDropDownViewTheme(Landroid/content/res/Resources$Theme;)V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 121
    iput-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownInflater:Landroid/view/LayoutInflater;

    goto :goto_0

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v0}, Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 123
    iget-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mInflater:Landroid/view/LayoutInflater;

    iput-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownInflater:Landroid/view/LayoutInflater;

    goto :goto_0

    .line 125
    :cond_1
    new-instance v0, Landroidx/appcompat/view/ContextThemeWrapper;

    iget-object v1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Landroidx/appcompat/view/ContextThemeWrapper;-><init>(Landroid/content/Context;Landroid/content/res/Resources$Theme;)V

    .line 126
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mDropDownInflater:Landroid/view/LayoutInflater;

    :goto_0
    return-void
.end method

.method public setViewResource(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layout"
        }
    .end annotation

    .line 152
    iput p1, p0, Lcom/hozon/widget/ResourceCursorAdapter;->mLayout:I

    return-void
.end method
