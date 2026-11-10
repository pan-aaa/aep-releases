.class public final synthetic Lorg/libpag/-$$Lambda$PAGImageView$eSCKVrYZ8xsJYESQNLNZaksCvc0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lorg/libpag/PAGImageView;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$2:F

.field private final synthetic f$3:Lorg/libpag/PAGFile$LoadListener;


# direct methods
.method public synthetic constructor <init>(Lorg/libpag/PAGImageView;Ljava/lang/String;FLorg/libpag/PAGFile$LoadListener;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/libpag/-$$Lambda$PAGImageView$eSCKVrYZ8xsJYESQNLNZaksCvc0;->f$0:Lorg/libpag/PAGImageView;

    iput-object p2, p0, Lorg/libpag/-$$Lambda$PAGImageView$eSCKVrYZ8xsJYESQNLNZaksCvc0;->f$1:Ljava/lang/String;

    iput p3, p0, Lorg/libpag/-$$Lambda$PAGImageView$eSCKVrYZ8xsJYESQNLNZaksCvc0;->f$2:F

    iput-object p4, p0, Lorg/libpag/-$$Lambda$PAGImageView$eSCKVrYZ8xsJYESQNLNZaksCvc0;->f$3:Lorg/libpag/PAGFile$LoadListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lorg/libpag/-$$Lambda$PAGImageView$eSCKVrYZ8xsJYESQNLNZaksCvc0;->f$0:Lorg/libpag/PAGImageView;

    iget-object v1, p0, Lorg/libpag/-$$Lambda$PAGImageView$eSCKVrYZ8xsJYESQNLNZaksCvc0;->f$1:Ljava/lang/String;

    iget v2, p0, Lorg/libpag/-$$Lambda$PAGImageView$eSCKVrYZ8xsJYESQNLNZaksCvc0;->f$2:F

    iget-object v3, p0, Lorg/libpag/-$$Lambda$PAGImageView$eSCKVrYZ8xsJYESQNLNZaksCvc0;->f$3:Lorg/libpag/PAGFile$LoadListener;

    invoke-static {v0, v1, v2, v3}, Lorg/libpag/PAGImageView;->lambda$eSCKVrYZ8xsJYESQNLNZaksCvc0(Lorg/libpag/PAGImageView;Ljava/lang/String;FLorg/libpag/PAGFile$LoadListener;)V

    return-void
.end method
