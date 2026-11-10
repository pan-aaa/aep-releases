.class final Lics/com/runtime/utils/concurrent/Promise$CauseHolder;
.super Ljava/lang/Object;
.source "Promise.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lics/com/runtime/utils/concurrent/Promise;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CauseHolder"
.end annotation


# instance fields
.field final cause:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Ljava/lang/Throwable;)V
    .registers 2

    .line 594
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 595
    iput-object p1, p0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;->cause:Ljava/lang/Throwable;

    return-void
.end method
