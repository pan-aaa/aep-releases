.class Landroid/car/media/CarMediaManager$1;
.super Landroid/car/media/ICarMediaSourceListener$Stub;
.source "CarMediaManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/media/CarMediaManager;->addMediaSourceListener(Landroid/car/media/CarMediaManager$MediaSourceChangedListener;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/media/CarMediaManager;

.field final synthetic val$callback:Landroid/car/media/CarMediaManager$MediaSourceChangedListener;


# direct methods
.method constructor <init>(Landroid/car/media/CarMediaManager;Landroid/car/media/CarMediaManager$MediaSourceChangedListener;)V
    .locals 0

    .line 122
    iput-object p1, p0, Landroid/car/media/CarMediaManager$1;->this$0:Landroid/car/media/CarMediaManager;

    iput-object p2, p0, Landroid/car/media/CarMediaManager$1;->val$callback:Landroid/car/media/CarMediaManager$MediaSourceChangedListener;

    invoke-direct {p0}, Landroid/car/media/ICarMediaSourceListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onMediaSourceChanged(Landroid/content/ComponentName;)V
    .locals 1

    .line 125
    iget-object v0, p0, Landroid/car/media/CarMediaManager$1;->val$callback:Landroid/car/media/CarMediaManager$MediaSourceChangedListener;

    invoke-interface {v0, p1}, Landroid/car/media/CarMediaManager$MediaSourceChangedListener;->onMediaSourceChanged(Landroid/content/ComponentName;)V

    return-void
.end method
