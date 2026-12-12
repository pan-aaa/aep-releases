.class Lcom/hozonauto/multiwindow/fresh/Diagnostic$1;
.super Ljava/lang/Object;
.source "Diagnostic.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/Diagnostic;->write(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$line:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 324
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$1;->val$line:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$1;->val$line:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->access$000(Ljava/lang/String;)V

    return-void
.end method
