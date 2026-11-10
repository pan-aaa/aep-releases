.class public final synthetic Lorg/libpag/-$$Lambda$PAGView$FuF5gykMzV9RW0VvSz8p1AGOp6c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lorg/libpag/PAGView;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$2:Lorg/libpag/PAGFile$LoadListener;


# direct methods
.method public synthetic constructor <init>(Lorg/libpag/PAGView;Ljava/lang/String;Lorg/libpag/PAGFile$LoadListener;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/libpag/-$$Lambda$PAGView$FuF5gykMzV9RW0VvSz8p1AGOp6c;->f$0:Lorg/libpag/PAGView;

    iput-object p2, p0, Lorg/libpag/-$$Lambda$PAGView$FuF5gykMzV9RW0VvSz8p1AGOp6c;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lorg/libpag/-$$Lambda$PAGView$FuF5gykMzV9RW0VvSz8p1AGOp6c;->f$2:Lorg/libpag/PAGFile$LoadListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lorg/libpag/-$$Lambda$PAGView$FuF5gykMzV9RW0VvSz8p1AGOp6c;->f$0:Lorg/libpag/PAGView;

    iget-object v1, p0, Lorg/libpag/-$$Lambda$PAGView$FuF5gykMzV9RW0VvSz8p1AGOp6c;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lorg/libpag/-$$Lambda$PAGView$FuF5gykMzV9RW0VvSz8p1AGOp6c;->f$2:Lorg/libpag/PAGFile$LoadListener;

    invoke-static {v0, v1, v2}, Lorg/libpag/PAGView;->lambda$FuF5gykMzV9RW0VvSz8p1AGOp6c(Lorg/libpag/PAGView;Ljava/lang/String;Lorg/libpag/PAGFile$LoadListener;)V

    return-void
.end method
