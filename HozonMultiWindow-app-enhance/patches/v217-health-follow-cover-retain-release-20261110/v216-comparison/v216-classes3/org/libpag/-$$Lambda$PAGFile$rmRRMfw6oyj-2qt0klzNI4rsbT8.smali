.class public final synthetic Lorg/libpag/-$$Lambda$PAGFile$rmRRMfw6oyj-2qt0klzNI4rsbT8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;

.field private final synthetic f$1:Lorg/libpag/PAGFile$LoadListener;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lorg/libpag/PAGFile$LoadListener;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/libpag/-$$Lambda$PAGFile$rmRRMfw6oyj-2qt0klzNI4rsbT8;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lorg/libpag/-$$Lambda$PAGFile$rmRRMfw6oyj-2qt0klzNI4rsbT8;->f$1:Lorg/libpag/PAGFile$LoadListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lorg/libpag/-$$Lambda$PAGFile$rmRRMfw6oyj-2qt0klzNI4rsbT8;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lorg/libpag/-$$Lambda$PAGFile$rmRRMfw6oyj-2qt0klzNI4rsbT8;->f$1:Lorg/libpag/PAGFile$LoadListener;

    invoke-static {v0, v1}, Lorg/libpag/PAGFile;->lambda$rmRRMfw6oyj-2qt0klzNI4rsbT8(Ljava/lang/String;Lorg/libpag/PAGFile$LoadListener;)V

    return-void
.end method
