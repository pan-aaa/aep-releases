.class Lcom/hozon/widget/CursorAdapter$ChangeObserver;
.super Landroid/database/ContentObserver;
.source "CursorAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/CursorAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChangeObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/CursorAdapter;


# direct methods
.method public constructor <init>(Lcom/hozon/widget/CursorAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 501
    iput-object p1, p0, Lcom/hozon/widget/CursorAdapter$ChangeObserver;->this$0:Lcom/hozon/widget/CursorAdapter;

    .line 502
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public deliverSelfNotifications()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onChange(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selfChange"
        }
    .end annotation

    .line 512
    iget-object p1, p0, Lcom/hozon/widget/CursorAdapter$ChangeObserver;->this$0:Lcom/hozon/widget/CursorAdapter;

    invoke-virtual {p1}, Lcom/hozon/widget/CursorAdapter;->onContentChanged()V

    return-void
.end method
